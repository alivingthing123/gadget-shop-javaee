package controller;

import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import dao.ProductDAO;
import dao.ProductImageDAO; 
import entity.Product;
import entity.ProductImage;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/home")
public class HomeController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final ProductDAO productDAO = new ProductDAO();
    private final ProductImageDAO productImgDAO = new ProductImageDAO(); 

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // read category from url
        String category = req.getParameter("category"); 
        List<Product> products;

        if (category != null && !category.isEmpty()) {
            products = productDAO.findByCategoryName(category);
        } else {
            products = productDAO.findAll();
        }

        // Product Images 
        List<ProductImage> prodImgs = productImgDAO.findAll();
        Map<Long, String> images = new HashMap<>();
        for (ProductImage img : prodImgs) {
            images.put(img.getProductId(), img.getImagePath());
        }

        req.setAttribute("products", products);
        req.setAttribute("images", images);
        req.setAttribute("pageTitle", "Home: Gadget Shop");
        req.setAttribute("pageContent", "home.jsp");
        req.getRequestDispatcher("layout.jsp").forward(req, resp);
    }
}