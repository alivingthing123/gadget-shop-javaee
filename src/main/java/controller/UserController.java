package controller;

import java.io.IOException;
import java.util.List;
import dao.UserDAO;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/users")
public class UserController extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String mode = req.getParameter("mode");
        if (mode == null) mode = "";

        switch (mode) {
            case "REGISTER":
                showForm(req, resp, "Register: Gadget Shop", "user/user-create.jsp");
                break;
            case "LIST":
                
                List<User> users = userDAO.findAll();
                req.setAttribute("users", users);
                showForm(req, resp, "Users List", "user/user-list.jsp");
                break;
            case "CHANGE":
                showForm(req, resp, "Edit User", "user/user-edit.jsp");
                break;
            case "LOGOUT":
                req.getSession().invalidate();
                resp.sendRedirect(req.getContextPath() + "/login.jsp");
                break;
            default:
                resp.sendRedirect("login.jsp");
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String mode = req.getParameter("mode");
        
        if ("LOGIN".equals(mode)) {
            processLogin(req, resp);
        } else if ("SAVE".equals(mode)) {
            saveRegisterUser(req, resp);
        } else if ("UPDATE".equals(mode)) {
            saveUpdateUser(req, resp);
        } else if ("UPDATE_USER".equals(mode)) {
            
            adminUpdateUser(req, resp);
        } else if ("DELETE_USER".equals(mode)) {
            
            deleteUser(req, resp);
        }
    }

    private void processLogin(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = userDAO.login(req.getParameter("email"), req.getParameter("password"));
        if (user != null) {
            req.getSession().setAttribute("loginUser", user);
            resp.sendRedirect("products");
        } else {
            req.setAttribute("error", true);
            showForm(req, resp, "Login: Gadget Shop", "login.jsp");
        }
    }

    private void saveRegisterUser(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = new User(req.getParameter("name"), req.getParameter("email"), req.getParameter("password"), "USER");
        user.setActive(true);
        if (userDAO.save(user) != null) {
            req.setAttribute("save", true);
            showForm(req, resp, "Login", "login.jsp");
        } else {
            req.setAttribute("error", true);
            showForm(req, resp, "Register", "user/user-create.jsp");
        }
    }

    private void saveUpdateUser(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Long id = Long.parseLong(req.getParameter("id"));
        User user = new User(req.getParameter("name"), req.getParameter("email"), req.getParameter("password"), "USER");
        user.setActive(true);
        if (userDAO.updateUser(user, id)) {
            req.getSession().invalidate();
            req.setAttribute("update", true);
            showForm(req, resp, "Login", "login.jsp");
        } else {
            showForm(req, resp, "Edit User", "user/user-edit.jsp");
        }
    }

    private void adminUpdateUser(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Long id = Long.parseLong(req.getParameter("id"));
        String role = req.getParameter("role");
        boolean active = Boolean.parseBoolean(req.getParameter("active"));
        
        
        if (userDAO.updateRoleAndStatus(id, role, active)) {
            resp.sendRedirect("users?mode=LIST");
        } else {
            resp.sendRedirect("users?mode=LIST&error=true");
        }
    }

    private void deleteUser(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Long id = Long.parseLong(req.getParameter("id"));
        
        if (userDAO.deleteById(id)) {
            resp.sendRedirect("users?mode=LIST");
        } else {
            resp.sendRedirect("users?mode=LIST&error=true");
        }
    }

    private void showForm(HttpServletRequest req, HttpServletResponse resp, String title, String page) throws ServletException, IOException {
        req.setAttribute("pageTitle", title);
        req.setAttribute("pageContent", page);
        req.getRequestDispatcher("layout.jsp").forward(req, resp);
    }
}