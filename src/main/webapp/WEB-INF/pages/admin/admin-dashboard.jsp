<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Squatter Platter</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&family=DM+Serif+Display&display=swap" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>
    <style>
        :root {
            --primary: #2d6a4f; --primary-dark: #1b4332; --accent: #52b788;
            --surface: #ffffff; --surface-alt: #f8faf9; --surface-dark: #0f1a14;
            --text-primary: #1a1a1a; --text-secondary: #5c6b63; --text-tertiary: #8a9a91;
            --text-inverse: #ffffff; --border: #e8edeb; --warning: #d97706; --danger: #dc2626;
            --shadow-sm: 0 1px 3px rgba(0,0,0,0.06); --shadow-md: 0 4px 16px rgba(0,0,0,0.08);
            --radius-md: 12px; --radius-lg: 20px; --sidebar-width: 260px;
            --transition: 0.25s cubic-bezier(0.4, 0, 0.2, 1);
        }
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Plus Jakarta Sans', sans-serif; background: #f5f7f5; color: var(--text-primary); display: flex; min-height: 100vh; }

        .sidebar {
            width: var(--sidebar-width); background: var(--surface-dark); color: white;
            padding: 24px 0; display: flex; flex-direction: column; position: fixed;
            top: 0; left: 0; height: 100vh; z-index: 100;
        }
        .sidebar-brand { font-family: 'DM Serif Display', serif; font-size: 1.5rem; padding: 0 24px 24px; border-bottom: 1px solid rgba(255,255,255,0.08); margin-bottom: 8px; }
        .sidebar-brand span { color: var(--accent); }
        .sidebar-nav { list-style: none; padding: 12px; flex: 1; }
        .sidebar-nav li { margin-bottom: 2px; }
        .sidebar-nav a { display: flex; align-items: center; gap: 12px; padding: 11px 16px; color: rgba(255,255,255,0.55); text-decoration: none; border-radius: var(--radius-md); font-size: 0.9rem; font-weight: 500; transition: all var(--transition); }
        .sidebar-nav a:hover { background: rgba(255,255,255,0.06); color: rgba(255,255,255,0.85); }
        .sidebar-nav a.active { background: rgba(82,183,136,0.12); color: var(--accent); font-weight: 600; }
        .sidebar-nav a i { width: 20px; text-align: center; }
        .sidebar-footer { padding: 16px 24px; border-top: 1px solid rgba(255,255,255,0.08); display: flex; align-items: center; gap: 12px; }
        .sidebar-footer .user-avatar { width: 36px; height: 36px; border-radius: 50%; background: var(--primary); display: flex; align-items: center; justify-content: center; font-weight: 700; font-size: 0.8rem; color: white; }
        .sidebar-footer .user-name { color: white; font-size: 0.85rem; font-weight: 500; }
        .sidebar-footer .user-role { color: rgba(255,255,255,0.4); font-size: 0.7rem; }
        .sidebar-footer .btn-logout { color: rgba(255,255,255,0.4); margin-left: auto; text-decoration: none; font-size: 1rem; }
        .sidebar-footer .btn-logout:hover { color: var(--danger); }

        .main-content { margin-left: var(--sidebar-width); padding: 32px 36px; flex: 1; }
        .page-header { margin-bottom: 28px; }
        .page-header h1 { font-family: 'DM Serif Display', serif; font-size: 2rem; margin: 0 0 4px; }
        .page-header p { color: var(--text-secondary); font-size: 0.9rem; margin: 0; }

        .stats-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 20px; margin-bottom: 28px; }
        .stat-card { background: var(--surface); border: 1px solid var(--border); border-radius: var(--radius-lg); padding: 24px; cursor: pointer; transition: all var(--transition); }
        .stat-card:hover { box-shadow: var(--shadow-md); transform: translateY(-2px); }
        .stat-icon { width: 44px; height: 44px; border-radius: var(--radius-md); display: flex; align-items: center; justify-content: center; font-size: 1.1rem; margin-bottom: 14px; }
        .stat-icon.green { background: #dcfce7; color: #166534; }
        .stat-icon.amber { background: #fef3c7; color: #92400e; }
        .stat-icon.blue { background: #dbeafe; color: #1e40af; }
        .stat-icon.red { background: #fee2e2; color: #991b1b; }
        .stat-value { font-family: 'DM Serif Display', serif; font-size: 2rem; color: var(--text-primary); line-height: 1; margin-bottom: 4px; }
        .stat-label { color: var(--text-tertiary); font-size: 0.85rem; }

        .content-row { display: grid; grid-template-columns: 1.5fr 1fr; gap: 20px; margin-bottom: 28px; }
        .card { background: var(--surface); border: 1px solid var(--border); border-radius: var(--radius-lg); overflow: hidden; }
        .card-header { padding: 18px 24px; border-bottom: 1px solid var(--border); display: flex; justify-content: space-between; align-items: center; }
        .card-header h3 { font-weight: 700; font-size: 0.95rem; margin: 0; }
        .card-body { padding: 20px 24px; }
        .card-body.no-pad { padding: 0; }

        .alert-item { display: flex; align-items: center; gap: 12px; padding: 14px 0; border-bottom: 1px solid var(--border); }
        .alert-item:last-child { border-bottom: none; }
        .alert-dot { width: 8px; height: 8px; border-radius: 50%; flex-shrink: 0; }
        .alert-dot.warning { background: #d97706; }
        .alert-dot.danger { background: #dc2626; }
        .alert-info { flex: 1; }
        .alert-info strong { font-size: 0.9rem; }
        .alert-info small { color: var(--text-tertiary); font-size: 0.8rem; }
        .alert-badge { padding: 4px 10px; border-radius: 100px; font-size: 0.7rem; font-weight: 700; }
        .alert-badge.urgent { background: #fee2e2; color: #991b1b; }
        .alert-badge.low { background: #fef3c7; color: #92400e; }

        .table-wrap { overflow-x: auto; }
        .table { width: 100%; border-collapse: collapse; }
        .table th { text-align: left; padding: 12px 16px; font-size: 0.73rem; text-transform: uppercase; letter-spacing: 1px; color: var(--text-tertiary); border-bottom: 2px solid var(--border); background: var(--surface-alt); font-weight: 700; }
        .table td { padding: 12px 16px; border-bottom: 1px solid var(--border); font-size: 0.88rem; }
        .table tbody tr:hover { background: var(--surface-alt); }
        .badge-status { padding: 4px 12px; border-radius: 100px; font-size: 0.72rem; font-weight: 600; }
        .badge-pending { background: #fef3c7; color: #92400e; }
        .badge-received { background: #dcfce7; color: #166534; }

        .btn { padding: 8px 16px; border-radius: 100px; font-weight: 600; font-size: 0.83rem; border: none; cursor: pointer; transition: all var(--transition); text-decoration: none; display: inline-flex; align-items: center; gap: 6px; font-family: 'Plus Jakarta Sans', sans-serif; }
        .btn-primary { background: var(--primary); color: white; }
        .btn-primary:hover { background: var(--primary-dark); }
        .btn-success { background: #16a34a; color: white; }
        .btn-danger { background: var(--danger); color: white; }
        .btn-sm { padding: 6px 12px; font-size: 0.78rem; }
        .btn-xs { padding: 4px 10px; font-size: 0.72rem; }

        .modal-overlay { position: fixed; inset: 0; background: rgba(0,0,0,0.5); z-index: 200; display: none; align-items: center; justify-content: center; }
        .modal-overlay.show { display: flex; }
        .modal-box { background: white; border-radius: var(--radius-lg); padding: 32px; max-width: 450px; width: 90%; }
        .modal-box h3 { font-family: 'DM Serif Display', serif; font-size: 1.5rem; margin: 0 0 20px; }
        .form-group { margin-bottom: 16px; }
        .form-label { display: block; font-weight: 600; font-size: 0.85rem; margin-bottom: 6px; }
        .form-input, .form-textarea { width: 100%; padding: 10px 14px; border: 1.5px solid var(--border); border-radius: 8px; font-size: 0.9rem; font-family: 'Plus Jakarta Sans', sans-serif; }
        .form-textarea { resize: vertical; min-height: 80px; }
        .form-input:focus, .form-textarea:focus { outline: none; border-color: var(--primary); }

        @media (max-width: 1200px) { .stats-grid { grid-template-columns: repeat(2, 1fr); } .content-row { grid-template-columns: 1fr; } }
        @media (max-width: 768px) { .sidebar { width: 100%; height: auto; position: relative; } .main-content { margin-left: 0; padding: 20px; } .stats-grid { grid-template-columns: 1fr; } }
    </style>
</head>
<body>

<!-- ========== SIDEBAR ========== -->
<nav class="sidebar">
    <div class="sidebar-brand">Squatter<span>Platter</span></div>
    <ul class="sidebar-nav">
        <li><a href="${pageContext.request.contextPath}/admin/dashboard" class="active"><i class="fas fa-tachometer-alt"></i> Dashboard</a></li>
        <li><a href="${pageContext.request.contextPath}/admin/manage-users"><i class="fas fa-users-cog"></i> Manage Users</a></li>
        <li><a href="${pageContext.request.contextPath}/admin/manage-inventory"><i class="fas fa-warehouse"></i> Inventory & Requests</a></li>
        <li><a href="${pageContext.request.contextPath}/admin/branch-committee"><i class="fas fa-sitemap"></i> Branch Committees</a></li>
    </ul>
    <div class="sidebar-footer">
        <div class="user-avatar"><%= session.getAttribute("user") != null ? ((com.squatterplatter.model.User)session.getAttribute("user")).getFullName().substring(0,1).toUpperCase() : "U" %></div>
        <div>
            <div class="user-name">${sessionScope.user.fullName}</div>
            <div class="user-role">${sessionScope.userRole}</div>
        </div>
        <a href="${pageContext.request.contextPath}/logout" class="btn-logout"><i class="fas fa-sign-out-alt"></i></a>
    </div>
</nav>

<!-- ========== MAIN CONTENT ========== -->
<main class="main-content">
    <div class="page-header">
        <h1>Admin Dashboard</h1>
        <p>Welcome back, <strong>${sessionScope.user.fullName}</strong>. Here's your system overview.</p>
    </div>

    <!-- Messages -->
    <c:if test="${not empty success}">
        <div style="background:#f0fdf4;color:#166534;padding:14px 18px;border-radius:10px;margin-bottom:20px;border:1px solid #bbf7d0;">✓ ${success}</div>
    </c:if>
    <c:if test="${not empty error}">
        <div style="background:#fef2f2;color:#991b1b;padding:14px 18px;border-radius:10px;margin-bottom:20px;border:1px solid #fecaca;">✗ ${error}</div>
    </c:if>

    <!-- Stats -->
    <div class="stats-grid">
        <div class="stat-card" onclick="location.href='${pageContext.request.contextPath}/admin/manage-users'">
            <div class="stat-icon green"><i class="fas fa-users"></i></div>
            <div class="stat-value">${not empty totalUsers ? totalUsers : 0}</div>
            <div class="stat-label">Total Users</div>
        </div>
        <div class="stat-card">
            <div class="stat-icon amber"><i class="fas fa-clock"></i></div>
            <div class="stat-value">${not empty pendingRequests ? pendingRequests : 0}</div>
            <div class="stat-label">Pending Requests</div>
        </div>
        <div class="stat-card">
            <div class="stat-icon blue"><i class="fas fa-boxes"></i></div>
            <div class="stat-value">${not empty totalItems ? totalItems : 0}</div>
            <div class="stat-label">Inventory Items</div>
        </div>
        <div class="stat-card">
            <div class="stat-icon red"><i class="fas fa-hand-holding-heart"></i></div>
            <div class="stat-value">${not empty totalDonations ? totalDonations : 0}</div>
            <div class="stat-label">Total Donations</div>
        </div>
    </div>

    <!-- Pending Requests Table -->
    <div class="card" style="margin-bottom:28px;">
        <div class="card-header">
            <h3>Pending Requests</h3>
        </div>
        <div class="card-body no-pad">
            <div class="table-wrap">
                <table class="table">
                    <thead>
                        <tr><th>ID</th><th>Recipient</th><th>Item</th><th>Qty</th><th>Date</th><th>Actions</th></tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${not empty pendingRequestsList}">
                                <c:forEach items="${pendingRequestsList}" var="req">
                                <tr>
                                    <td><strong>#${req.requestId}</strong></td>
                                    <td>${req.recipientName}</td>
                                    <td>${req.itemName}</td>
                                    <td>${req.quantityRequested}</td>
                                    <td>${req.requestDate}</td>
                                    <td>
                                        <div style="display:flex;gap:6px;">
                                            <form action="${pageContext.request.contextPath}/admin/dashboard" method="post" style="display:inline;">
                                                <input type="hidden" name="action" value="approve">
                                                <input type="hidden" name="requestId" value="${req.requestId}">
                                                <button type="submit" class="btn btn-success btn-xs"><i class="fas fa-check"></i> Approve</button>
                                            </form>
                                            <button class="btn btn-danger btn-xs" onclick="showRejectModal(${req.requestId})"><i class="fas fa-times"></i> Reject</button>
                                        </div>
                                    </td>
                                </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <tr><td colspan="6" style="text-align:center;padding:30px;color:var(--text-tertiary);">No pending requests</td></tr>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</main>

<!-- Reject Modal -->
<div id="rejectModal" class="modal-overlay">
    <div class="modal-box">
        <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:20px;">
            <h3 style="margin:0;">Reject Request</h3>
            <button onclick="closeModal('rejectModal')" style="background:none;border:none;font-size:1.5rem;cursor:pointer;">&times;</button>
        </div>
        <form action="${pageContext.request.contextPath}/admin/dashboard" method="post">
            <input type="hidden" name="action" value="reject">
            <input type="hidden" name="requestId" id="rejectRequestId">
            <div class="form-group">
                <label class="form-label">Reason for Rejection</label>
                <textarea name="reason" class="form-textarea" required placeholder="Explain why this request is being rejected..."></textarea>
            </div>
            <button type="submit" class="btn btn-danger" style="width:100%;padding:12px;">Confirm Rejection</button>
        </form>
    </div>
</div>

<script>
function showRejectModal(requestId) {
    document.getElementById('rejectRequestId').value = requestId;
    document.getElementById('rejectModal').classList.add('show');
}
function closeModal(id) {
    document.getElementById(id).classList.remove('show');
}
document.querySelectorAll('.modal-overlay').forEach(o => {
    o.addEventListener('click', function(e) { if (e.target === this) closeModal(this.id); });
});
</script>
</body>
</html>