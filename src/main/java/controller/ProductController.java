package controller;

import java.io.IOException;
import java.util.List;
import java.util.Optional;

import dao.ProductDAO;
import dao.ProductImageDAO;
import entity.Product;
import entity.ProductImage;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/products")
public class ProductController extends HttpServlet {
    private final ProductDAO productDAO = new ProductDAO();
    private final ProductImageDAO productImageDAO = new ProductImageDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    	
        String mode = req.getParameter("mode");
        
        if (mode == null || mode.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/home");
            return;
        }
        
        System.out.println("in the product controller mode=" + mode);
        
        switch (mode) {
        	case "LIST":
            // Admin=>product list 
            break;
            case "DETAIL":
                showProductDeatil(req, resp);
                break;
            default:
                showProductList(req, resp);
                break;
        }
    }

    
    private void showProductList(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        
        List<Product> productList = productDAO.findAll();
        req.setAttribute("products", productList);
        req.setAttribute("pageContent", "products.jsp");
        req.setAttribute("pageTitle", "Our Gadgets List");
        req.getRequestDispatcher("layout.jsp").forward(req, resp);
    }

    
    private void showProductDeatil(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        try {
            Long productId = Long.parseLong(req.getParameter("id"));
            Optional<Product> productOpt = productDAO.findById(productId);
            
            if (productOpt.isEmpty()) {
                resp.sendRedirect("products"); 
            } else {
                Product product = productOpt.get();
                
                Optional<ProductImage> imageOpt = productImageDAO.findByProductId(product.getId());
                
                req.setAttribute("product", product);
                if(imageOpt.isPresent()) {
                    req.setAttribute("productImage", imageOpt.get());
                }
                
                req.setAttribute("pageTitle", "View Product Detail");
                req.setAttribute("pageContent", "product-detail.jsp");
                req.getRequestDispatcher("layout.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            resp.sendRedirect("products");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        
       
        String mode = req.getParameter("mode");

        if ("ADDP".equals(mode)) { 
            try {
                
                String name = req.getParameter("name");
                double price = Double.parseDouble(req.getParameter("price"));
                int stock = Integer.parseInt(req.getParameter("stock"));
                String barcode = req.getParameter("barcode");
                
                String category = req.getParameter("category"); 

                entity.Product product = new entity.Product();
                product.setName(name);
                product.setPrice(price);
                product.setStock(stock);
                product.setBarcode(barcode);
                product.setCategory(category); 

                
                productDAO.save(product);

                resp.sendRedirect("admin/dashboard?mode=PRODUCTS");
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}