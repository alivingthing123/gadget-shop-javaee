package dao;

import java.sql.*;
import java.util.HashMap;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import entity.Order;
import entity.User;
import util.DBUtil;

public class OrderDAO {
    private static final UserDAO userDAO = new UserDAO();

    // 1. Save Order
    public Order save(Order order) {
        String sql = "INSERT INTO orders (user_id, total, orderDate, status) VALUES (?, ?, ?, ?)";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setLong(1, order.getUser().getId());
            ps.setDouble(2, order.getTotal());
            ps.setTimestamp(3, new Timestamp(order.getOrderDate().getTime()));
            ps.setString(4, order.getStatus() != null ? order.getStatus() : "PENDING");
            if (ps.executeUpdate() > 0) {
                ResultSet rs = ps.getGeneratedKeys();
                if (rs.next()) order.setId(rs.getLong(1));
                return order;
            }
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }

    // 2. Find By ID
    public Order findById(Long id) {
        String sql = "SELECT * FROM orders WHERE id = ?";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setLong(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                User user = userDAO.findById(rs.getLong("user_id"));
                return new Order(rs.getLong("id"), user, rs.getDouble("total"), rs.getTimestamp("orderDate"), rs.getString("status"));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }

    // 3. Count Total Orders (Dashboard Statistic)
    public int countOrders() {
        String sql = "SELECT COUNT(*) FROM orders";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) { e.printStackTrace(); }
        return 0;
    }

    // 4. Find All Orders (For Admin Table View)
    public List<Order> findAll() {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT * FROM orders ORDER BY id DESC";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                User user = userDAO.findById(rs.getLong("user_id"));
                list.add(new Order(rs.getLong("id"), user, rs.getDouble("total"), rs.getTimestamp("orderDate"), rs.getString("status")));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // 5. Get Recent Orders (For Dashboard Table)
    public List<Order> getRecentOrders(int limit) {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT * FROM orders ORDER BY orderDate DESC LIMIT ?";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, limit);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                User user = userDAO.findById(rs.getLong("user_id"));
                list.add(new Order(rs.getLong("id"), user, rs.getDouble("total"), rs.getTimestamp("orderDate"), rs.getString("status")));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // 6. Orders Per Product (For Bar Chart)
    public Map<String, Integer> getOrdersPerProduct() {
        Map<String, Integer> data = new HashMap<>();
     //  sum
        String sql = "SELECT p.name, SUM(IFNULL(oi.quantity, 0)) as order_count " +
                     "FROM products p " +
                     "LEFT JOIN order_items oi ON p.id = oi.product_id " +
                     "GROUP BY p.name";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                data.put(rs.getString("name"), rs.getInt("order_count"));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return data;
    }

    // 7. Order Status Distribution (For Pie Chart)
    public Map<String, Integer> getOrderStatusCounts() {
        Map<String, Integer> data = new HashMap<>();
        String sql = "SELECT status, COUNT(*) as status_count FROM orders GROUP BY status";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                data.put(rs.getString("status"), rs.getInt("status_count"));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return data;
    }

    // 8. Update Order Status
    public boolean updateOrderStatus(Long orderId, String status) {
        String sql = "UPDATE orders SET status = ? WHERE id = ?";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setLong(2, orderId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    public boolean updateOrderTotal(Long id, double total) {
        String sql = "UPDATE orders SET total=? WHERE id=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setDouble(1, total);
            ps.setLong(2, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    public List<Order> findOrdersByUserId(Long userId) {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT * FROM orders WHERE user_id = ? ORDER BY id DESC";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setLong(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                User user = new User(); user.setId(userId);
                orders.add(new Order(rs.getLong("id"), user, rs.getDouble("total"), rs.getTimestamp("orderDate"), rs.getString("status")));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return orders;
    }
}