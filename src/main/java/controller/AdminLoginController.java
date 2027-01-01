package controller;

import dao.UserDAO;
import entity.User;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/admin/login")
public class AdminLoginController extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.getRequestDispatcher("/adminLogin.jsp")
               .forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
    	// get form data
    	System.out.println("Login Button Clicked!");
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        User user = userDAO.login(email, password);

        if (user != null && "ADMIN".equals(user.getRole())) {

            HttpSession session = req.getSession();
            session.setAttribute("loggedUser", user);
            resp.sendRedirect("dashboard"); // admin/dashboard

        } else {
        	// not login or not admin => go to adminLogin.jsp
            req.setAttribute("error", "Invalid Admin Credentials!");
            req.getRequestDispatcher("/adminLogin.jsp")
                   .forward(req, resp);
        }
    }
}