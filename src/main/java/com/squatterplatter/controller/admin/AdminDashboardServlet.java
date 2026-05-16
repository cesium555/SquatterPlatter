package com.squatterplatter.controller.admin;

import java.io.IOException;
import java.sql.SQLException;

import com.squatterplatter.dao.DonationDAO;
import com.squatterplatter.dao.InventoryDAO;
import com.squatterplatter.dao.RequestDAO;
import com.squatterplatter.dao.UserDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/auth");
            return;
        }
        
        String role = (String) session.getAttribute("userRole");
        if (!"ADMIN".equals(role) && !"STAFF".equals(role)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }
        
        loadDashboardData(request);
        request.getRequestDispatcher("/WEB-INF/pages/admin/admin-dashboard.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        HttpSession session = request.getSession();
        int userId = (int) session.getAttribute("userId");
        
        System.out.println("=== AdminDashboard POST: action=" + action + " ===");
        
        try {
            RequestDAO requestDAO = new RequestDAO();
            
            if ("approve".equals(action)) {
                int requestId = Integer.parseInt(request.getParameter("requestId"));
                if (requestDAO.approveRequest(requestId, userId)) {
                    request.setAttribute("success", "Request #" + requestId + " approved! Inventory updated.");
                } else {
                    request.setAttribute("error", "Failed to approve. Check stock availability.");
                }
            } else if ("reject".equals(action)) {
                int requestId = Integer.parseInt(request.getParameter("requestId"));
                String reason = request.getParameter("reason");
                if (requestDAO.rejectRequest(requestId, userId, reason)) {
                    request.setAttribute("success", "Request #" + requestId + " rejected.");
                } else {
                    request.setAttribute("error", "Failed to reject request.");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error: " + e.getMessage());
        }
        
        loadDashboardData(request);
        request.getRequestDispatcher("/WEB-INF/pages/admin/admin-dashboard.jsp").forward(request, response);
    }
    
    private void loadDashboardData(HttpServletRequest request) {
        try {
            UserDAO userDAO = new UserDAO();
            InventoryDAO inventoryDAO = new InventoryDAO();
            DonationDAO donationDAO = new DonationDAO();
            RequestDAO requestDAO = new RequestDAO();
            
            request.setAttribute("allUsers", userDAO.getAllUsers());
            request.setAttribute("totalUsers", userDAO.getAllUsers().size());
            request.setAttribute("totalItems", inventoryDAO.getTotalItemCount());
            request.setAttribute("totalDonations", donationDAO.getTotalDonationCount());
            request.setAttribute("pendingRequests", requestDAO.getAllPendingRequests().size());
            request.setAttribute("pendingRequestsList", requestDAO.getAllPendingRequests());
            request.setAttribute("lowStockAlerts", inventoryDAO.getLowStockItems());
            request.setAttribute("recentDonations", donationDAO.getRecentDonations());
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}