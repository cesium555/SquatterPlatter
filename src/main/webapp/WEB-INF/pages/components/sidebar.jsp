<%-- 
  File: sidebar.jsp
  Purpose: Member navigation sidebar component
  Location: /WEB-INF/pages/components/
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<%
    String currentPath = request.getRequestURI().substring(request.getContextPath().length());
    String userRole = (String) session.getAttribute("userRole");
%>

<nav class="sidebar">
    <div class="sidebar-header">
        <h4>
            <i class="fas fa-utensils me-2"></i>
            Squatter Platter
        </h4>
    </div>
    
    <ul class="nav flex-column">
        <!-- Dashboard -->
        <li class="nav-item">
            <a class="nav-link <%= currentPath.contains("/dashboard") && !currentPath.contains("/admin") ? "active" : "" %>" 
               href="${pageContext.request.contextPath}/dashboard">
                <i class="fas fa-tachometer-alt"></i>
                Dashboard
            </a>
        </li>
        
        <!-- Inventory -->
        <li class="nav-item">
            <a class="nav-link <%= currentPath.contains("/inventory") ? "active" : "" %>" 
               href="${pageContext.request.contextPath}/inventory">
                <i class="fas fa-box"></i>
                Inventory Search
            </a>
        </li>
        
        <!-- Donor Only -->
        <c:if test="${sessionScope.userRole == 'DONOR'}">
            <li class="nav-item">
                <a class="nav-link <%= currentPath.contains("/donate") ? "active" : "" %>" 
                   href="${pageContext.request.contextPath}/donate">
                    <i class="fas fa-hand-holding-heart"></i>
                    Donate Food
                </a>
            </li>
        </c:if>
        
        <!-- Recipient Only -->
        <c:if test="${sessionScope.userRole == 'RECIPIENT'}">
            <li class="nav-item">
                <a class="nav-link <%= currentPath.contains("/request") ? "active" : "" %>" 
                   href="${pageContext.request.contextPath}/request">
                    <i class="fas fa-clipboard-list"></i>
                    Request Food
                </a>
            </li>
        </c:if>
        
        <!-- Admin/Staff Quick Link -->
        <c:if test="${sessionScope.userRole == 'ADMIN' || sessionScope.userRole == 'STAFF'}">
            <li style="border-top:1px solid rgba(255,255,255,0.08);margin:8px 0;padding-top:8px;">
                <small style="color:rgba(255,255,255,0.3);padding:0 16px;font-size:0.65rem;text-transform:uppercase;letter-spacing:2px;">Admin</small>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="${pageContext.request.contextPath}/admin/dashboard">
                    <i class="fas fa-shield-alt"></i>
                    Admin Panel
                </a>
            </li>
        </c:if>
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