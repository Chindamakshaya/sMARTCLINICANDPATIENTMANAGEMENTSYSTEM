package com.clinic.dao;

import com.clinic.model.AdminUser;
import com.clinic.util.DBConnection;
import java.sql.*;
import java.util.*;

/**
 * DAO for Admin User management
 */
public class AdminUserDAO {
    
    // Add new admin user
    public boolean addAdminUser(AdminUser user) {
        String query = "INSERT INTO admin_users (username, password_hash, email, role, is_active, created_date, last_login_date) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setString(1, user.getUsername());
            stmt.setString(2, user.getPasswordHash());
            stmt.setString(3, user.getEmail());
            stmt.setString(4, user.getRole());
            stmt.setBoolean(5, user.isActive());
            stmt.setLong(6, user.getCreatedDate());
            stmt.setLong(7, user.getLastLoginDate());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Get admin by username
    public AdminUser getAdminByUsername(String username) {
        String query = "SELECT * FROM admin_users WHERE username = ? AND is_active = true";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setString(1, username);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToAdminUser(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    // Get all admin users
    public List<AdminUser> getAllAdminUsers() {
        List<AdminUser> users = new ArrayList<>();
        String query = "SELECT * FROM admin_users WHERE is_active = true";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            while (rs.next()) {
                users.add(mapResultSetToAdminUser(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return users;
    }
    
    // Update admin user
    public boolean updateAdminUser(AdminUser user) {
        String query = "UPDATE admin_users SET email = ?, role = ?, is_active = ?, last_login_date = ? WHERE user_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setString(1, user.getEmail());
            stmt.setString(2, user.getRole());
            stmt.setBoolean(3, user.isActive());
            stmt.setLong(4, user.getLastLoginDate());
            stmt.setInt(5, user.getUserId());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Deactivate admin user
    public boolean deactivateAdminUser(int userId) {
        String query = "UPDATE admin_users SET is_active = false WHERE user_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setInt(1, userId);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Update last login time
    public boolean updateLastLogin(int userId) {
        String query = "UPDATE admin_users SET last_login_date = ? WHERE user_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setLong(1, System.currentTimeMillis());
            stmt.setInt(2, userId);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    private AdminUser mapResultSetToAdminUser(ResultSet rs) throws SQLException {
        return new AdminUser(
            rs.getInt("user_id"),
            rs.getString("username"),
            rs.getString("password_hash"),
            rs.getString("email"),
            rs.getString("role"),
            rs.getBoolean("is_active"),
            rs.getLong("created_date"),
            rs.getLong("last_login_date")
        );
    }
}
