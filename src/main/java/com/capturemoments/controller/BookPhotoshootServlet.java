package com.capturemoments.controller;

import java.io.IOException;
import java.sql.Date;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import com.capturemoments.dao.BookingDAO;
import com.capturemoments.model.Booking;

@WebServlet("/bookPhotoshoot")
public class BookPhotoshootServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if(session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        try {
            Integer userId = (Integer) session.getAttribute("userId");
            
            String shootType = request.getParameter("shootType");
            String packageType = request.getParameter("package");
            String dateStr = request.getParameter("date");
            String location = request.getParameter("location");
            String message = request.getParameter("message");
            
            if(shootType == null || packageType == null || dateStr == null || location == null ||
               shootType.isEmpty() || packageType.isEmpty() || dateStr.isEmpty() || location.isEmpty()) {
                response.sendRedirect("dashboard.jsp?msg=error");
                return;
            }
            
            Date bookingDate = Date.valueOf(dateStr);
            
            Booking booking = new Booking(userId, shootType, packageType, bookingDate, location, message);
            
            BookingDAO bookingDAO = new BookingDAO();
            boolean success = bookingDAO.createBooking(booking);
            
            if(success) {
                response.sendRedirect("dashboard.jsp?msg=success");
            } else {
                response.sendRedirect("dashboard.jsp?msg=error");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("dashboard.jsp?msg=error");
        }
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.sendRedirect("dashboard.jsp");
    }
}
