package com.capturemoments.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import com.capturemoments.model.Booking;
import com.capturemoments.util.DatabaseConnection;

public class BookingDAO {
    
    public boolean createBooking(Booking booking) {
        String query = "INSERT INTO bookings (user_id, shoot_type, package_type, booking_date, location, message, status) VALUES (?, ?, ?, ?, ?, ?, 'pending')";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pst = conn.prepareStatement(query)) {
            
            pst.setInt(1, booking.getUserId());
            pst.setString(2, booking.getShootType());
            pst.setString(3, booking.getPackageType());
            pst.setDate(4, booking.getBookingDate());
            pst.setString(5, booking.getLocation());
            pst.setString(6, booking.getMessage());
            
            int result = pst.executeUpdate();
            return result > 0;
            
        } catch (SQLException e) {
            System.out.println("❌ Booking creation failed!");
            e.printStackTrace();
            return false;
        }
    }
    
    public int getBookingCountByUser(int userId) {
        String query = "SELECT COUNT(*) FROM bookings WHERE user_id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pst = conn.prepareStatement(query)) {
            
            pst.setInt(1, userId);
            ResultSet rs = pst.executeQuery();
            
            if(rs.next()) {
                return rs.getInt(1);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    public List<Booking> getBookingsByUser(int userId) {
        List<Booking> bookings = new ArrayList<>();
        String query = "SELECT * FROM bookings WHERE user_id = ? ORDER BY created_at DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pst = conn.prepareStatement(query)) {
            
            pst.setInt(1, userId);
            ResultSet rs = pst.executeQuery();
            
            while(rs.next()) {
                Booking booking = new Booking();
                booking.setBookingId(rs.getInt("booking_id"));
                booking.setUserId(rs.getInt("user_id"));
                booking.setShootType(rs.getString("shoot_type"));
                booking.setPackageType(rs.getString("package_type"));
                booking.setBookingDate(rs.getDate("booking_date"));
                booking.setLocation(rs.getString("location"));
                booking.setStatus(rs.getString("status"));
                booking.setCreatedAt(rs.getTimestamp("created_at"));
                bookings.add(booking);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return bookings;
    }
    public List<Booking> getAllBookings() {
        List<Booking> bookings = new ArrayList<>();
        String query = "SELECT * FROM bookings ORDER BY created_at DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pst = conn.prepareStatement(query)) {
            
            ResultSet rs = pst.executeQuery();
            
            while(rs.next()) {
                Booking booking = new Booking();
                booking.setBookingId(rs.getInt("booking_id"));
                booking.setUserId(rs.getInt("user_id"));
                booking.setShootType(rs.getString("shoot_type"));
                booking.setPackageType(rs.getString("package_type"));
                booking.setBookingDate(rs.getDate("booking_date"));
                booking.setLocation(rs.getString("location"));
                booking.setStatus(rs.getString("status"));
                booking.setCreatedAt(rs.getTimestamp("created_at"));
                bookings.add(booking);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return bookings;
    }

    public boolean updateBookingStatus(int bookingId, String newStatus) {
        String query = "UPDATE bookings SET status = ? WHERE booking_id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pst = conn.prepareStatement(query)) {
            
            pst.setString(1, newStatus);
            pst.setInt(2, bookingId);
            
            int result = pst.executeUpdate();
            return result > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

}

