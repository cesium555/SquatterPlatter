package com.squatterplatter.controller;

import com.squatterplatter.dao.*;
import com.squatterplatter.model.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/auth");
            return;
        }
        
        User user = (User) session.getAttribute("user");
        String userRole = (String) session.getAttribute("userRole");
        int userId = (int) session.getAttribute("userId");
        
        try {
            loadDashboardByRole(request, userId, userRole);
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Error loading dashboard data");
        }
        
        request.setAttribute("user", user);
        request.getRequestDispatcher("/WEB-INF/pages/dashboard.jsp").forward(request, response);
    }
    
    private void loadDashboardByRole(HttpServletRequest request, int userId, String role) throws SQLException {
        InventoryDAO inventoryDAO = new InventoryDAO();
        DonationDAO donationDAO = new DonationDAO();
        RequestDAO requestDAO = new RequestDAO();
        
        request.setAttribute("totalItems", inventoryDAO.getTotalItemCount());
        request.setAttribute("lowStockCount", inventoryDAO.getLowStockCount());
        
        switch (role) {
            case "ADMIN":
            case "STAFF":
                request.setAttribute("totalDonations", donationDAO.getTotalDonationCount());
                request.setAttribute("totalUsers", new UserDAO().getAllUsers().size());
                request.setAttribute("pendingRequests", requestDAO.getAllPendingRequests().size());
                request.setAttribute("recentDonations", donationDAO.getRecentDonations());
                break;
            case "DONOR":
                request.setAttribute("myDonations", donationDAO.getDonationCountByUser(userId));
                request.setAttribute("itemsDonated", donationDAO.getTotalDonatedByUser(userId));
                break;
            case "RECIPIENT":
                List<FoodRequest> reqs = requestDAO.getRequestsByUser(userId);
                int pending = 0, approved = 0;
                for (FoodRequest r : reqs) {
                    if ("PENDING".equals(r.getStatus())) pending++;
                    if ("APPROVED".equals(r.getStatus())) approved++;
                }
                request.setAttribute("pendingRequests", pending);
                request.setAttribute("approvedRequests", approved);
                break;
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("updateProfile".equals(action)) {
            handleProfileUpdate(request, response);
        }
    }
    
    private void handleProfileUpdate(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = (User) session.getAttribute("user");
        
        user.setFullName(request.getParameter("fullName"));
        user.setEmail(request.getParameter("email"));
        user.setPhone(request.getParameter("phone"));
        user.setAddress(request.getParameter("address"));
        
        try {
            new UserDAO().updateUser(user);
            session.setAttribute("user", user);
            request.setAttribute("success", "Profile updated successfully");
        } catch (SQLException e) {
            request.setAttribute("error", "Failed to update profile");
        }
        doGet(request, response);
    }
}