package com.squatterplatter.controller.admin;

import com.squatterplatter.dao.UserDAO;
import com.squatterplatter.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/admin/manage-users")
public class ManageUsersServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        System.out.println("=== ManageUsersServlet: doGet ===");
        
        HttpSession session = request.getSession(false);
        if (session == null || !"ADMIN".equals(session.getAttribute("userRole"))) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }
        
        loadUserData(request);
        request.getRequestDispatcher("/WEB-INF/pages/admin/manage-users.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        System.out.println("=== ManageUsersServlet: doPost ===");
        
        HttpSession session = request.getSession(false);
        if (session == null || !"ADMIN".equals(session.getAttribute("userRole"))) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }
        
        String action = request.getParameter("action");
        System.out.println("Action: " + action);
        
        try {
            UserDAO userDAO = new UserDAO();
            
            if ("add".equals(action)) {
                // Add new user
                User user = new User();
                user.setUsername(request.getParameter("username"));
                user.setPasswordHash(request.getParameter("password"));
                user.setEmail(request.getParameter("email"));
                user.setFullName(request.getParameter("fullName"));
                user.setRole(request.getParameter("role"));
                user.setPhone(request.getParameter("phone"));
                user.setAddress(request.getParameter("address"));
                
                System.out.println("Adding user: " + user.getUsername() + " Role: " + user.getRole());
                
                if (userDAO.registerUser(user)) {
                    request.setAttribute("success", "User '" + user.getUsername() + "' added successfully!");
                } else {
                    request.setAttribute("error", "Failed to add user. Username or email may already exist.");
                }
                
            } else if ("update".equals(action)) {
                // Update existing user
                int userId = Integer.parseInt(request.getParameter("userId"));
                String email = request.getParameter("email");
                String fullName = request.getParameter("fullName");
                String role = request.getParameter("role");
                String phone = request.getParameter("phone");
                String address = request.getParameter("address");
                
                System.out.println("Updating user ID: " + userId);
                System.out.println("New values - Email: " + email + ", Name: " + fullName + ", Role: " + role);
                
                User user = new User();
                user.setUserId(userId);
                user.setEmail(email);
                user.setFullName(fullName);
                user.setRole(role);
                user.setPhone(phone != null ? phone : "");
                user.setAddress(address != null ? address : "");
                
                if (userDAO.updateUser(user)) {
                    request.setAttribute("success", "User updated successfully!");
                    System.out.println("User updated: " + userId);
                } else {
                    request.setAttribute("error", "Failed to update user.");
                }
                
            } else if ("delete".equals(action)) {
                // Delete user
                int userId = Integer.parseInt(request.getParameter("userId"));
                System.out.println("Deleting user ID: " + userId);
                
                if (userDAO.deleteUser(userId)) {
                    request.setAttribute("success", "User deleted successfully!");
                } else {
                    request.setAttribute("error", "Failed to delete user.");
                }
                
            } else if ("unlock".equals(action)) {
                // Unlock account
                int userId = Integer.parseInt(request.getParameter("userId"));
                System.out.println("Unlocking user ID: " + userId);
                
                if (userDAO.unlockAccount(userId)) {
                    request.setAttribute("success", "Account unlocked successfully!");
                } else {
                    request.setAttribute("error", "Failed to unlock account.");
                }
            } else {
                System.out.println("Unknown action: " + action);
            }
            
        } catch (SQLException e) {
            System.err.println("Database error: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "Database error: " + e.getMessage());
        } catch (NumberFormatException e) {
            System.err.println("Invalid number: " + e.getMessage());
            request.setAttribute("error", "Invalid input format.");
        } catch (Exception e) {
            System.err.println("Unexpected error: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "Error: " + e.getMessage());
        }
        
        // Reload user data and forward
        loadUserData(request);
        request.getRequestDispatcher("/WEB-INF/pages/admin/manage-users.jsp").forward(request, response);
    }
    
    private void loadUserData(HttpServletRequest request) {
        try {
            UserDAO userDAO = new UserDAO();
            List<User> allUsers = userDAO.getAllUsers();
            request.setAttribute("allUsers", allUsers);
            System.out.println("Loaded " + allUsers.size() + " users");
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Error loading users: " + e.getMessage());
        }
    }
}