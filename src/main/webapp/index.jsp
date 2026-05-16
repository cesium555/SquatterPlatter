<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Check if user is logged in
    if (session != null && session.getAttribute("user") != null) {
        String role = (String) session.getAttribute("userRole");
        // Redirect to appropriate dashboard based on role
        if ("ADMIN".equals(role) || "STAFF".equals(role)) {
            response.sendRedirect(request.getContextPath() + "/admin/dashboard");
        } else {
            response.sendRedirect(request.getContextPath() + "/dashboard");
        }
    } else {
        // Not logged in - go to home page
        response.sendRedirect(request.getContextPath() + "/home");
    }
%>