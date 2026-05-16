<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Users - Squatter Platter</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&family=DM+Serif+Display&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #2d6a4f; --primary-dark: #1b4332; --accent: #52b788;
            --surface: #ffffff; --surface-alt: #f8faf9; --surface-dark: #0f1a14;
            --text-primary: #1a1a1a; --text-secondary: #5c6b63; --text-tertiary: #8a9a91;
            --border: #e8edeb; --warning: #d97706; --danger: #dc2626; --info: #2563eb;
            --shadow-sm: 0 1px 3px rgba(0,0,0,0.06); --shadow-md: 0 4px 16px rgba(0,0,0,0.08);
            --radius-md: 12px; --radius-lg: 20px; --sidebar-width: 260px;
            --transition: 0.25s;
        }
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Plus Jakarta Sans', sans-serif; background: #f5f7f5; color: var(--text-primary); display: flex; min-height: 100vh; }

        .sidebar { width: var(--sidebar-width); background: var(--surface-dark); color: white; padding: 24px 0; display: flex; flex-direction: column; position: fixed; top: 0; left: 0; height: 100vh; z-index: 100; }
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
        .page-header { margin-bottom: 28px; display: flex; justify-content: space-between; align-items: flex-start; flex-wrap: wrap; gap: 16px; }
        .page-header h1 { font-family: 'DM Serif Display', serif; font-size: 2rem; margin: 0 0 4px; }
        .page-header p { color: var(--text-secondary); font-size: 0.9rem; margin: 0; }

        .card { background: var(--surface); border: 1px solid var(--border); border-radius: var(--radius-lg); overflow: hidden; }
        .card-header { padding: 18px 24px; border-bottom: 1px solid var(--border); display: flex; justify-content: space-between; align-items: center; }
        .card-header h3 { font-weight: 700; font-size: 0.95rem; margin: 0; }
        .card-body { padding: 0; }
        .table-wrap { overflow-x: auto; }
        .table { width: 100%; border-collapse: collapse; min-width: 900px; }
        .table th { text-align: left; padding: 12px 16px; font-size: 0.73rem; text-transform: uppercase; letter-spacing: 1px; color: var(--text-tertiary); border-bottom: 2px solid var(--border); background: var(--surface-alt); font-weight: 700; }
        .table td { padding: 14px 16px; border-bottom: 1px solid var(--border); font-size: 0.88rem; }
        .table tbody tr:hover { background: var(--surface-alt); }

        .badge-role { padding: 4px 12px; border-radius: 100px; font-size: 0.72rem; font-weight: 600; display: inline-block; }
        .badge-admin { background: #dbeafe; color: #1e40af; }
        .badge-staff { background: #dcfce7; color: #166534; }
        .badge-donor { background: #fef3c7; color: #92400e; }
        .badge-recipient { background: #fee2e2; color: #991b1b; }
        .badge-active { background: #dcfce7; color: #166534; }
        .badge-locked { background: #fee2e2; color: #991b1b; }

        .btn { padding: 8px 16px; border-radius: 100px; font-weight: 600; font-size: 0.83rem; border: none; cursor: pointer; transition: all var(--transition); text-decoration: none; display: inline-flex; align-items: center; gap: 6px; font-family: 'Plus Jakarta Sans', sans-serif; }
        .btn-primary { background: var(--primary); color: white; }
        .btn-primary:hover { background: var(--primary-dark); }
        .btn-outline { background: transparent; border: 1.5px solid var(--border); color: var(--text-secondary); }
        .btn-warning { background: #d97706; color: white; }
        .btn-xs { padding: 4px 10px; font-size: 0.72rem; }

        .modal-overlay { position: fixed; inset: 0; background: rgba(0,0,0,0.5); z-index: 200; display: none; align-items: center; justify-content: center; }
        .modal-overlay.show { display: flex; }
        .modal-box { background: white; border-radius: var(--radius-lg); padding: 32px; max-width: 520px; width: 90%; max-height: 90vh; overflow-y: auto; }
        .modal-box h3 { font-family: 'DM Serif Display', serif; font-size: 1.5rem; margin: 0 0 20px; }
        .form-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; }
        .form-group { margin-bottom: 16px; }
        .form-label { display: block; font-weight: 600; font-size: 0.85rem; margin-bottom: 6px; }
        .form-input, .form-select { width: 100%; padding: 10px 14px; border: 1.5px solid var(--border); border-radius: 8px; font-size: 0.9rem; font-family: 'Plus Jakarta Sans', sans-serif; }
        .form-input:focus, .form-select:focus { outline: none; border-color: var(--primary); }

        @media (max-width: 768px) { .sidebar { width: 100%; height: auto; position: relative; } .main-content { margin-left: 0; padding: 20px; } .form-grid { grid-template-columns: 1fr; } }
    </style>
</head>
<body>

<!-- ========== SIDEBAR ========== -->
<nav class="sidebar">
    <div class="sidebar-brand">Squatter<span>Platter</span></div>
    <ul class="sidebar-nav">
        <li><a href="${pageContext.request.contextPath}/admin/dashboard"><i class="fas fa-tachometer-alt"></i> Dashboard</a></li>
        <li><a href="${pageContext.request.contextPath}/admin/manage-users" class="active"><i class="fas fa-users-cog"></i> Manage Users</a></li>
        <li><a href="${pageContext.request.contextPath}/admin/manage-inventory"><i class="fas fa-warehouse"></i> Inventory & Requests</a></li>
        <li><a href="${pageContext.request.contextPath}/admin/branch-committee"><i class="fas fa-sitemap"></i> Branch Committees</a></li>
    </ul>
    <div class="sidebar-footer">
        <div class="user-avatar"><%= session.getAttribute("user") != null ? ((com.squatterplatter.model.User)session.getAttribute("user")).getFullName().substring(0,1).toUpperCase() : "U" %></div>
        <div><div class="user-name">${sessionScope.user.fullName}</div><div class="user-role">${sessionScope.userRole}</div></div>
        <a href="${pageContext.request.contextPath}/logout" class="btn-logout"><i class="fas fa-sign-out-alt"></i></a>
    </div>
</nav>

<!-- ========== MAIN CONTENT ========== -->
<main class="main-content">
    <div class="page-header">
        <div>
            <h1>User Management</h1>
            <p>Manage all registered users, roles, and account access</p>
        </div>
        <button class="btn btn-primary" onclick="openModal('addUserModal')">
            <i class="fas fa-user-plus"></i> Add New User
        </button>
    </div>

    <!-- Messages -->
    <c:if test="${not empty success}">
        <div style="background:#f0fdf4;color:#166534;padding:14px 18px;border-radius:10px;margin-bottom:20px;border:1px solid #bbf7d0;">✓ ${success}</div>
    </c:if>
    <c:if test="${not empty error}">
        <div style="background:#fef2f2;color:#991b1b;padding:14px 18px;border-radius:10px;margin-bottom:20px;border:1px solid #fecaca;">✗ ${error}</div>
    </c:if>

    <!-- Users Table -->
    <div class="card">
        <div class="card-header">
            <h3>All Registered Users</h3>
            <span style="color:var(--text-tertiary);font-size:0.85rem;">${not empty allUsers ? allUsers.size() : 0} users</span>
        </div>
        <div class="card-body">
            <div class="table-wrap">
                <table class="table">
                    <thead>
                        <tr><th>ID</th><th>Username</th><th>Full Name</th><th>Email</th><th>Role</th><th>Status</th><th>Actions</th></tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${allUsers}" var="user">
                        <tr>
                            <td><strong>#${user.userId}</strong></td>
                            <td>${user.username}</td>
                            <td>${user.fullName}</td>
                            <td>${user.email}</td>
                            <td><span class="badge-role ${user.role == 'ADMIN' ? 'badge-admin' : user.role == 'STAFF' ? 'badge-staff' : user.role == 'DONOR' ? 'badge-donor' : 'badge-recipient'}">${user.role}</span></td>
                            <td><span class="badge-role ${user.accountLocked ? 'badge-locked' : 'badge-active'}">${user.accountLocked ? 'Locked' : 'Active'}</span></td>
                            <td>
                                <div style="display:flex;gap:4px;">
                                    <c:if test="${user.accountLocked}">
                                        <form action="${pageContext.request.contextPath}/admin/manage-users" method="post" style="display:inline;">
                                            <input type="hidden" name="action" value="unlock">
                                            <input type="hidden" name="userId" value="${user.userId}">
                                            <button type="submit" class="btn btn-warning btn-xs" title="Unlock"><i class="fas fa-unlock"></i></button>
                                        </form>
                                    </c:if>
                                    <button class="btn btn-outline btn-xs" onclick="editUser('${user.userId}', '${user.username}', '${user.email}', '${user.fullName}', '${user.role}', '${user.phone}', '${user.address}')" title="Edit"><i class="fas fa-edit"></i></button>
                                    <c:if test="${user.userId != sessionScope.userId}">
                                        <form action="${pageContext.request.contextPath}/admin/manage-users" method="post" style="display:inline;" onsubmit="return confirm('Delete user ${user.username}?')">
                                            <input type="hidden" name="action" value="delete">
                                            <input type="hidden" name="userId" value="${user.userId}">
                                            <button type="submit" class="btn btn-outline btn-xs" style="color:var(--danger);border-color:var(--danger);" title="Delete"><i class="fas fa-trash"></i></button>
                                        </form>
                                    </c:if>
                                </div>
                            </td>
                        </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</main>

<!-- ========== ADD USER MODAL ========== -->
<div id="addUserModal" class="modal-overlay">
    <div class="modal-box">
        <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:20px;">
            <h3 style="margin:0;">Add New User</h3>
            <button onclick="closeModal('addUserModal')" style="background:none;border:none;font-size:1.5rem;cursor:pointer;">&times;</button>
        </div>
        <form action="${pageContext.request.contextPath}/admin/manage-users" method="post">
            <input type="hidden" name="action" value="add">
            <div class="form-grid">
                <div class="form-group"><label class="form-label">Username *</label><input type="text" name="username" class="form-input" required></div>
                <div class="form-group"><label class="form-label">Password *</label><input type="password" name="password" class="form-input" required></div>
                <div class="form-group" style="grid-column:1/-1;"><label class="form-label">Full Name *</label><input type="text" name="fullName" class="form-input" required></div>
                <div class="form-group"><label class="form-label">Email *</label><input type="email" name="email" class="form-input" required></div>
                <div class="form-group"><label class="form-label">Role *</label><select name="role" class="form-select" required><option value="">Select</option><option value="ADMIN">Admin</option><option value="STAFF">Staff</option><option value="DONOR">Donor</option><option value="RECIPIENT">Recipient</option></select></div>
                <div class="form-group"><label class="form-label">Phone</label><input type="text" name="phone" class="form-input"></div>
                <div class="form-group"><label class="form-label">Address</label><input type="text" name="address" class="form-input"></div>
            </div>
            <button type="submit" class="btn btn-primary" style="width:100%;margin-top:16px;padding:12px;"><i class="fas fa-user-plus"></i> Create User</button>
        </form>
    </div>
</div>

<!-- ========== EDIT USER MODAL ========== -->
<div id="editUserModal" class="modal-overlay">
    <div class="modal-box">
        <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:20px;">
            <h3 style="margin:0;">Edit User</h3>
            <button onclick="closeModal('editUserModal')" style="background:none;border:none;font-size:1.5rem;cursor:pointer;">&times;</button>
        </div>
        <form action="${pageContext.request.contextPath}/admin/manage-users" method="post">
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="userId" id="editUserId">
            <div class="form-grid">
                <div class="form-group"><label class="form-label">Username</label><input type="text" id="editUsername" class="form-input" readonly style="background:#f0f0f0;"></div>
                <div class="form-group"><label class="form-label">Role *</label><select name="role" id="editRole" class="form-select" required><option value="ADMIN">Admin</option><option value="STAFF">Staff</option><option value="DONOR">Donor</option><option value="RECIPIENT">Recipient</option></select></div>
                <div class="form-group" style="grid-column:1/-1;"><label class="form-label">Full Name *</label><input type="text" name="fullName" id="editFullName" class="form-input" required></div>
                <div class="form-group" style="grid-column:1/-1;"><label class="form-label">Email *</label><input type="email" name="email" id="editEmail" class="form-input" required></div>
                <div class="form-group"><label class="form-label">Phone</label><input type="text" name="phone" id="editPhone" class="form-input"></div>
                <div class="form-group"><label class="form-label">Address</label><input type="text" name="address" id="editAddress" class="form-input"></div>
            </div>
            <button type="submit" class="btn btn-primary" style="width:100%;margin-top:16px;padding:12px;"><i class="fas fa-save"></i> Update User</button>
        </form>
    </div>
</div>

<script>
// Modal functions
function openModal(id) { document.getElementById(id).classList.add('show'); }
function closeModal(id) { document.getElementById(id).classList.remove('show'); }

// Edit user - fills the edit modal with user data
function editUser(id, username, email, fullName, role, phone, address) {
    document.getElementById('editUserId').value = id;
    document.getElementById('editUsername').value = username;
    document.getElementById('editEmail').value = email;
    document.getElementById('editFullName').value = fullName;
    document.getElementById('editRole').value = role;
    document.getElementById('editPhone').value = phone || '';
    document.getElementById('editAddress').value = address || '';
    openModal('editUserModal');
}

// Close modal when clicking overlay
document.querySelectorAll('.modal-overlay').forEach(function(overlay) {
    overlay.addEventListener('click', function(e) {
        if (e.target === this) closeModal(this.id);
    });
});

// Close modal on Escape key
document.addEventListener('keydown', function(e) {
    if (e.key === 'Escape') {
        document.querySelectorAll('.modal-overlay.show').forEach(function(m) {
            m.classList.remove('show');
        });
    }
});
</script>
</body>
</html>