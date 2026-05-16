package com.squatterplatter.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("")  // Handles the root URL "/"
public class SmartRootServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        System.out.println("=== SmartRootServlet ===");
        
        HttpSession session = request.getSession(false);
        
        if (session != null && session.getAttribute("user") != null) {
            String role = (String) session.getAttribute("userRole");
            System.out.println("User logged in, role: " + role);
            
            // Redirect to appropriate dashboard
            if ("ADMIN".equals(role) || "STAFF".equals(role)) {
                response.sendRedirect(request.getContextPath() + "/admin/dashboard");
            } else {
                response.sendRedirect(request.getContextPath() + "/dashboard");
            }
        } else {
            System.out.println("User not logged in - redirecting to home");
            response.sendRedirect(request.getContextPath() + "/home");
        }
    }
}