package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Optional;

import entity.ProductImage;
import util.DBUtil;

public class ProductImageDAO {

    // SAVE NEW IMAGE
    public ProductImage save(ProductImage image) {
        String sql = "INSERT INTO product_image (product_id, image_path) VALUES (?, ?)";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setLong(1, image.getProductId());
            ps.setString(2, image.getImagePath());

            int rows = ps.executeUpdate();
            if (rows > 0) {
                return image;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    // UPDATE EXISTING IMAGE
    public boolean update(ProductImage image) {
        String sql = "UPDATE product_image SET image_path=? WHERE product_id=?";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, image.getImagePath());
            ps.setLong(2, image.getProductId());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // FIND IMAGE BY PRODUCT ID
    public Optional<ProductImage> findByProductId(Long productId) {
        String sql = "SELECT * FROM product_image WHERE product_id=?";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setLong(1, productId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                ProductImage image = new ProductImage(
                        rs.getLong("id"),
                        rs.getLong("product_id"),
                        rs.getString("image_path")
                );
                return Optional.of(image);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return Optional.empty();
    }
 // FIND ALL IMAGES
    public java.util.List<ProductImage> findAll() {
        java.util.List<ProductImage> list = new java.util.ArrayList<>();
        String sql = "SELECT * FROM product_image";
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                ProductImage image = new ProductImage(
                        rs.getLong("id"),
                        rs.getLong("product_id"),
                        rs.getString("image_path")
                );
                list.add(image);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
}