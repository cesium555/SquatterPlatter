package com.squatterplatter.controller;

import com.squatterplatter.dao.UserDAO;
import com.squatterplatter.model.User;
import com.squatterplatter.util.PasswordUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/password-reset")
public class PasswordResetServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        String token = request.getParameter("token");
        
        System.out.println("=== PasswordReset GET | action=" + action + " | token=" + (token != null ? "present" : "null") + " ===");
        
        if ("reset".equals(action) && token != null && !token.trim().isEmpty()) {
            try {
                UserDAO userDAO = new UserDAO();
                User user = userDAO.getUserByResetToken(token);
                
                if (user != null) {
                    request.setAttribute("token", token);
                    request.setAttribute("username", user.getUsername());
                    request.getRequestDispatcher("/WEB-INF/pages/reset-password.jsp").forward(request, response);
                } else {
                    request.setAttribute("error", "Invalid or expired reset link. Please request a new one.");
                    request.getRequestDispatcher("/WEB-INF/pages/forgot-password.jsp").forward(request, response);
                }
            } catch (SQLException e) {
                e.printStackTrace();
                request.setAttribute("error", "Database error: " + e.getMessage());
                request.getRequestDispatcher("/WEB-INF/pages/forgot-password.jsp").forward(request, response);
            }
        } else {
            request.getRequestDispatcher("/WEB-INF/pages/forgot-password.jsp").forward(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        System.out.println("=== PasswordReset POST | action=" + action + " ===");
        
        if ("forgot".equals(action)) {
            handleForgotPassword(request, response);
        } else if ("reset".equals(action)) {
            handleResetPassword(request, response);
        }
    }
    
    private void handleForgotPassword(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String email = request.getParameter("email");
        System.out.println("Forgot password for email: " + email);
        
        if (email == null || email.trim().isEmpty()) {
            request.setAttribute("error", "Please enter your email address");
            request.getRequestDispatcher("/WEB-INF/pages/forgot-password.jsp").forward(request, response);
            return;
        }
        
        try {
            UserDAO userDAO = new UserDAO();
            User user = userDAO.getUserByEmail(email.trim());
            
            if (user != null) {
                String resetToken = PasswordUtil.generateResetToken();
                userDAO.storeResetToken(user.getUserId(), resetToken);
                
                String resetLink = request.getRequestURL().toString() + "?action=reset&token=" + resetToken;
                
                System.out.println("=== RESET LINK ===");
                System.out.println(resetLink);
                
                request.setAttribute("resetLink", resetLink);
                request.setAttribute("success", 
                    "Password reset link generated! Click the link below to reset your password. " +
                    "(In production, this would be emailed to " + email + ")");
            } else {
                request.setAttribute("success", 
                    "If an account with that email exists, a password reset link has been sent.");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Database error: " + e.getMessage());
        }
        
        request.getRequestDispatcher("/WEB-INF/pages/forgot-password.jsp").forward(request, response);
    }
    
    private void handleResetPassword(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String token = request.getParameter("token");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");
        
        if (newPassword == null || !newPassword.equals(confirmPassword)) {
            request.setAttribute("error", "Passwords do not match");
            request.setAttribute("token", token);
            request.getRequestDispatcher("/WEB-INF/pages/reset-password.jsp").forward(request, response);
            return;
        }
        
        try {
            UserDAO userDAO = new UserDAO();
            User user = userDAO.getUserByResetToken(token);
            
            if (user != null) {
                boolean reset = userDAO.resetPassword(user.getUserId(), newPassword, token);
                
                if (reset) {
                    System.out.println("Password reset successful for: " + user.getUsername());
                    request.setAttribute("success", "Password reset successfully! You can now login.");
                    request.setAttribute("activeTab", "login");
                    request.getRequestDispatcher("/WEB-INF/pages/login-register.jsp").forward(request, response);
                } else {
                    request.setAttribute("error", "Failed to reset password. The link may have expired.");
                    request.getRequestDispatcher("/WEB-INF/pages/forgot-password.jsp").forward(request, response);
                }
            } else {
                request.setAttribute("error", "Invalid or expired reset token");
                request.getRequestDispatcher("/WEB-INF/pages/forgot-password.jsp").forward(request, response);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Error: " + e.getMessage());
            request.setAttribute("token", token);
            request.getRequestDispatcher("/WEB-INF/pages/reset-password.jsp").forward(request, response);
        }
    }
}