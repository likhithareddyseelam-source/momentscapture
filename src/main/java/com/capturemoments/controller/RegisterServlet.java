package com.capturemoments.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.capturemoments.dao.UserDAO;
import com.capturemoments.model.User;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Get form parameters
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String fullName = request.getParameter("fullName");
        
        // Create User object
        User user = new User(username, email, password, fullName);
        
        // Create UserDAO instance
        UserDAO userDAO = new UserDAO();
        
        // Register user
        if (userDAO.registerUser(user)) {
            // Success - redirect to login with success message
            response.sendRedirect("login.jsp?msg=success");
        } else {
            // Failed - redirect back to register with error
            response.sendRedirect("register.jsp?msg=error");
        }
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Redirect GET requests to register page
        response.sendRedirect("register.jsp");
    }
}
