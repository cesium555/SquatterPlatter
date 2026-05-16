package com.squatterplatter.filter;

import com.squatterplatter.model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.*;

@WebFilter("/*")
public class SecurityFilter implements Filter {
    
    // Pages accessible without login
    private static final Set<String> PUBLIC_PATHS = new HashSet<>(Arrays.asList(
        "/home", "/auth", "/forgot-password", "/password-reset",
        "/css/", "/js/", "/images/", "/WEB-INF/", "/favicon.ico", "/test.jsp"
    ));
    
    // Role-based path mappings
    private static final Map<String, List<String>> ROLE_PATHS = new HashMap<>();
    
    static {
        // ADMIN can access everything
        ROLE_PATHS.put("ADMIN", Arrays.asList(
            "/admin/", "/admin/dashboard", "/admin/manage-users",
            "/admin/manage-inventory", "/admin/branch-committee",
            "/dashboard", "/inventory", "/donate", "/request", "/logout", "/profile"
        ));
        
        // STAFF can access admin dashboard and inventory management
        ROLE_PATHS.put("STAFF", Arrays.asList(
            "/admin/dashboard", "/admin/manage-inventory",
            "/dashboard", "/inventory", "/logout", "/profile"
        ));
        
        // DONOR can donate and browse inventory
        ROLE_PATHS.put("DONOR", Arrays.asList(
            "/dashboard", "/inventory", "/donate", "/logout", "/profile"
        ));
        
        // RECIPIENT can request food and browse inventory
        ROLE_PATHS.put("RECIPIENT", Arrays.asList(
            "/dashboard", "/inventory", "/request", "/logout", "/profile"
        ));
    }
    
    // Redirect/page mappings
    private static final String LOGIN_PAGE = "/auth";
    private static final String HOME_PAGE = "/home";
    private static final String ADMIN_DASHBOARD = "/admin/dashboard";
    private static final String USER_DASHBOARD = "/dashboard";
    private static final String ERROR_PAGE = "/WEB-INF/pages/error.jsp";
    
    // Session attributes
    private static final String SESSION_USER = "user";
    private static final String SESSION_USER_ROLE = "userRole";
    private static final String SESSION_REDIRECT_URL = "redirectAfterLogin";
    
    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;
        String path = request.getRequestURI().substring(request.getContextPath().length());
        String method = request.getMethod();
        
        // Handle empty path
        if (path == null || path.isEmpty()) {
            path = "/";
        }
        
        System.out.println("=== SecurityFilter: " + method + " " + path + " ===");
        
        // ========== HANDLE ROOT URL ==========
        if ("/".equals(path)) {
            handleRootUrl(request, response);
            return;
        }
        
        // ========== ALLOW PUBLIC PATHS ==========
        if (isPublicPath(path)) {
            System.out.println("Public path - access granted");
            chain.doFilter(req, res);
            return;
        }
        
        // ========== CHECK AUTHENTICATION ==========
        HttpSession session = request.getSession(false);
        User user = null;
        String userRole = null;
        
        if (session != null && session.getAttribute(SESSION_USER) != null) {
            user = (User) session.getAttribute(SESSION_USER);
            userRole = (String) session.getAttribute(SESSION_USER_ROLE);
            
            // Check if account is locked
            if (user.isAccountLocked()) {
                System.out.println("Account locked - invalidating session");
                session.invalidate();
                response.sendRedirect(request.getContextPath() + LOGIN_PAGE + "?error=locked");
                return;
            }
        }
        
        // ========== NOT AUTHENTICATED ==========
        if (user == null || userRole == null) {
            System.out.println("Not authenticated - redirecting to login");
            
            // Save the requested URL for post-login redirect
            if (session == null) {
                session = request.getSession(true);
            }
            session.setAttribute(SESSION_REDIRECT_URL, path);
            
            response.sendRedirect(request.getContextPath() + LOGIN_PAGE);
            return;
        }
        
        // ========== CHECK AUTHORIZATION ==========
        if (!isAuthorized(path, userRole)) {
            System.out.println("Access DENIED for " + userRole + " to " + path);
            handleAccessDenied(request, response, userRole);
            return;
        }
        
        // ========== CHECK SESSION TIMEOUT ==========
        if (session != null) {
            long lastAccess = session.getLastAccessedTime();
            long now = System.currentTimeMillis();
            long timeout = session.getMaxInactiveInterval() * 1000L;
            
            if (now - lastAccess > timeout) {
                System.out.println("Session expired - redirecting to login");
                session.invalidate();
                response.sendRedirect(request.getContextPath() + LOGIN_PAGE + "?error=expired");
                return;
            }
        }
        
        // ========== ACCESS GRANTED ==========
        System.out.println("✓ Access granted: " + user.getUsername() + " (" + userRole + ")");
        chain.doFilter(req, res);
    }
    
    /**
     * Handle the root URL "/" - redirect based on login status
     */
    private void handleRootUrl(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        
        System.out.println("=== Handling Root URL ===");
        
        HttpSession session = request.getSession(false);
        
        if (session != null && session.getAttribute(SESSION_USER) != null) {
            String role = (String) session.getAttribute(SESSION_USER_ROLE);
            System.out.println("User logged in as: " + role + " - redirecting to dashboard");
            
            if ("ADMIN".equals(role) || "STAFF".equals(role)) {
                response.sendRedirect(request.getContextPath() + ADMIN_DASHBOARD);
            } else {
                response.sendRedirect(request.getContextPath() + USER_DASHBOARD);
            }
        } else {
            System.out.println("User not logged in - redirecting to home");
            response.sendRedirect(request.getContextPath() + HOME_PAGE);
        }
    }
    
    /**
     * Check if path is publicly accessible without login
     */
    private boolean isPublicPath(String path) {
        for (String publicPath : PUBLIC_PATHS) {
            if (path.startsWith(publicPath)) {
                return true;
            }
        }
        return false;
    }
    
    /**
     * Check if user's role is authorized for the requested path
     */
    private boolean isAuthorized(String path, String role) {
        // Admin has access to everything
        if ("ADMIN".equals(role)) {
            return true;
        }
        
        List<String> allowedPaths = ROLE_PATHS.get(role);
        if (allowedPaths == null) {
            return false;
        }
        
        for (String allowedPath : allowedPaths) {
            if (path.startsWith(allowedPath)) {
                return true;
            }
        }
        
        return false;
    }
    
    /**
     * Handle access denied - show error page
     */
    private void handleAccessDenied(HttpServletRequest request, HttpServletResponse response, String userRole) 
            throws IOException, ServletException {
        
        request.setAttribute("errorCode", "403");
        request.setAttribute("errorTitle", "Access Denied");
        request.setAttribute("errorMessage", 
            "Your role (" + userRole + ") does not have permission to access this page.");
        request.setAttribute("errorSuggestion", 
            "Please contact an administrator if you believe this is an error.");
        request.setAttribute("returnUrl", getDashboardUrl(userRole, request.getContextPath()));
        
        request.getRequestDispatcher(ERROR_PAGE).forward(request, response);
    }
    
    /**
     * Get the appropriate dashboard URL based on user role
     */
    private String getDashboardUrl(String role, String contextPath) {
        if ("ADMIN".equals(role) || "STAFF".equals(role)) {
            return contextPath + ADMIN_DASHBOARD;
        } else {
            return contextPath + USER_DASHBOARD;
        }
    }
    
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        System.out.println("    SecurityFilter Initialized           ");
        System.out.println(" Public paths: " + PUBLIC_PATHS);
        System.out.println(" Protected roles: " + ROLE_PATHS.keySet());
        System.out.println(" Login page: " + LOGIN_PAGE);
        System.out.println(" Home page: " + HOME_PAGE);
    }
    
    @Override
    public void destroy() {
        System.out.println("SecurityFilter destroyed");
    }
}