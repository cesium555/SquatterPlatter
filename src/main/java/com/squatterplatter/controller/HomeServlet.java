package com.squatterplatter.controller;

import com.squatterplatter.dao.InventoryDAO;
import com.squatterplatter.dao.DonationDAO;
import com.squatterplatter.dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet({"/home", "/"})
public class HomeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        System.out.println("=== HomeServlet called ===");
        
        // Check if user is already logged in
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("user") != null) {
            String role = (String) session.getAttribute("userRole");
            System.out.println("User logged in as: " + role + " - redirecting to dashboard");
            
            // Redirect to appropriate dashboard
            if ("ADMIN".equals(role) || "STAFF".equals(role)) {
                response.sendRedirect(request.getContextPath() + "/admin/dashboard");
            } else {
                response.sendRedirect(request.getContextPath() + "/dashboard");
            }
            return;
        }
        
        // User not logged in - show home page
        System.out.println("User not logged in - showing home page");
        
        try {
            InventoryDAO inventoryDAO = new InventoryDAO();
            DonationDAO donationDAO = new DonationDAO();
            UserDAO userDAO = new UserDAO();
            
            request.setAttribute("totalMeals", inventoryDAO.getTotalMealsShared());
            request.setAttribute("activeUsers", userDAO.getAllUsers().size());
            request.setAttribute("totalDonations", donationDAO.getTotalDonationCount());
            request.setAttribute("partnerBranches", 25);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        request.getRequestDispatcher("/WEB-INF/pages/index.jsp").forward(request, response);
    }
}