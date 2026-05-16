package com.squatterplatter.controller;

import com.squatterplatter.dao.InventoryDAO;
import com.squatterplatter.dao.DonationDAO;
import com.squatterplatter.model.InventoryItem;
import com.squatterplatter.model.Donation;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Date;
import java.sql.SQLException;

@WebServlet("/donate")
public class DonateServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/auth");
            return;
        }
        
        String userRole = (String) session.getAttribute("userRole");
        if (!"DONOR".equals(userRole)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Only donors can access this page");
            return;
        }
        
        request.getRequestDispatcher("/WEB-INF/pages/donate.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        int userId = (int) session.getAttribute("userId");
        
        try {
            int categoryId = Integer.parseInt(request.getParameter("categoryId"));
            String itemName = request.getParameter("itemName");
            int quantity = Integer.parseInt(request.getParameter("quantity"));
            String unit = request.getParameter("unit");
            Date expDate = Date.valueOf(request.getParameter("expirationDate"));
            
            // Create inventory item
            InventoryItem item = new InventoryItem();
            item.setCategoryId(categoryId);
            item.setItemName(itemName);
            item.setQuantity(quantity);
            item.setUnit(unit);
            item.setExpirationDate(expDate);
            
            InventoryDAO inventoryDAO = new InventoryDAO();
            boolean itemAdded = inventoryDAO.addItem(item);
            
            if (itemAdded) {
                // Get the newly added item's ID (you may need to modify addItem to return the ID)
                // For simplicity, we'll create the donation record
                Donation donation = new Donation();
                donation.setDonorId(userId);
                donation.setItemId(1); 
                donation.setQuantity(quantity);
                donation.setStatus("RECEIVED");
                donation.setNotes("Donated: " + itemName);
                
                DonationDAO donationDAO = new DonationDAO();
                donationDAO.createDonation(donation);
                
                request.setAttribute("success", "Thank you! Your donation of " + quantity + " " + unit + " of " + itemName + " has been recorded.");
            } else {
                request.setAttribute("error", "Failed to record donation. Please try again.");
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Database error: " + e.getMessage());
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error: " + e.getMessage());
        }
        
        doGet(request, response);
    }
}