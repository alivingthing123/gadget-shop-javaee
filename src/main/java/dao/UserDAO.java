package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import entity.User;
import util.DBUtil;

public class UserDAO {

    // SAVE USER (Register)
    public User save(User user) {
        String sql = "INSERT INTO users (name, email, password, role, active) VALUES (?, ?, ?, ?, ?)";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, user.getName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPassword());
            ps.setString(4, user.getRole());
            ps.setBoolean(5, user.isActive());
            if (ps.executeUpdate() > 0) {
                ResultSet rs = ps.getGeneratedKeys();
                if (rs.next()) user.setId(rs.getLong(1));
                return user;
            }
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }

    // LOGIN (Check Email & Password)
    public User login(String email, String password) {
        System.out.println("Checking Login for: " + email);
        
        String sql = "SELECT * FROM users WHERE email = ? AND password = ? AND active = ?";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, email);
            ps.setString(2, password);
            ps.setBoolean(3, true);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return new User(rs.getLong("id"), rs.getString("name"), rs.getString("email"), 
                                rs.getString("password"), rs.getString("role"), rs.getBoolean("active"));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }

    // UPDATE USER (Profile Update)
    public boolean updateUser(User user, Long id) {
        String sql = "UPDATE users SET name=?, email=?, password=?, role=?, active=? WHERE id=?";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, user.getName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPassword());
            ps.setString(4, user.getRole());
            ps.setBoolean(5, user.isActive());
            ps.setLong(6, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    // FIND BY ID
    public User findById(Long id) {
        String sql = "SELECT * FROM users WHERE id = ?";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setLong(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return new User(rs.getLong("id"), rs.getString("name"), rs.getString("email"), 
                                rs.getString("password"), rs.getString("role"), rs.getBoolean("active"));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }

    // --- Admin Dashboard ---

    // 1. COUNT ALL ACTIVE USERS 
    public int countUsers() {
        
        String sql = "SELECT COUNT(*) FROM users WHERE active = true";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) { e.printStackTrace(); }
        return 0;
    }

    // 2. FIND ALL ACTIVE USERS 
    public List<User> findAll() {
        List<User> users = new ArrayList<>();
       
        String sql = "SELECT * FROM users ORDER BY id DESC";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                users.add(new User(
                		rs.getLong("id"),
                		rs.getString("name"),
                		rs.getString("email"), 
                		rs.getString("password"), 
                        rs.getString("role"), 
                        rs.getBoolean("active")));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return users;
    }

    // 3. UPDATE ROLE AND STATUS 
    public boolean updateRoleAndStatus(Long id, String role, boolean active) {
        String sql = "UPDATE users SET role = ?, active = ? WHERE id = ?";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, role);
            ps.setBoolean(2, active);
            ps.setLong(3, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    // 4. SOFT DELETE USER BY ID (Logic Update)
    public boolean deleteById(Long id) {
        
        String sql = "UPDATE users SET active = false WHERE id = ?";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setLong(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }
}