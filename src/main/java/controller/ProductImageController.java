package controller;

import java.io.IOException;
import java.nio.file.Path;
import java.util.Optional;

import dao.ProductImageDAO;
import entity.ProductImage;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

@WebServlet("/product-image")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,  // 1MB
    maxFileSize = 1024 * 1024 * 5,   // 5MB
    maxRequestSize = 1024 * 1024 * 10 // 10MB
)// for image upload in form data
public class ProductImageController extends HttpServlet {

    private final ProductImageDAO dao = new ProductImageDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        try {
            // 1️. Get Product ID
            long productId = Long.parseLong(req.getParameter("productId"));

            // 2️. Get uploaded file
            Part filePart = req.getPart("image");
            if (filePart == null || filePart.getSize() == 0) {
                resp.sendRedirect("products"); // nothing uploaded
                return;
            }

            String fileName = Path.of(filePart.getSubmittedFileName()).getFileName().toString();

            // 3️. Save file to server uploads folder
            String uploadDir = "D:\\javaEEws\\gadget_shop\\src\\main\\webapp\\admin\\uploads\\products";
            java.io.File dir = new java.io.File(uploadDir);
            if (!dir.exists()) dir.mkdirs(); // create folder if not exists

            String filePath = uploadDir + java.io.File.separator + fileName;
            filePart.write(filePath); // save file

            String relativePath = "admin/uploads/products/" + fileName; // path to save in DB

            // 4️. Check if product already has image
            Optional<ProductImage> existingImageOpt = dao.findByProductId(productId);

            if (existingImageOpt.isPresent()) {
                // UPDATE existing image
                ProductImage existingImage = existingImageOpt.get();
                existingImage.setImagePath(relativePath);
                dao.update(existingImage);
            } else {
                // SAVE new image
                ProductImage newImage = new ProductImage(productId, relativePath);
                dao.save(newImage);
            }

            // 5️.Redirect back to products page
            resp.sendRedirect("admin/dashboard?mode=PRODUCTS");

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("admin/dashboard?mode=PRODUCTS");
        }
    }
}