package controller;

import java.io.IOException;
import java.util.Optional;

import dao.ProductDAO;
import entity.Cart;
import entity.Product;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/carts")
public class CartController extends HttpServlet {

    private final ProductDAO productDAO = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String mode = req.getParameter("mode");
        if (mode == null) mode = "";

        switch (mode) {
            case "ADD":
                addToCart(req, resp);
                break;
            case "ORDER":
                orderNowItem(req, resp);
                break;
            case "VIEW":
                viewCart(req, resp);
                break;
            case "REMOVE":
                removeFromCart(req, resp);
                break;
            default:
                resp.sendRedirect("products");
                break;
        }
    }

    private void addToCart(HttpServletRequest req, HttpServletResponse resp)
            throws IOException, ServletException {

        
        String productIdStr = req.getParameter("productId");
        String qtyStr = req.getParameter("qty");

        if (productIdStr == null || qtyStr == null) {
            resp.sendRedirect("products");
            return;
        }

        // 2. Login Check 
        HttpSession session = req.getSession();
        User loginUser = (User) session.getAttribute("loginUser");

        if (loginUser == null) {
            
            resp.sendRedirect("login.jsp");
            return;
        }

        try {
            Long id = Long.parseLong(productIdStr);
            Integer qty = Integer.parseInt(qtyStr);

            // 3. Find Product
            Optional<Product> productOpt = productDAO.findById(id);
            if (productOpt.isPresent()) {
            	Product product = productOpt.get();
            	
            	if (product.getStock() <= 0 || qty > product.getStock()) {
                    //no stock or higher than stock go back productpage
                    resp.sendRedirect("products?id=" + id + "&error=outofstock");
                    return;
                }
            	
                // 4. Get or Create Cart in Session
                Cart cart = (Cart) session.getAttribute("cart");
                if (cart == null) {
                    cart = new Cart();
                    session.setAttribute("cart", cart);
                }

                // 5. Add to Cart
                cart.addItem(productOpt.get(), qty);
                
                // 6. Redirect to VIEW mode 
                resp.sendRedirect("carts?mode=VIEW");
            } else {
                resp.sendRedirect("products");
            }
        } catch (NumberFormatException e) {
            resp.sendRedirect("products");
        }
    }

    private void viewCart(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        
        if (session.getAttribute("loginUser") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        Cart cart = (Cart) session.getAttribute("cart");
        if (cart == null) {
            cart = new Cart();
            session.setAttribute("cart", cart);
        }
        
        req.setAttribute("pageTitle", "My Shopping Cart");
        req.setAttribute("pageContent", "cart.jsp");
        req.getRequestDispatcher("layout.jsp").forward(req, resp);
    }

    private void removeFromCart(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        HttpSession session = req.getSession();
        if (session.getAttribute("loginUser") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        Cart cart = (Cart) session.getAttribute("cart");
        String productIdStr = req.getParameter("productId");
        
        if (cart != null && productIdStr != null) {
            cart.removeItem(Long.parseLong(productIdStr));
        }
        resp.sendRedirect("carts?mode=VIEW");
    }

    private void orderNowItem(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        HttpSession session = req.getSession();
        if (session.getAttribute("loginUser") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        String productId = req.getParameter("productId");
        String qty = req.getParameter("qty");

        resp.sendRedirect("orders?mode=CREATE&pid=" + productId + "&qty=" + qty);
        
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        doGet(req, resp);
    }
}