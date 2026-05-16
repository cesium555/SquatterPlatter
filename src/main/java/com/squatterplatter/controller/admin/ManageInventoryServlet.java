package com.squatterplatter.controller.admin;

import java.io.IOException;
import java.sql.Date;
import java.sql.SQLException;

import com.squatterplatter.dao.DonationDAO;
import com.squatterplatter.dao.InventoryDAO;
import com.squatterplatter.dao.RequestDAO;
import com.squatterplatter.model.InventoryItem;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/manage-inventory")
public class ManageInventoryServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        String role = (String) session.getAttribute("userRole");
        if (session == null || (!"ADMIN".equals(role) && !"STAFF".equals(role))) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }
        
        try {
            InventoryDAO inventoryDAO = new InventoryDAO();
            RequestDAO requestDAO = new RequestDAO();
            DonationDAO donationDAO = new DonationDAO();
            
            request.setAttribute("allInventory", inventoryDAO.getAllItems());
            request.setAttribute("pendingRequests", requestDAO.getAllPendingRequests());
            request.setAttribute("allDonations", donationDAO.getAllDonations());
            
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Error loading data: " + e.getMessage());
        }
        
        request.getRequestDispatcher("/WEB-INF/pages/admin/manage-inventory.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        HttpSession session = request.getSession();
        int userId = (int) session.getAttribute("userId");
        
        System.out.println("=== ManageInventory POST: action=" + action + " ===");
        
        try {
            InventoryDAO inventoryDAO = new InventoryDAO();
            RequestDAO requestDAO = new RequestDAO();
            
            if ("add".equals(action)) {
                InventoryItem item = new InventoryItem();
                item.setCategoryId(Integer.parseInt(request.getParameter("categoryId")));
                item.setItemName(request.getParameter("itemName"));
                item.setQuantity(Integer.parseInt(request.getParameter("quantity")));
                item.setUnit(request.getParameter("unit"));
                item.setExpirationDate(Date.valueOf(request.getParameter("expirationDate")));
                
                if (inventoryDAO.addItem(item)) {
                    request.setAttribute("success", "Item added successfully!");
                } else {
                    request.setAttribute("error", "Failed to add item");
                }
                
            } else if ("update".equals(action)) {
                InventoryItem item = new InventoryItem();
                item.setItemId(Integer.parseInt(request.getParameter("itemId")));
                item.setCategoryId(Integer.parseInt(request.getParameter("categoryId")));
                item.setItemName(request.getParameter("itemName"));
                item.setQuantity(Integer.parseInt(request.getParameter("quantity")));
                item.setUnit(request.getParameter("unit"));
                item.setExpirationDate(Date.valueOf(request.getParameter("expirationDate")));
                
                if (inventoryDAO.updateItem(item)) {
                    request.setAttribute("success", "Item updated successfully!");
                } else {
                    request.setAttribute("error", "Failed to update item");
                }
                
            } else if ("delete".equals(action)) {
                int itemId = Integer.parseInt(request.getParameter("itemId"));
                if (inventoryDAO.deleteItem(itemId)) {
                    request.setAttribute("success", "Item deleted successfully!");
                } else {
                    request.setAttribute("error", "Failed to delete item");
                }
                
            } else if ("approve".equals(action)) {
                int requestId = Integer.parseInt(request.getParameter("requestId"));
                System.out.println("Approving request #" + requestId);
                
                if (requestDAO.approveRequest(requestId, userId)) {
                    request.setAttribute("success", "Request #" + requestId + " approved! Inventory has been updated.");
                    System.out.println("✓ Request approved and inventory reduced");
                } else {
                    request.setAttribute("error", "Failed to approve request. Check if enough stock is available.");
                }
                
            } else if ("reject".equals(action)) {
                int requestId = Integer.parseInt(request.getParameter("requestId"));
                String reason = request.getParameter("reason");
                System.out.println("Rejecting request #" + requestId + ". Reason: " + reason);
                
                if (requestDAO.rejectRequest(requestId, userId, reason)) {
                    request.setAttribute("success", "Request #" + requestId + " rejected.");
                } else {
                    request.setAttribute("error", "Failed to reject request");
                }
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Database error: " + e.getMessage());
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid number format");
        }
        
        // Reload data and forward
        doGet(request, response);
    }
}