package controller;

import java.io.IOException;
import java.time.LocalDate;
import java.util.Date;
import java.util.List;

import dao.OrderDAO;
import dao.OrderItemDAO;
import dao.ProductDAO;
import entity.Cart;
import entity.CartItem;
import entity.Order;
import entity.OrderItem;
import entity.Product;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/orders")
public class OrderController extends HttpServlet{
	private final OrderDAO orderDAO=new OrderDAO();
	private final OrderItemDAO orderItemDAO=new OrderItemDAO();
	private final ProductDAO productDAO = new ProductDAO();

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String mode=req.getParameter("mode");
		if (mode==null) mode="";
		
		switch (mode) {
		case "CREATE":
			createOrder(req,resp);
			break;
			
		case "VIEW":
			ViewOrder(req,resp);
			break;
			
		case "VIEWALL":
            viewUserOrders(req, resp);
            break;
			
		case "CHECKOUT":
		    checkoutCart(req, resp);
		    break;

		default:
			break;
		}
	}

	private void viewUserOrders(HttpServletRequest req, HttpServletResponse resp)
	        throws ServletException, IOException {

	    HttpSession session = req.getSession(false);
	    if (session == null || session.getAttribute("loginUser") == null) {
	        resp.sendRedirect("login.jsp");
	        return;
	    }

	    User user = (User) session.getAttribute("loginUser");

	    // Fetch orders of this user directly from DB
	    List<Order> userOrders = new OrderDAO().findOrdersByUserId(user.getId());

	    req.setAttribute("orders", userOrders);
	    req.setAttribute("pageTitle", "Ordre History: small_shop");
	    req.setAttribute("pageContent", "order-history.jsp");
	    req.getRequestDispatcher("layout.jsp").forward(req, resp);
	}

	// checkoutCart
	private void checkoutCart(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	    HttpSession session = req.getSession(false);
	    if (session == null || session.getAttribute("loginUser") == null) {
	        resp.sendRedirect("login.jsp");
	        return;
	    }

	    User user = (User) session.getAttribute("loginUser");
	    Cart cart = (Cart) session.getAttribute("cart");

	    if (cart == null || cart.getItems().isEmpty()) {
	        resp.sendRedirect("cart.jsp");
	        return;
	    }

	    //  Order save
	    Order order = new Order(user, cart.getTotal(), new java.util.Date());
	    Order savedOrder = orderDAO.save(order);

	    if (savedOrder != null) {
	        
	        for (CartItem item : cart.getItems()) {
	            orderItemDAO.save(savedOrder.getId(), item.getProduct().getId(), item.getQuantity());
	        }

	        
	        orderDAO.updateOrderTotal(savedOrder.getId(), cart.getTotal());
	        orderDAO.updateOrderStatus(savedOrder.getId(), "Pending");

	        
	        cart.clear();
	        session.setAttribute("cart", cart);
	        resp.sendRedirect("orders?mode=VIEW&oid=" + savedOrder.getId());
	    } 
	}
	
	private void ViewOrder(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	    Long oid = Long.parseLong(req.getParameter("oid"));
	    Order order = orderDAO.findById(oid);

	    if (order == null) {
	        req.setAttribute("orderError", true);
	        req.getRequestDispatcher("home.jsp").forward(req, resp);
	        return;
	    }

	    // Get order items
	    List<OrderItem> items = orderItemDAO.findByOrderId(oid);

	    req.setAttribute("order", order);
	    req.setAttribute("items", items); // add items to request
	    req.setAttribute("pageTitle", "Order Detail: Gadget Shop");
	    req.setAttribute("pageContent", "order-detail.jsp");
	    req.getRequestDispatcher("layout.jsp").forward(req, resp);
	}

	private void createOrder(HttpServletRequest req, HttpServletResponse resp)
	        throws ServletException, IOException {

	    HttpSession session = req.getSession(false);
	    if (session == null || session.getAttribute("loginUser") == null) {
	        resp.sendRedirect("login.jsp");
	        return;
	    }

	    User user = (User) session.getAttribute("loginUser");

	    // Get product and quantity from request
	    Long productId = Long.parseLong(req.getParameter("pid"));
	    Integer qty = Integer.parseInt(req.getParameter("qty"));

	    
	    Product product = productDAO.findById(productId).orElse(null);

	    if (product == null) {
	        resp.sendRedirect("products");
	        return;
	    }

	    // Create order=> initial total = product price * qty
	    double total = product.getPrice() * qty;
	    Order order = new Order(user, total, new java.util.Date());
	    Order savedOrder = new OrderDAO().save(order);

	    if (savedOrder == null) {
	        req.setAttribute("orderError", true);
	        req.getRequestDispatcher("cart.jsp").forward(req, resp);
	        return;
	    }
	    orderDAO.updateOrderStatus(savedOrder.getId(), "Pending");

	    // 2. Add item to order_items
	    boolean added = new OrderItemDAO().save(savedOrder.getId(), productId, qty);
	    if (!added) {
	        req.setAttribute("orderError", true);
	        req.getRequestDispatcher("cart.jsp").forward(req, resp);
	        return;
	    }

	    
	    new OrderDAO().updateOrderTotal(savedOrder.getId(), total);

	    
	    resp.sendRedirect("orders?mode=VIEW&oid=" + savedOrder.getId());
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		doGet(req, resp);
	}
	
	

}
