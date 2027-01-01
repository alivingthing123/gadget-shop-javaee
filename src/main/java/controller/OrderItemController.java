package controller;

import java.io.IOException;

import dao.OrderDAO;
import dao.OrderItemDAO;
import dao.ProductDAO;
import entity.Order;
import entity.OrderItem;
import entity.Product;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/order-items")
public class OrderItemController extends HttpServlet {
	
	private final OrderDAO orderDAO=new OrderDAO();
	private final OrderItemDAO orderItemDAO=new OrderItemDAO();
	private final ProductDAO productDAO=new ProductDAO();
	
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String mode=req.getParameter("mode");
		if(mode==null) 
			mode="";
		
		switch (mode) {
		case "ADDITEM":
			addItemtoOrder(req,resp);
			break;

		default:
			break;
		}
	}
	private void addItemtoOrder(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
		// TODO Auto-generated method stub
		//product Id
		Long pid=Long.parseLong(req.getParameter("pid"));
		Integer qty=Integer.parseInt(req.getParameter("qty"));
		Long oid=Long.parseLong(req.getParameter("oid"));
		
		Product product=productDAO.findById(pid).get();
		Order order=orderDAO.findById(oid);
		//create orderItem obj
		/*private Long id;
    private Order order;
    private Product product;
    private int quantity;
    private double price;*/
		OrderItem item=new OrderItem(order, product, qty, product.getPrice());
		
		double subToal=product.getPrice()*qty;
		double total=order.getTotal()+subToal;
		
		order.setTotal(total);
		
		// also save update in db table
		if(orderDAO.updateOrderTotal(oid, total) & orderDAO.updateOrderStatus(oid, "Pending")) {
			
			//show order Form
			resp.sendRedirect("orders?mode=VIEW&oid="+oid);
			
		}else {
			req.setAttribute("orderError", true);
			req.getRequestDispatcher("home.jsp").forward(req, resp);
		}
		
		
		
		
	}
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		doGet(req, resp);
	}

}
