package com.capturemoments.dao;

import java.sql.*;
import com.capturemoments.model.User;
import com.capturemoments.util.DatabaseConnection;

public class UserDAO {
    
    public boolean registerUser(User user) {
        String query = "INSERT INTO users (username, email, password, full_name) VALUES (?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pst = conn.prepareStatement(query)) {
            
            pst.setString(1, user.getUsername());
            pst.setString(2, user.getEmail());
            pst.setString(3, user.getPassword());
            pst.setString(4, user.getFullName());
            
            int result = pst.executeUpdate();
            return result > 0;
            
        } catch (Exception e) {
            System.out.println("❌ Registration failed!");
            e.printStackTrace();
            return false;
        }
    }
    
    public User loginUser(String username, String password) {
        String query = "SELECT * FROM users WHERE username = ? AND password = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pst = conn.prepareStatement(query)) {
            
            pst.setString(1, username);
            pst.setString(2, password);
            
            ResultSet rs = pst.executeQuery();
            
            if (rs.next()) {
                User user = new User();
                user.setUserId(rs.getInt("user_id"));
                user.setUsername(rs.getString("username"));
                user.setEmail(rs.getString("email"));
                user.setFullName(rs.getString("full_name"));
                return user;
            }
            
        } catch (Exception e) {
            System.out.println("❌ Login failed!");
            e.printStackTrace();
        }
        return null;
    }
}
