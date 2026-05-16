<%-- 
  File: admin-sidebar.jsp
  Purpose: Admin navigation sidebar component
  Location: /WEB-INF/pages/components/
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<%
    String currentPath = request.getRequestURI().substring(request.getContextPath().length());
%>

<nav class="sidebar">
    <div class="sidebar-header">
        <h4>
            <i class="fas fa-utensils me-2"></i>
            Squatter Platter
        </h4>
        <small class="text-light opacity-75">Admin Panel</small>
    </div>
    
    <ul class="nav flex-column">
        <!-- Dashboard -->
        <li class="nav-item">
            <a class="nav-link <%= currentPath.contains("/admin/dashboard") ? "active" : "" %>" 
               href="${pageContext.request.contextPath}/admin/dashboard">
                <i class="fas fa-tachometer-alt"></i>
                Dashboard
            </a>
        </li>
        
        <!-- Manage Users -->
        <li class="nav-item">
            <a class="nav-link <%= currentPath.contains("/admin/manage-users") ? "active" : "" %>" 
               href="${pageContext.request.contextPath}/admin/manage-users">
                <i class="fas fa-users-cog"></i>
                Manage Users
            </a>
        </li>
        
        <!-- Inventory and Requests -->
        <li class="nav-item">
            <a class="nav-link <%= currentPath.contains("/admin/manage-inventory") ? "active" : "" %>" 
               href="${pageContext.request.contextPath}/admin/manage-inventory">
                <i class="fas fa-warehouse"></i>
                Inventory and Requests
            </a>
        </li>
        
        <!-- Branch Committees -->
        <li class="nav-item">
            <a class="nav-link <%= currentPath.contains("/admin/branch-committee") ? "active" : "" %>" 
               href="${pageContext.request.contextPath}/admin/branch-committee">
                <i class="fas fa-sitemap"></i>
                Branch Committees
            </a>
        </li>
        
        <!-- Reports -->
        <li class="nav-item">
            <a class="nav-link <%= currentPath.contains("/admin/reports") ? "active" : "" %>" 
               href="${pageContext.request.contextPath}/admin/reports">
                <i class="fas fa-chart-bar"></i>
                Reports
            </a>
        </li>
    </ul>
    
    <div class="sidebar-footer">
        <div style="display:flex;align-items:center;gap:10px;margin-bottom:12px;">
            <div style="width:32px;height:32px;border-radius:50%;background:#2d6a4f;display:flex;align-items:center;justify-content:center;color:white;font-weight:700;font-size:0.8rem;">
                ${fn:substring(sessionScope.user.fullName, 0, 1)}
            </div>
            <div style="color:white;font-size:0.85rem;font-weight:500;">
                ${sessionScope.user.fullName}
            </div>
        </div>
        <a href="${pageContext.request.contextPath}/logout" 
           class="btn btn-outline-light btn-sm w-100">
            <i class="fas fa-sign-out-alt me-2"></i>
            Logout
        </a>
    </div>
</nav>

<style>
.sidebar {
    background: #0f1a14;
    width: 260px;
    height: 100vh;
    position: fixed;
    top: 0;
    left: 0;
    padding: 20px 0;
    z-index: 100;
    display: flex;
    flex-direction: column;
}
.sidebar-header {
    padding: 0 20px 20px;
    border-bottom: 1px solid rgba(255,255,255,0.08);
    margin-bottom: 10px;
}
.sidebar-header h4 {
    color: white;
    font-size: 1.3rem;
    margin: 0;
}
.sidebar-header small {
    color: rgba(255,255,255,0.4);
    font-size: 0.7rem;
    text-transform: uppercase;
    letter-spacing: 2px;
}
.sidebar .nav {
    flex: 1;
    padding: 10px 12px;
}
.sidebar .nav-item {
    margin-bottom: 2px;
}
.sidebar .nav-link {
    color: rgba(255,255,255,0.55) !important;
    padding: 11px 16px !important;
    border-radius: 10px;
    font-size: 0.9rem;
    font-weight: 500;
    transition: all 0.25s;
    display: flex;
    align-items: center;
    gap: 12px;
}
.sidebar .nav-link:hover {
    background: rgba(255,255,255,0.06);
    color: rgba(255,255,255,0.85) !important;
}
.sidebar .nav-link.active {
    background: rgba(82,183,136,0.12);
    color: #52b788 !important;
    font-weight: 600;
}
.sidebar .nav-link i {
    width: 20px;
    text-align: center;
    font-size: 0.9rem;
}
.sidebar-footer {
    padding: 16px 20px;
    border-top: 1px solid rgba(255,255,255,0.08);
    margin-top: auto;
}
.sidebar-footer .btn-outline-light {
    border-color: rgba(255,255,255,0.2);
    color: rgba(255,255,255,0.6);
    font-size: 0.85rem;
    padding: 8px;
    border-radius: 8px;
}
.sidebar-footer .btn-outline-light:hover {
    background: rgba(255,255,255,0.1);
    color: white;
}
</style>