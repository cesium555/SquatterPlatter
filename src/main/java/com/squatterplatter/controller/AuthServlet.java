package com.squatterplatter.controller;

import com.squatterplatter.dao.UserDAO;
import com.squatterplatter.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/auth")
public class AuthServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        System.out.println("=== AuthServlet doGet ===");
        
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("user") != null) {
            String role = (String) session.getAttribute("userRole");
            System.out.println("Already logged in, role: " + role);
            redirectByRole(response, role, request.getContextPath());
            return;
        }
        
        System.out.println("Showing login page");
        request.getRequestDispatcher("/WEB-INF/pages/login-register.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        System.out.println("=== AuthServlet doPost: action=" + action + " ===");
        
        if ("login".equals(action)) {
            handleLogin(request, response);
        } else if ("register".equals(action)) {
            handleRegistration(request, response);
        } else {
            System.out.println("Unknown action: " + action);
            request.getRequestDispatcher("/WEB-INF/pages/login-register.jsp").forward(request, response);
        }
    }
    
    private void handleLogin(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        
        System.out.println("Login attempt: " + username);
        
        if (username == null || username.trim().isEmpty() || 
            password == null || password.trim().isEmpty()) {
            request.setAttribute("error", "Please enter username and password");
            request.setAttribute("activeTab", "login");
            request.getRequestDispatcher("/WEB-INF/pages/login-register.jsp").forward(request, response);
            return;
        }
        
        try {
            UserDAO userDAO = new UserDAO();
            User user = userDAO.authenticate(username.trim(), password);
            
            if (user != null) {
                System.out.println("Login SUCCESS for: " + user.getUsername() + " Role: " + user.getRole());
                
                HttpSession session = request.getSession(true);
                session.setAttribute("user", user);
                session.setAttribute("userId", user.getUserId());
                session.setAttribute("userRole", user.getRole());
                session.setAttribute("username", user.getUsername());
                session.setMaxInactiveInterval(30 * 60);
                
                String redirectUrl = (String) session.getAttribute("redirectAfterLogin");
                if (redirectUrl != null && !redirectUrl.isEmpty()) {
                    session.removeAttribute("redirectAfterLogin");
                    response.sendRedirect(request.getContextPath() + redirectUrl);
                } else {
                    redirectByRole(response, user.getRole(), request.getContextPath());
                }
            } else {
                System.out.println("Login FAILED for: " + username);
                request.setAttribute("error", "Invalid username or password");
                request.setAttribute("activeTab", "login");
                request.getRequestDispatcher("/WEB-INF/pages/login-register.jsp").forward(request, response);
            }
        } catch (SQLException e) {
            System.err.println("Database error: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "Database error: " + e.getMessage());
            request.setAttribute("activeTab", "login");
            request.getRequestDispatcher("/WEB-INF/pages/login-register.jsp").forward(request, response);
        }
    }
    
    private void handleRegistration(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        System.out.println("=== Registration Attempt ===");
        
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String fullName = request.getParameter("fullName");
        String password = request.getParameter("password");
        String role = request.getParameter("role");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        
        System.out.println("Username: " + username);
        System.out.println("Email: " + email);
        System.out.println("Role: " + role);
        
        // Validate required fields
        if (username == null || username.trim().isEmpty() ||
            email == null || email.trim().isEmpty() ||
            fullName == null || fullName.trim().isEmpty() ||
            password == null || password.trim().isEmpty() ||
            role == null || role.trim().isEmpty()) {
            
            System.out.println("Registration failed: Missing required fields");
            request.setAttribute("error", "Please fill in all required fields");
            request.setAttribute("activeTab", "register");
            request.getRequestDispatcher("/WEB-INF/pages/login-register.jsp").forward(request, response);
            return;
        }
        
        // Validate role
        if (!"DONOR".equals(role) && !"RECIPIENT".equals(role)) {
            System.out.println("Registration failed: Invalid role - " + role);
            request.setAttribute("error", "Please select a valid role (Donor or Recipient)");
            request.setAttribute("activeTab", "register");
            request.getRequestDispatcher("/WEB-INF/pages/login-register.jsp").forward(request, response);
            return;
        }
        
        // Validate password length
        if (password.length() < 6) {
            request.setAttribute("error", "Password must be at least 6 characters");
            request.setAttribute("activeTab", "register");
            request.getRequestDispatcher("/WEB-INF/pages/login-register.jsp").forward(request, response);
            return;
        }
        
        try {
            User user = new User();
            user.setUsername(username.trim());
            user.setPasswordHash(password); // Plain text for now - will be hashed in UserDAO
            user.setEmail(email.trim());
            user.setFullName(fullName.trim());
            user.setRole(role);
            user.setPhone(phone != null ? phone.trim() : "");
            user.setAddress(address != null ? address.trim() : "");
            
            UserDAO userDAO = new UserDAO();
            boolean registered = userDAO.registerUser(user);
            
            if (registered) {
                System.out.println("✓ Registration SUCCESS for: " + username);
                request.setAttribute("success", "Registration successful! Please sign in with your credentials.");
                request.setAttribute("activeTab", "login");
            } else {
                System.out.println("✗ Registration FAILED");
                request.setAttribute("error", "Registration failed. Please try again.");
                request.setAttribute("activeTab", "register");
            }
            
        } catch (SQLException e) {
            System.err.println("✗ Database error during registration: " + e.getMessage());
            e.printStackTrace();
            
            if (e.getMessage() != null && e.getMessage().contains("Duplicate")) {
                request.setAttribute("error", "Username or email already exists. Please choose another.");
            } else {
                request.setAttribute("error", "Database error: " + e.getMessage());
            }
            request.setAttribute("activeTab", "register");
        } catch (Exception e) {
            System.err.println("✗ Unexpected error: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "An unexpected error occurred. Please try again.");
            request.setAttribute("activeTab", "register");
        }
        
        // Forward back to login page with the result
        request.getRequestDispatcher("/WEB-INF/pages/login-register.jsp").forward(request, response);
    }
    
    private void redirectByRole(HttpServletResponse response, String role, String contextPath) 
            throws IOException {
        
        String redirectUrl;
        System.out.println("=== REDIRECT BY ROLE: " + role + " ===");
        
        if ("ADMIN".equals(role) || "STAFF".equals(role)) {
            redirectUrl = contextPath + "/admin/dashboard";
        } else {
            redirectUrl = contextPath + "/dashboard";
        }
        
        System.out.println("Redirecting to: " + redirectUrl);
        response.sendRedirect(redirectUrl);
    }
}