<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Squatter Platter</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&family=DM+Serif+Display&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #2d6a4f; --primary-light: #40916c; --primary-dark: #1b4332;
            --accent: #52b788; --surface: #ffffff; --surface-alt: #f8faf9;
            --surface-dark: #0f1a14; --text-primary: #1a1a1a; --text-secondary: #5c6b63;
            --text-tertiary: #8a9a91; --text-inverse: #ffffff; --border: #e8edeb;
            --warning: #d97706; --danger: #dc2626; --info: #2563eb;
            --shadow-sm: 0 1px 3px rgba(0,0,0,0.06); --shadow-md: 0 4px 16px rgba(0,0,0,0.08);
            --shadow-lg: 0 8px 32px rgba(0,0,0,0.10); --radius-md: 12px; --radius-lg: 20px;
            --sidebar-width: 260px; --transition: 0.25s cubic-bezier(0.4, 0, 0.2, 1);
        }
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Plus Jakarta Sans', sans-serif; background: #f5f7f5; color: var(--text-primary); display: flex; min-height: 100vh; -webkit-font-smoothing: antialiased; }

        /* ========== SIDEBAR ========== */
        .sidebar {
            width: var(--sidebar-width); background: var(--surface-dark); color: white;
            padding: 24px 0; display: flex; flex-direction: column; position: fixed;
            top: 0; left: 0; height: 100vh; z-index: 100;
        }
        .sidebar-brand { font-family: 'DM Serif Display', serif; font-size: 1.5rem; padding: 0 24px 24px; border-bottom: 1px solid rgba(255,255,255,0.08); margin-bottom: 8px; }
        .sidebar-brand span { color: var(--accent); }
        .sidebar-nav { list-style: none; padding: 12px; flex: 1; }
        .sidebar-nav li { margin-bottom: 2px; }
        .sidebar-nav a {
            display: flex; align-items: center; gap: 12px; padding: 11px 16px;
            color: rgba(255,255,255,0.55); text-decoration: none; border-radius: var(--radius-md);
            font-size: 0.9rem; font-weight: 500; transition: all var(--transition);
        }
        .sidebar-nav a:hover { background: rgba(255,255,255,0.06); color: rgba(255,255,255,0.85); }
        .sidebar-nav a.active { background: rgba(82,183,136,0.12); color: var(--accent); font-weight: 600; }
        .sidebar-nav a i { width: 20px; text-align: center; }
        .sidebar-nav .badge-count { margin-left: auto; background: var(--danger); color: white; font-size: 0.68rem; padding: 2px 8px; border-radius: 100px; font-weight: 700; min-width: 20px; text-align: center; }
        .sidebar-divider { border-top: 1px solid rgba(255,255,255,0.06); margin: 8px 12px; padding-top: 8px; }
        .sidebar-divider small { color: rgba(255,255,255,0.25); font-size: 0.6rem; text-transform: uppercase; letter-spacing: 2.5px; padding: 0 16px; font-weight: 700; }
        .sidebar-footer { padding: 16px 24px; border-top: 1px solid rgba(255,255,255,0.08); display: flex; align-items: center; gap: 12px; }
        .sidebar-footer .user-avatar { width: 36px; height: 36px; border-radius: 50%; background: var(--primary); display: flex; align-items: center; justify-content: center; font-weight: 700; font-size: 0.8rem; color: white; flex-shrink: 0; }
        .sidebar-footer .user-name { color: white; font-size: 0.85rem; font-weight: 500; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
        .sidebar-footer .user-role { color: rgba(255,255,255,0.4); font-size: 0.7rem; }
        .sidebar-footer .btn-logout { color: rgba(255,255,255,0.4); margin-left: auto; text-decoration: none; font-size: 1rem; transition: color var(--transition); }
        .sidebar-footer .btn-logout:hover { color: var(--danger); }

        /* ========== MAIN CONTENT ========== */
        .main-content { margin-left: var(--sidebar-width); padding: 32px 36px; flex: 1; }
        .page-header { margin-bottom: 28px; }
        .page-header h1 { font-family: 'DM Serif Display', serif; font-size: 2rem; margin: 0 0 4px; }
        .page-header p { color: var(--text-secondary); font-size: 0.9rem; margin: 0; }

        /* Welcome Banner */
        .welcome-banner {
            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-dark) 100%);
            color: white; border-radius: var(--radius-lg); padding: 32px 36px;
            margin-bottom: 28px; display: flex; align-items: center; gap: 24px;
            position: relative; overflow: hidden;
        }
        .welcome-banner::after {
            content: ''; position: absolute; top: -50%; right: -10%;
            width: 300px; height: 300px; background: rgba(255,255,255,0.05); border-radius: 50%;
        }
        .welcome-avatar {
            width: 72px; height: 72px; border-radius: 50%; background: rgba(255,255,255,0.2);
            display: flex; align-items: center; justify-content: center; font-size: 1.8rem;
            font-weight: 700; flex-shrink: 0; position: relative; z-index: 1;
        }
        .welcome-info { position: relative; z-index: 1; flex: 1; }
        .welcome-info h3 { font-size: 1.4rem; font-weight: 700; margin: 0 0 4px; }
        .welcome-info p { opacity: 0.8; margin: 0; font-size: 0.9rem; }
        .welcome-action { position: relative; z-index: 1; }
        .btn-light-outline { background: rgba(255,255,255,0.15); color: white; border: 1px solid rgba(255,255,255,0.3); padding: 10px 20px; border-radius: 100px; font-weight: 600; font-size: 0.85rem; cursor: pointer; transition: all var(--transition); text-decoration: none; display: inline-flex; align-items: center; gap: 8px; }
        .btn-light-outline:hover { background: rgba(255,255,255,0.25); color: white; transform: translateY(-1px); }

        /* Stats */
        .stats-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 20px; margin-bottom: 28px; }
        .stat-card {
            background: var(--surface); border: 1px solid var(--border); border-radius: var(--radius-lg);
            padding: 24px; transition: all var(--transition); cursor: pointer;
        }
        .stat-card:hover { box-shadow: var(--shadow-md); transform: translateY(-2px); border-color: transparent; }
        .stat-icon { width: 44px; height: 44px; border-radius: var(--radius-md); display: flex; align-items: center; justify-content: center; font-size: 1.1rem; margin-bottom: 14px; }
        .stat-icon.green { background: #dcfce7; color: #166534; }
        .stat-icon.amber { background: #fef3c7; color: #92400e; }
        .stat-icon.blue { background: #dbeafe; color: #1e40af; }
        .stat-value { font-family: 'DM Serif Display', serif; font-size: 2rem; color: var(--text-primary); line-height: 1; margin-bottom: 4px; }
        .stat-label { color: var(--text-tertiary); font-size: 0.85rem; }

        /* Content Row */
        .content-row { display: grid; grid-template-columns: 1.5fr 1fr; gap: 20px; }
        .card { background: var(--surface); border: 1px solid var(--border); border-radius: var(--radius-lg); overflow: hidden; }
        .card-header { padding: 18px 24px; border-bottom: 1px solid var(--border); display: flex; justify-content: space-between; align-items: center; }
        .card-header h3 { font-weight: 700; font-size: 0.95rem; margin: 0; }
        .card-body { padding: 20px 24px; }

        .activity-list { list-style: none; padding: 0; }
        .activity-item { display: flex; align-items: flex-start; gap: 14px; padding: 16px 0; border-bottom: 1px solid var(--border); }
        .activity-item:last-child { border-bottom: none; }
        .activity-dot { width: 10px; height: 10px; border-radius: 50%; margin-top: 6px; flex-shrink: 0; }
        .activity-dot.green { background: var(--accent); }
        .activity-dot.blue { background: #3b82f6; }
        .activity-dot.amber { background: #d97706; }
        .activity-content { flex: 1; }
        .activity-content h4 { font-size: 0.9rem; font-weight: 600; margin: 0 0 2px; }
        .activity-content p { font-size: 0.82rem; color: var(--text-tertiary); margin: 0; }
        .activity-time { font-size: 0.78rem; color: var(--text-tertiary); white-space: nowrap; }

        .quick-action {
            display: flex; align-items: center; gap: 14px; padding: 14px 16px;
            background: var(--surface-alt); border-radius: var(--radius-md); margin-bottom: 10px;
            text-decoration: none; color: var(--text-primary); font-weight: 500; font-size: 0.9rem;
            transition: all var(--transition);
        }
        .quick-action:hover { background: #e8f5ec; transform: translateX(4px); }
        .quick-action .qa-icon {
            width: 40px; height: 40px; border-radius: var(--radius-md); display: flex;
            align-items: center; justify-content: center; font-size: 0.95rem; flex-shrink: 0;
        }
        .qa-icon.green { background: #dcfce7; color: #166534; }
        .qa-icon.amber { background: #fef3c7; color: #92400e; }
        .qa-icon.blue { background: #dbeafe; color: #1e40af; }

        /* Modal */
        .modal-overlay { position: fixed; inset: 0; background: rgba(0,0,0,0.5); z-index: 200; display: none; align-items: center; justify-content: center; }
        .modal-overlay.show { display: flex; }
        .modal-box { background: white; border-radius: var(--radius-lg); padding: 32px; max-width: 480px; width: 90%; }
        .modal-box h3 { font-family: 'DM Serif Display', serif; font-size: 1.5rem; margin: 0 0 20px; }
        .form-group { margin-bottom: 16px; }
        .form-label { display: block; font-weight: 600; font-size: 0.85rem; margin-bottom: 6px; }
        .form-input, .form-textarea { width: 100%; padding: 10px 14px; border: 1.5px solid var(--border); border-radius: 8px; font-size: 0.9rem; font-family: 'Plus Jakarta Sans', sans-serif; }
        .form-textarea { resize: vertical; min-height: 70px; }
        .form-input:focus, .form-textarea:focus { outline: none; border-color: var(--primary); }
        .btn { padding: 10px 20px; border-radius: 100px; font-weight: 600; font-size: 0.85rem; border: none; cursor: pointer; font-family: 'Plus Jakarta Sans', sans-serif; transition: all var(--transition); }
        .btn-primary { background: var(--primary); color: white; }
        .btn-primary:hover { background: var(--primary-dark); }
        .btn-secondary { background: var(--surface-alt); color: var(--text-secondary); }

        @media (max-width: 1200px) { .content-row { grid-template-columns: 1fr; } }
        @media (max-width: 768px) {
            .sidebar { width: 100%; height: auto; position: relative; }
            .main-content { margin-left: 0; padding: 20px; }
            .stats-grid { grid-template-columns: 1fr; }
            .welcome-banner { flex-direction: column; text-align: center; }
        }
    </style>
</head>
<body>

<!-- ========== SIDEBAR ========== -->
<nav class="sidebar">
    <div class="sidebar-brand">Squatter<span>Platter</span></div>
    <ul class="sidebar-nav">
        <li><a href="${pageContext.request.contextPath}/dashboard" class="active">
            <i class="fas fa-home"></i> Dashboard
        </a></li>
        <li><a href="${pageContext.request.contextPath}/inventory">
            <i class="fas fa-box"></i> Inventory Search
        </a></li>
        
        <c:if test="${sessionScope.userRole == 'DONOR'}">
            <li><a href="${pageContext.request.contextPath}/donate">
                <i class="fas fa-hand-holding-heart"></i> Donate Food
            </a></li>
        </c:if>
        
        <c:if test="${sessionScope.userRole == 'RECIPIENT'}">
            <li><a href="${pageContext.request.contextPath}/request">
                <i class="fas fa-clipboard-list"></i> Request Food
                <c:if test="${pendingRequests > 0}">
                    <span class="badge-count">${pendingRequests}</span>
                </c:if>
            </a></li>
        </c:if>
        
        <c:if test="${sessionScope.userRole == 'ADMIN' || sessionScope.userRole == 'STAFF'}">
            <li class="sidebar-divider"><small>Admin</small></li>
            <li><a href="${pageContext.request.contextPath}/admin/dashboard">
                <i class="fas fa-shield-alt"></i> Admin Panel
            </a></li>
        </c:if>
    </ul>
    <div class="sidebar-footer">
        <div class="user-avatar">
            <%= session.getAttribute("user") != null ? ((com.squatterplatter.model.User)session.getAttribute("user")).getFullName().substring(0,1).toUpperCase() : "U" %>
        </div>
        <div>
            <div class="user-name">${sessionScope.user.fullName}</div>
            <div class="user-role">${sessionScope.userRole}</div>
        </div>
        <a href="${pageContext.request.contextPath}/logout" class="btn-logout" title="Sign Out">
            <i class="fas fa-sign-out-alt"></i>
        </a>
    </div>
</nav>

<!-- ========== MAIN CONTENT ========== -->
<main class="main-content">
    <!-- Welcome Banner -->
    <div class="welcome-banner">
        <div class="welcome-avatar">
            <%= session.getAttribute("user") != null ? ((com.squatterplatter.model.User)session.getAttribute("user")).getFullName().substring(0,1).toUpperCase() : "U" %>
        </div>
        <div class="welcome-info">
            <h3>Welcome back, ${sessionScope.user.fullName}!</h3>
            <p>${sessionScope.userRole} Account • Member since ${sessionScope.user.createdAt}</p>
        </div>
        <div class="welcome-action">
            <button class="btn-light-outline" onclick="openModal('profileModal')">
                <i class="fas fa-edit"></i> Edit Profile
            </button>
        </div>
    </div>

    <!-- Stats -->
    <div class="stats-grid">
        <c:choose>
            <c:when test="${sessionScope.userRole == 'DONOR'}">
                <div class="stat-card" onclick="location.href='${pageContext.request.contextPath}/donate'">
                    <div class="stat-icon green"><i class="fas fa-hand-holding-heart"></i></div>
                    <div class="stat-value">${not empty totalDonations ? totalDonations : 0}</div>
                    <div class="stat-label">Your Donations</div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon blue"><i class="fas fa-boxes"></i></div>
                    <div class="stat-value">${not empty itemsDonated ? itemsDonated : 0}</div>
                    <div class="stat-label">Items Donated</div>
                </div>
                <div class="stat-card" onclick="location.href='${pageContext.request.contextPath}/inventory'">
                    <div class="stat-icon amber"><i class="fas fa-search"></i></div>
                    <div class="stat-value">${not empty totalItems ? totalItems : 0}</div>
                    <div class="stat-label">Available Items</div>
                </div>
            </c:when>
            <c:when test="${sessionScope.userRole == 'RECIPIENT'}">
                <div class="stat-card" onclick="location.href='${pageContext.request.contextPath}/request'">
                    <div class="stat-icon amber"><i class="fas fa-clock"></i></div>
                    <div class="stat-value">${not empty pendingRequests ? pendingRequests : 0}</div>
                    <div class="stat-label">Pending Requests</div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon green"><i class="fas fa-check-circle"></i></div>
                    <div class="stat-value">${not empty approvedRequests ? approvedRequests : 0}</div>
                    <div class="stat-label">Approved Requests</div>
                </div>
                <div class="stat-card" onclick="location.href='${pageContext.request.contextPath}/inventory'">
                    <div class="stat-icon blue"><i class="fas fa-box"></i></div>
                    <div class="stat-value">${not empty totalItems ? totalItems : 0}</div>
                    <div class="stat-label">Available Items</div>
                </div>
            </c:when>
            <c:otherwise>
                <div class="stat-card">
                    <div class="stat-icon green"><i class="fas fa-users"></i></div>
                    <div class="stat-value">${not empty totalDonations ? totalDonations : 0}</div>
                    <div class="stat-label">Donations</div>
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
            </c:otherwise>
        </c:choose>
    </div>

    <!-- Content Row -->
    <div class="content-row">
        <!-- Recent Activity -->
        <div class="card">
            <div class="card-header"><h3>📋 Recent Activity</h3></div>
            <div class="card-body">
                <ul class="activity-list">
                    <li class="activity-item">
                        <div class="activity-dot green"></div>
                        <div class="activity-content">
                            <h4>Account Created</h4>
                            <p>Welcome to Squatter Platter! Your account has been set up successfully.</p>
                        </div>
                        <div class="activity-time">${sessionScope.user.createdAt}</div>
                    </li>
                    <c:if test="${sessionScope.userRole == 'DONOR' && totalDonations > 0}">
                        <li class="activity-item">
                            <div class="activity-dot blue"></div>
                            <div class="activity-content">
                                <h4>Donations Made</h4>
                                <p>You have made ${totalDonations} donation(s) totaling ${itemsDonated} items.</p>
                            </div>
                            <div class="activity-time">Recent</div>
                        </li>
                    </c:if>
                    <c:if test="${sessionScope.userRole == 'RECIPIENT' && pendingRequests > 0}">
                        <li class="activity-item">
                            <div class="activity-dot amber"></div>
                            <div class="activity-content">
                                <h4>Pending Requests</h4>
                                <p>You have ${pendingRequests} request(s) awaiting approval.</p>
                            </div>
                            <div class="activity-time">Pending</div>
                        </li>
                    </c:if>
                    <li class="activity-item">
                        <div class="activity-dot green"></div>
                        <div class="activity-content">
                            <h4>Last Login</h4>
                            <p>Your last successful login was recorded.</p>
                        </div>
                        <div class="activity-time">${sessionScope.user.lastLogin}</div>
                    </li>
                </ul>
            </div>
        </div>

        <!-- Quick Actions -->
        <div class="card">
            <div class="card-header"><h3>⚡ Quick Actions</h3></div>
            <div class="card-body">
                <c:choose>
                    <c:when test="${sessionScope.userRole == 'DONOR'}">
                        <a href="${pageContext.request.contextPath}/donate" class="quick-action">
                            <div class="qa-icon green"><i class="fas fa-hand-holding-heart"></i></div>
                            <div>Make a Donation</div>
                        </a>
                    </c:when>
                    <c:when test="${sessionScope.userRole == 'RECIPIENT'}">
                        <a href="${pageContext.request.contextPath}/request" class="quick-action">
                            <div class="qa-icon amber"><i class="fas fa-clipboard-list"></i></div>
                            <div>Request Food Assistance</div>
                        </a>
                    </c:when>
                </c:choose>
                <a href="${pageContext.request.contextPath}/inventory" class="quick-action">
                    <div class="qa-icon blue"><i class="fas fa-search"></i></div>
                    <div>Browse Inventory</div>
                </a>
                <a href="javascript:void(0)" onclick="openModal('profileModal')" class="quick-action">
                    <div class="qa-icon green"><i class="fas fa-user-edit"></i></div>
                    <div>Update Profile</div>
                </a>
            </div>
        </div>
    </div>
</main>

<!-- Profile Edit Modal -->
<div id="profileModal" class="modal-overlay">
    <div class="modal-box">
        <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:20px;">
            <h3 style="margin:0;">Edit Profile</h3>
            <button onclick="closeModal('profileModal')" style="background:none;border:none;font-size:1.5rem;cursor:pointer;color:var(--text-secondary);">&times;</button>
        </div>
        <form action="${pageContext.request.contextPath}/dashboard" method="post">
            <input type="hidden" name="action" value="updateProfile">
            <div class="form-group">
                <label class="form-label">Full Name</label>
                <input type="text" name="fullName" class="form-input" value="${sessionScope.user.fullName}" required>
            </div>
            <div class="form-group">
                <label class="form-label">Email</label>
                <input type="email" name="email" class="form-input" value="${sessionScope.user.email}" required>
            </div>
            <div class="form-group">
                <label class="form-label">Phone</label>
                <input type="text" name="phone" class="form-input" value="${sessionScope.user.phone}">
            </div>
            <div class="form-group">
                <label class="form-label">Address</label>
                <textarea name="address" class="form-textarea">${sessionScope.user.address}</textarea>
            </div>
            <div style="display:flex;gap:10px;">
                <button type="submit" class="btn btn-primary" style="flex:1;">Save Changes</button>
                <button type="button" class="btn btn-secondary" onclick="closeModal('profileModal')">Cancel</button>
            </div>
        </form>
    </div>
</div>

<script>
function openModal(id) { document.getElementById(id).classList.add('show'); }
function closeModal(id) { document.getElementById(id).classList.remove('show'); }
document.querySelectorAll('.modal-overlay').forEach(o => {
    o.addEventListener('click', function(e) { if (e.target === this) closeModal(this.id); });
});
document.addEventListener('keydown', function(e) { if (e.key === 'Escape') document.querySelectorAll('.modal-overlay.show').forEach(m => m.classList.remove('show')); });
</script>
</body>
</html>