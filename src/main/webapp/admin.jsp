<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%
    // Simple admin authentication (you can enhance this)
    String adminUser = (String) session.getAttribute("adminUser");
    if(adminUser == null) {
        response.sendRedirect("admin-login.jsp");
        return;
    }
    
    // Get all bookings for admin view
    com.capturemoments.dao.BookingDAO bookingDAO = new com.capturemoments.dao.BookingDAO();
    List<com.capturemoments.model.Booking> allBookings = bookingDAO.getAllBookings();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Panel - CaptureMoments</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }
        
        .admin-header {
            background: white;
            padding: 20px;
            border-radius: 15px;
            margin-bottom: 30px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        
        .admin-header h1 {
            color: #667eea;
            text-align: center;
        }
        
        .bookings-table {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
        }
        
        thead {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        
        th, td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #eee;
        }
        
        .status-select {
            padding: 8px 12px;
            border-radius: 8px;
            border: 1px solid #ddd;
            background: white;
            cursor: pointer;
        }
        
        .status-pending { background: #ffa500; color: white; }
        .status-confirmed { background: #43e97b; color: white; }
        .status-completed { background: #4facfe; color: white; }
        .status-cancelled { background: #ff4757; color: white; }
        
        .update-btn {
            background: #667eea;
            color: white;
            padding: 8px 15px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
        }
        
        .update-btn:hover {
            background: #5a67d8;
        }
        
        .logout-btn {
            background: #ff4757;
            color: white;
            padding: 10px 20px;
            text-decoration: none;
            border-radius: 8px;
            float: right;
        }
    </style>
</head>
<body>
    <div class="admin-header">
        <h1>🔧 Admin Panel - Booking Management</h1>
        <a href="admin-logout.jsp" class="logout-btn">Logout</a>
    </div>
    
    <div class="bookings-table">
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>User</th>
                    <th>Shoot Type</th>
                    <th>Package</th>
                    <th>Date</th>
                    <th>Location</th>
                    <th>Current Status</th>
                    <th>Update Status</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <%
                    java.text.SimpleDateFormat dateFormat = new java.text.SimpleDateFormat("dd-MMM-yyyy");
                    
                    for(com.capturemoments.model.Booking booking : allBookings) {
                        String statusClass = "status-" + booking.getStatus().toLowerCase();
                %>
                <tr>
                    <td>#<%= booking.getBookingId() %></td>
                    <td>User <%= booking.getUserId() %></td>
                    <td style="text-transform: capitalize;"><%= booking.getShootType() %></td>
                    <td style="text-transform: capitalize;"><%= booking.getPackageType() %></td>
                    <td><%= dateFormat.format(booking.getBookingDate()) %></td>
                    <td><%= booking.getLocation() %></td>
                    <td>
                        <span class="<%= statusClass %>" style="padding: 6px 12px; border-radius: 15px; font-weight: 600;">
                            <%= booking.getStatus().toUpperCase() %>
                        </span>
                    </td>
                    <td>
                        <form action="updateBookingStatus" method="post" style="display: inline;">
                            <input type="hidden" name="bookingId" value="<%= booking.getBookingId() %>">
                            <select name="newStatus" class="status-select">
                                <option value="pending" <%= "pending".equals(booking.getStatus()) ? "selected" : "" %>>Pending</option>
                                <option value="confirmed" <%= "confirmed".equals(booking.getStatus()) ? "selected" : "" %>>Confirmed</option>
                                <option value="completed" <%= "completed".equals(booking.getStatus()) ? "selected" : "" %>>Completed</option>
                                <option value="cancelled" <%= "cancelled".equals(booking.getStatus()) ? "selected" : "" %>>Cancelled</option>
                            </select>
                        </td>
                        <td>
                            <button type="submit" class="update-btn">Update</button>
                        </td>
                        </form>
                </tr>
                <%
                    }
                %>
            </tbody>
        </table>
    </div>
</body>
</html>
