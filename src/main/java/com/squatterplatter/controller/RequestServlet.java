package com.squatterplatter.controller;

import com.squatterplatter.dao.InventoryDAO;
import com.squatterplatter.dao.RequestDAO;
import com.squatterplatter.model.InventoryItem;
import com.squatterplatter.model.FoodRequest;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/request")
public class RequestServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/auth");
            return;
        }
        
        // Only RECIPIENT can access this page
        String userRole = (String) session.getAttribute("userRole");
        if (!"RECIPIENT".equals(userRole)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Only recipients can request food");
            return;
        }
        
        try {
            String itemId = request.getParameter("itemId");
            int userId = (int) session.getAttribute("userId");
            
            // If itemId is provided, load that specific item
            if (itemId != null && !itemId.trim().isEmpty()) {
                InventoryDAO inventoryDAO = new InventoryDAO();
                InventoryItem item = inventoryDAO.getItemById(Integer.parseInt(itemId));
                
                if (item != null) {
                    request.setAttribute("selectedItem", item);
                    System.out.println("Selected item: " + item.getItemName());
                }
            }
            
            // Load user's request history
            RequestDAO requestDAO = new RequestDAO();
            List<FoodRequest> recentRequests = requestDAO.getRequestsByUser(userId);
            request.setAttribute("recentRequests", recentRequests);
            
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Error loading data: " + e.getMessage());
        }
        
        request.getRequestDispatcher("/WEB-INF/pages/request.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/auth");
            return;
        }
        
        int userId = (int) session.getAttribute("userId");
        
        try {
            int itemId = Integer.parseInt(request.getParameter("itemId"));
            int quantity = Integer.parseInt(request.getParameter("quantityRequested"));
            String reason = request.getParameter("reason");
            String urgency = request.getParameter("urgency");
            String neededBy = request.getParameter("neededBy");
            
            System.out.println("=== FOOD REQUEST SUBMISSION ===");
            System.out.println("User ID: " + userId);
            System.out.println("Item ID: " + itemId);
            System.out.println("Quantity: " + quantity);
            System.out.println("Reason: " + reason);
            System.out.println("Urgency: " + urgency);
            
            // Validate
            if (reason == null || reason.trim().isEmpty()) {
                request.setAttribute("error", "Please provide a reason for your request");
                doGet(request, response);
                return;
            }
            
            // Check if item exists and has enough stock
            InventoryDAO inventoryDAO = new InventoryDAO();
            InventoryItem item = inventoryDAO.getItemById(itemId);
            
            if (item == null) {
                request.setAttribute("error", "Selected item not found");
                doGet(request, response);
                return;
            }
            
            if (item.getQuantity() < quantity) {
                request.setAttribute("error", "Requested quantity exceeds available stock (" + item.getQuantity() + " " + item.getUnit() + " available)");
                doGet(request, response);
                return;
            }
            
            // Create the request
            FoodRequest foodRequest = new FoodRequest();
            foodRequest.setRecipientId(userId);
            foodRequest.setItemId(itemId);
            foodRequest.setQuantityRequested(quantity);
            foodRequest.setStatus("PENDING");
            
            // Store additional info in admin notes
            String notes = "Urgency: " + (urgency != null ? urgency : "Low") + 
                          (neededBy != null && !neededBy.isEmpty() ? " | Needed by: " + neededBy : "") +
                          " | Reason: " + reason;
            foodRequest.setAdminNotes(notes);
            
            RequestDAO requestDAO = new RequestDAO();
            boolean created = requestDAO.createRequest(foodRequest);
            
            if (created) {
                System.out.println("✓ Request created successfully!");
                request.setAttribute("success", "Your food request has been submitted successfully! It will be reviewed by our team within 24-48 hours.");
                // Clear selected item after successful request
                request.removeAttribute("selectedItem");
            } else {
                request.setAttribute("error", "Failed to submit request. Please try again.");
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Database error: " + e.getMessage());
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid quantity format");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error: " + e.getMessage());
        }
        
        // Reload the page
        doGet(request, response);
    }
}