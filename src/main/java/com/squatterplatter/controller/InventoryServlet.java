package com.squatterplatter.controller;

import com.squatterplatter.dao.InventoryDAO;
import com.squatterplatter.model.InventoryItem;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/inventory")
public class InventoryServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/auth");
            return;
        }
        
        try {
            InventoryDAO dao = new InventoryDAO();
            List<InventoryItem> items = dao.getAllItems();
            
            request.setAttribute("inventoryItems", items);
            System.out.println("Loaded " + items.size() + " inventory items");
            
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Error loading inventory: " + e.getMessage());
        }
        
        request.getRequestDispatcher("/WEB-INF/pages/inventory.jsp").forward(request, response);
    }
}