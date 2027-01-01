package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import entity.Order;
import entity.OrderItem;
import entity.Product;
import util.DBUtil;

public class OrderItemDAO {

    // SAVE ORDER ITEM BY IDs
    public boolean save(Long orderId, Long productId, int quantity) {
        String sql = "INSERT INTO order_items (order_id, product_id, quantity) VALUES (?, ?, ?)";

        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setLong(1, orderId);
            ps.setLong(2, productId);
            ps.setInt(3, quantity);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // FIND ORDER ITEM BY ID
    public OrderItem findById(Long id) {
        String sql = """
            SELECT oi.id, oi.order_id, oi.product_id, oi.quantity, p.price
            FROM order_items oi
            JOIN products p ON oi.product_id = p.id
            WHERE oi.id = ?
        """;

        OrderItem item = null;

        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setLong(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Order order = new Order();
                order.setId(rs.getLong("order_id"));

                Product product = new Product();
                product.setId(rs.getLong("product_id"));
                product.setPrice(rs.getDouble("price"));

                item = new OrderItem(
                        rs.getLong("id"),
                        order,
                        product,
                        rs.getInt("quantity"),
                        rs.getDouble("price")
                );
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return item;
    }

    // FIND ALL ORDER ITEMS
    public List<OrderItem> findAll() {
        List<OrderItem> list = new ArrayList<>();
        String sql = """
            SELECT oi.id, oi.order_id, oi.product_id, oi.quantity, p.price
            FROM order_items oi
            JOIN products p ON oi.product_id = p.id
        """;

        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Order order = new Order();
                order.setId(rs.getLong("order_id"));

                Product product = new Product();
                product.setId(rs.getLong("product_id"));
                product.setPrice(rs.getDouble("price"));

                OrderItem item = new OrderItem(
                        rs.getLong("id"),
                        order,
                        product,
                        rs.getInt("quantity"),
                        rs.getDouble("price")
                );

                list.add(item);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // FIND ORDER ITEMS BY ORDER ID
    public List<OrderItem> findByOrderId(Long orderId) {
        List<OrderItem> list = new ArrayList<>();
        String sql = """
            SELECT oi.id, oi.order_id, oi.product_id, oi.quantity, p.price, p.name
            FROM order_items oi
            JOIN products p ON oi.product_id = p.id
            WHERE oi.order_id = ?
        """;

        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setLong(1, orderId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Order order = new Order();
                order.setId(rs.getLong("order_id"));

                Product product = new Product();
                product.setId(rs.getLong("product_id"));
                product.setPrice(rs.getDouble("price"));
                product.setName(rs.getString("name"));
                

                OrderItem item = new OrderItem(
                        rs.getLong("id"),
                        order,
                        product,
                        rs.getInt("quantity"),
                        rs.getDouble("price")
                );

                list.add(item);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // DELETE ORDER ITEM
    public boolean delete(Long id) {
        String sql = "DELETE FROM order_items WHERE id = ?";

        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setLong(1, id);
            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
}
