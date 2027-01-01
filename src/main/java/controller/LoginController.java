package controller;

import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import dao.ProductDAO;
import dao.ProductImageDAO;
import dao.UserDAO;
import entity.Cart;
import entity.Product;
import entity.ProductImage;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginController extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String mode = req.getParameter("mode");
        if (mode == null)
            mode = "LOGIN";
        
        switch (mode) {
            case "LOGIN":
                showLoginForm(req, resp);
                break;
                
            case "CHECK":
                loginUser(req, resp);
                break;
                
            case "LOGOUT":
                logoutUser(req, resp);
                break;

            default:
                showLoginForm(req, resp);
                break;
        }
    }

    private void logoutUser(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session != null)
            session.invalidate();
        resp.sendRedirect("home"); 
    }

    private void loginUser(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        
        User user = userDAO.login(email, password);
        
        if (user == null) {
            req.setAttribute("loginError", true);
            req.setAttribute("pageTitle", "Login:Online Shop");
            req.setAttribute("pageContent", "login.jsp");
            req.getRequestDispatcher("layout.jsp").forward(req, resp);
        } else {
           
            HttpSession session = req.getSession();
            session.setAttribute("loginUser", user);
            if (session.getAttribute("cart") == null) {
                session.setAttribute("cart", new Cart());
            }
            resp.sendRedirect("home");
        }
    }

    private void showLoginForm(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String mode = req.getParameter("mode");
        if (mode != null) {
            req.setAttribute("mode", mode);
        }
        req.setAttribute("pageTitle", "Login:Gadget Shop");
        req.setAttribute("pageContent", "login.jsp");
        req.getRequestDispatcher("layout.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doGet(req, resp);
    }
}