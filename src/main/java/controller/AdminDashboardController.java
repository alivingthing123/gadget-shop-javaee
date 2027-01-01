package controller;

import dao.OrderDAO;
import dao.OrderItemDAO;
import dao.ProductDAO;
import dao.UserDAO;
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

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

@WebServlet("/admin/dashboard")
public class AdminDashboardController extends HttpServlet {

    private final OrderDAO orderDAO = new OrderDAO();
    private final ProductDAO productDAO = new ProductDAO();
    private final UserDAO userDAO = new UserDAO();
    private final OrderItemDAO orderItemDAO = new OrderItemDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
    	
        
        String mode = req.getParameter("mode");
        if (mode == null) {
            mode = "DASHBOARD"; 
        }
        
        switch (mode) {
            case "ORDERS":
                showOrders(req, resp);
                break;
            case "PRODUCTS":
                showProducts(req, resp);
                break;
            case "USERS":
                showUsers(req, resp);
                break;
            case "EDITO":
                editOrder(req, resp);
                break;
            case "ITEMS":
                viewDetailOrder(req, resp);
                break;
            case "ADDP":
                addNewProduct(req, resp);
                break;
            case "DELETEP":
                deleteProduct(req, resp);
                break;
            default:
                showAdminHome(req, resp);
                break;
        }
    }

    private void deleteProduct(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String idStr = req.getParameter("id");
        
        if (idStr != null && !idStr.isEmpty()) {
            try {
                Long id = Long.parseLong(idStr);
                boolean success = productDAO.deleteProduct(id);
                resp.sendRedirect("dashboard?mode=PRODUCTS&deleteSuccess=" + success);
            } catch (NumberFormatException e) {
                e.printStackTrace();
                resp.sendRedirect("dashboard?mode=PRODUCTS&error=true");
            }
        }
    }
    

	private void addNewProduct(HttpServletRequest req, HttpServletResponse resp) throws IOException {
		try {
            String name = req.getParameter("name");
            double price = Double.parseDouble(req.getParameter("price"));
            int stock = Integer.parseInt(req.getParameter("stock"));
            String barcode = req.getParameter("barcode");
            
            Product product = new Product(name, price, stock, barcode);
            Product savedProduct = productDAO.save(product);
            resp.sendRedirect("dashboard?mode=PRODUCTS&save=" + (savedProduct != null));
        } catch (Exception e) {
            resp.sendRedirect("dashboard?mode=PRODUCTS&error=true");
        }
    }
 
    private void viewDetailOrder(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Long id = Long.parseLong(req.getParameter("id"));
        List<OrderItem> orderItems = orderItemDAO.findByOrderId(id);
        Order order = orderDAO.findById(id);
        
        Double total = 0.0;
        for (OrderItem orderItem : orderItems) {
            total += orderItem.getPrice() * orderItem.getQuantity();
        }
        
        req.setAttribute("ctotal", total);
        req.setAttribute("orderItems", orderItems);
        req.setAttribute("order", order);
        req.setAttribute("pageTitle", "Order Details"); 
        req.setAttribute("pageContent", "/orderItems.jsp");
        req.getRequestDispatcher("/dashboard.jsp").forward(req, resp);
    }

    private void editOrder(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Long orderId = Long.parseLong(req.getParameter("id"));
        String status = req.getParameter("status");
        orderDAO.updateOrderStatus(orderId, status);
        resp.sendRedirect("dashboard?mode=ORDERS");
    }

    private void showAdminHome(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Statistic Cards Data
        req.setAttribute("orderCount", orderDAO.countOrders());
        req.setAttribute("productCount", productDAO.countProducts());
        req.setAttribute("userCount", userDAO.countUsers());

        // Recent Orders
        List<Order> recentOrders = orderDAO.getRecentOrders(5);
        req.setAttribute("recentOrders", recentOrders);

        // Bar Chart Data
        Map<String, Integer> ordersPerProduct = orderDAO.getOrdersPerProduct();
        req.setAttribute("productNames", new ArrayList<>(ordersPerProduct.keySet()));
        req.setAttribute("orderCounts", new ArrayList<>(ordersPerProduct.values()));

        // Pie Chart Data
        Map<String, Integer> statusData = orderDAO.getOrderStatusCounts();
        req.setAttribute("statusLabels", new ArrayList<>(statusData.keySet()));
        req.setAttribute("statusCounts", new ArrayList<>(statusData.values()));

       
        req.setAttribute("pageTitle", "Dashboard");
        req.setAttribute("pageContent", "/admin-home.jsp");
        req.getRequestDispatcher("/dashboard.jsp").forward(req, resp);
    }

    private void showUsers(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<User> users = userDAO.findAll();
        
        req.setAttribute("orderCount", orderDAO.countOrders());
        req.setAttribute("productCount", productDAO.countProducts());
        req.setAttribute("userCount", userDAO.countUsers());

        req.setAttribute("users", users);
        
        req.setAttribute("pageTitle", "Users Management"); 
        req.setAttribute("pageContent", "/users.jsp");
        req.getRequestDispatcher("/dashboard.jsp").forward(req, resp);
    }

    private void showProducts(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<Product> products = productDAO.findAll();
        
        req.setAttribute("orderCount", orderDAO.countOrders());
        req.setAttribute("productCount", productDAO.countProducts());
        req.setAttribute("userCount", userDAO.countUsers());
        
        if(req.getParameter("save") != null) {
            req.setAttribute("save", Boolean.parseBoolean(req.getParameter("save")));
        }

        req.setAttribute("products", products);
        req.setAttribute("pageTitle", "Products Management"); 
        req.setAttribute("pageContent", "/products.jsp");
        req.getRequestDispatcher("/dashboard.jsp").forward(req, resp);
    }

    private void showOrders(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<Order> orders = orderDAO.findAll();
        
        req.setAttribute("orderCount", orderDAO.countOrders());
        req.setAttribute("productCount", productDAO.countProducts());
        req.setAttribute("userCount", userDAO.countUsers());
        req.setAttribute("orders", orderDAO.findAll());
        //req.setAttribute("orders", orders);
        req.setAttribute("pageTitle", "Orders Management"); 
        req.setAttribute("pageContent", "/orders.jsp");
        req.getRequestDispatcher("/dashboard.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String mode = req.getParameter("mode");
        String idStr = req.getParameter("id"); 

     // --- User Management  ---
        if ("UPDATE_USER".equals(mode)) {
            try {
                userDAO.updateRoleAndStatus(Long.parseLong(idStr), req.getParameter("role"), Boolean.parseBoolean(req.getParameter("active")));
                resp.sendRedirect("dashboard?mode=USERS");
                return; 
            } catch (Exception e) { e.printStackTrace(); }
        }

//        if ("DELETE_USER".equals(mode)) {
//            try {
//                userDAO.deleteById(Long.parseLong(idStr));
//                resp.sendRedirect("dashboard?mode=USERS");
//                return; 
//            } catch (Exception e) { 
//            	
//            	}
//        }
        // ------------------------------------
     // ---  Order Management  ---
        if ("EDITO".equals(mode)) {
            try {
                orderDAO.updateOrderStatus(Long.parseLong(idStr), req.getParameter("status"));
                resp.sendRedirect("dashboard?mode=ORDERS");
                return; 
            } catch (Exception e) { 
            	e.printStackTrace(); 
            	}
        }
     // ---  Product Management  ---
        try {
            // for Edit or add new , need name and data
        	if ("EDITP".equals(mode) || "ADDP".equals(mode)) {
            Product p = new Product();
            p.setName(req.getParameter("name"));
            p.setPrice(Double.parseDouble(req.getParameter("price")));
            p.setStock(Integer.parseInt(req.getParameter("stock")));
            p.setBarcode(req.getParameter("barcode"));
            
            
            String category = req.getParameter("category");
            p.setCategory(category != null ? category : "accessory");

            //  Update 
            if ("EDITP".equals(mode) && idStr != null && !idStr.isEmpty()) {
            	productDAO.updateProduct(p, Long.parseLong(idStr)); 
                resp.sendRedirect("dashboard?mode=PRODUCTS&update=true");
            } else if ("ADDP".equals(mode)) {
                productDAO.save(p);
                resp.sendRedirect("dashboard?mode=PRODUCTS&save=true");
            }
            return;
            } 
            
            
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("dashboard?mode=PRODUCTS&error=true");
        }
    }
}