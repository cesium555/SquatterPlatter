<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Branch Committees - Squatter Platter</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&family=DM+Serif+Display&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #2d6a4f; --primary-dark: #1b4332; --accent: #52b788;
            --surface: #ffffff; --surface-alt: #f8faf9; --surface-dark: #0f1a14;
            --text-primary: #1a1a1a; --text-secondary: #5c6b63; --text-tertiary: #8a9a91;
            --border: #e8edeb; --warning: #d97706; --danger: #dc2626;
            --shadow-sm: 0 1px 3px rgba(0,0,0,0.06); --shadow-md: 0 4px 16px rgba(0,0,0,0.08);
            --radius-md: 12px; --radius-lg: 20px; --sidebar-width: 260px;
            --transition: 0.25s cubic-bezier(0.4, 0, 0.2, 1);
        }
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Plus Jakarta Sans', sans-serif; background: #f5f7f5; color: var(--text-primary); display: flex; min-height: 100vh; -webkit-font-smoothing: antialiased; }

        /* ===== SIDEBAR ===== */
        .sidebar { width: var(--sidebar-width); background: var(--surface-dark); color: white; padding: 24px 0; display: flex; flex-direction: column; position: fixed; top: 0; left: 0; height: 100vh; z-index: 100; }
        .sidebar-brand { font-family: 'DM Serif Display', serif; font-size: 1.5rem; padding: 0 24px 24px; border-bottom: 1px solid rgba(255,255,255,0.08); margin-bottom: 8px; }
        .sidebar-brand span { color: var(--accent); }
        .sidebar-nav { list-style: none; padding: 12px; flex: 1; overflow-y: auto; }
        .sidebar-nav li { margin-bottom: 2px; }
        .sidebar-nav a { display: flex; align-items: center; gap: 12px; padding: 11px 16px; color: rgba(255,255,255,0.55); text-decoration: none; border-radius: var(--radius-md); font-size: 0.9rem; font-weight: 500; transition: all var(--transition); }
        .sidebar-nav a:hover { background: rgba(255,255,255,0.06); color: rgba(255,255,255,0.85); }
        .sidebar-nav a.active { background: rgba(82,183,136,0.12); color: var(--accent); font-weight: 600; }
        .sidebar-nav a i { width: 20px; text-align: center; font-size: 0.95rem; }
        .sidebar-footer { padding: 16px 24px; border-top: 1px solid rgba(255,255,255,0.08); display: flex; align-items: center; gap: 12px; }
        .sidebar-footer .user-avatar { width: 36px; height: 36px; border-radius: 50%; background: var(--primary); display: flex; align-items: center; justify-content: center; font-weight: 700; font-size: 0.8rem; color: white; flex-shrink: 0; }
        .sidebar-footer .user-name { color: white; font-size: 0.85rem; font-weight: 500; }
        .sidebar-footer .user-role { color: rgba(255,255,255,0.4); font-size: 0.7rem; }
        .sidebar-footer .btn-logout { color: rgba(255,255,255,0.4); margin-left: auto; text-decoration: none; font-size: 1rem; transition: color var(--transition); }
        .sidebar-footer .btn-logout:hover { color: var(--danger); }

        /* ===== MAIN CONTENT ===== */
        .main-content { margin-left: var(--sidebar-width); padding: 32px 36px; flex: 1; min-width: 0; }
        .page-header { margin-bottom: 28px; display: flex; justify-content: space-between; align-items: flex-start; flex-wrap: wrap; gap: 16px; }
        .page-header h1 { font-family: 'DM Serif Display', serif; font-size: 2rem; font-weight: 400; margin: 0 0 4px; letter-spacing: -0.5px; }
        .page-header p { color: var(--text-secondary); font-size: 0.9rem; margin: 0; }

        /* ===== STATS ===== */
        .stats-row { display: grid; grid-template-columns: repeat(3, 1fr); gap: 16px; margin-bottom: 24px; }
        .stat-box { background: var(--surface); border: 1px solid var(--border); border-radius: var(--radius-lg); padding: 20px; text-align: center; }
        .stat-box h3 { font-family: 'DM Serif Display', serif; font-size: 1.8rem; margin: 0; }
        .stat-box p { color: var(--text-tertiary); font-size: 0.8rem; margin: 2px 0 0; }

        /* ===== BRANCH GRID ===== */
        .branch-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(380px, 1fr)); gap: 24px; }
        .branch-card { background: var(--surface); border: 1px solid var(--border); border-radius: var(--radius-lg); overflow: hidden; transition: all var(--transition); }
        .branch-card:hover { box-shadow: var(--shadow-md); transform: translateY(-2px); }
        .branch-header { background: var(--surface-dark); color: white; padding: 24px; }
        .branch-header h4 { font-weight: 700; margin: 0 0 4px; font-size: 1.1rem; }
        .branch-header .location { font-size: 0.85rem; opacity: 0.7; }
        .branch-body { padding: 24px; }
        .branch-body p { margin-bottom: 8px; font-size: 0.9rem; color: var(--text-secondary); display: flex; align-items: center; gap: 8px; }
        .branch-body p i { width: 16px; color: var(--primary); }
        .branch-actions { display: flex; gap: 8px; margin-top: 16px; padding-top: 16px; border-top: 1px solid var(--border); }

        /* ===== BADGES ===== */
        .badge-status { padding: 4px 12px; border-radius: 100px; font-size: 0.72rem; font-weight: 600; display: inline-block; }
        .badge-active { background: #dcfce7; color: #166534; }
        .badge-inactive { background: #f3f4f6; color: #6b7280; }

        /* ===== FORMS ===== */
        .form-group { margin-bottom: 16px; }
        .form-label { display: block; font-weight: 600; font-size: 0.85rem; margin-bottom: 6px; }
        .form-input, .form-select { width: 100%; padding: 10px 14px; border: 1.5px solid var(--border); border-radius: 8px; font-size: 0.9rem; font-family: 'Plus Jakarta Sans', sans-serif; transition: all var(--transition); background: var(--surface-alt); }
        .form-input:focus, .form-select:focus { outline: none; border-color: var(--primary); background: var(--surface); box-shadow: 0 0 0 3px rgba(45,106,79,0.08); }

        /* ===== MEMBER CHIPS ===== */
        .member-chips { display: flex; flex-wrap: wrap; gap: 6px; margin-top: 8px; }
        .member-chip { display: inline-flex; align-items: center; gap: 6px; padding: 4px 12px; background: var(--surface-alt); border-radius: 100px; font-size: 0.78rem; font-weight: 500; }
        .member-chip .remove-btn { color: var(--danger); cursor: pointer; font-size: 0.7rem; }

        /* ===== BUTTONS ===== */
        .btn { padding: 8px 16px; border-radius: 100px; font-weight: 600; font-size: 0.83rem; border: none; cursor: pointer; transition: all var(--transition); text-decoration: none; display: inline-flex; align-items: center; gap: 6px; font-family: 'Plus Jakarta Sans', sans-serif; }
        .btn-primary { background: var(--primary); color: white; }
        .btn-primary:hover { background: var(--primary-dark); transform: translateY(-1px); }
        .btn-outline { background: transparent; border: 1.5px solid var(--border); color: var(--text-secondary); }
        .btn-outline:hover { border-color: var(--primary); color: var(--primary); }
        .btn-sm { padding: 6px 12px; font-size: 0.78rem; }

        /* ===== MODAL ===== */
        .modal-overlay { position: fixed; inset: 0; background: rgba(0,0,0,0.5); z-index: 200; display: none; align-items: center; justify-content: center; }
        .modal-overlay.show { display: flex; }
        .modal-box { background: white; border-radius: var(--radius-lg); padding: 32px; max-width: 500px; width: 90%; max-height: 90vh; overflow-y: auto; }
        .modal-box h3 { font-family: 'DM Serif Display', serif; font-size: 1.5rem; margin: 0 0 20px; }

        @media (max-width: 768px) { .sidebar { width: 100%; height: auto; position: relative; } .main-content { margin-left: 0; padding: 20px; } .branch-grid { grid-template-columns: 1fr; } .stats-row { grid-template-columns: 1fr; } }
    </style>
</head>
<body>

<!-- ===== SIDEBAR ===== -->
<nav class="sidebar">
    <div class="sidebar-brand">Squatter<span>Platter</span></div>
    <ul class="sidebar-nav">
        <li><a href="${pageContext.request.contextPath}/admin/dashboard"><i class="fas fa-tachometer-alt"></i> Dashboard</a></li>
        <li><a href="${pageContext.request.contextPath}/admin/manage-users"><i class="fas fa-users-cog"></i> Manage Users</a></li>
        <li><a href="${pageContext.request.contextPath}/admin/manage-inventory"><i class="fas fa-warehouse"></i> Inventory & Requests</a></li>
        <li><a href="${pageContext.request.contextPath}/admin/branch-committee" class="active"><i class="fas fa-sitemap"></i> Branch Committees</a></li>
    </ul>
    <div class="sidebar-footer">
        <div class="user-avatar"><%= session.getAttribute("user") != null ? ((com.squatterplatter.model.User)session.getAttribute("user")).getFullName().substring(0,1).toUpperCase() : "U" %></div>
        <div><div class="user-name">${sessionScope.user.fullName}</div><div class="user-role">${sessionScope.userRole}</div></div>
        <a href="${pageContext.request.contextPath}/logout" class="btn-logout"><i class="fas fa-sign-out-alt"></i></a>
    </div>
</nav>

<!-- ===== MAIN CONTENT ===== -->
<main class="main-content">
    <div class="page-header">
        <div><h1>Branch Committee Management</h1><p style="margin:0;">Manage food bank branches and committee members across Nepal</p></div>
        <button class="btn btn-primary" onclick="openModal('addBranchModal')"><i class="fas fa-plus-circle"></i> Add New Branch</button>
    </div>

    <c:if test="${not empty success}"><div style="background:#f0fdf4;color:#166534;padding:14px 18px;border-radius:10px;margin-bottom:20px;border:1px solid #bbf7d0;">✓ ${success}</div></c:if>
    <c:if test="${not empty error}"><div style="background:#fef2f2;color:#991b1b;padding:14px 18px;border-radius:10px;margin-bottom:20px;border:1px solid #fecaca;">✗ ${error}</div></c:if>

    <!-- Stats -->
    <div class="stats-row">
        <div class="stat-box"><h3 style="color:var(--primary);">${not empty totalBranches ? totalBranches : 0}</h3><p>Total Branches</p></div>
        <c:set var="totalMem" value="0"/><c:forEach items="${branches}" var="b"><c:set var="totalMem" value="${totalMem + b.memberCount}"/></c:forEach>
        <div class="stat-box"><h3 style="color:var(--info);">${totalMem}</h3><p>Committee Members</p></div>
        <div class="stat-box"><h3 style="color:#16a34a;">${not empty branches ? branches.size() : 0}</h3><p>Active Branches</p></div>
    </div>

    <!-- Branch Cards -->
    <div class="branch-grid">
        <c:choose>
            <c:when test="${not empty branches}">
                <c:forEach items="${branches}" var="branch">
                    <div class="branch-card">
                        <div class="branch-header">
                            <div style="display:flex;justify-content:space-between;align-items:flex-start;">
                                <div><h4>${branch.branchName}</h4><span class="location"><i class="fas fa-map-marker-alt me-1"></i>${branch.location}</span></div>
                                <span class="badge-status ${branch.status == 'ACTIVE' ? 'badge-active' : 'badge-inactive'}">${branch.status}</span>
                            </div>
                        </div>
                        <div class="branch-body">
                            <p><i class="fas fa-user"></i> <strong>${not empty branch.contactPerson ? branch.contactPerson : 'Not assigned'}</strong></p>
                            <p><i class="fas fa-envelope"></i> ${not empty branch.contactEmail ? branch.contactEmail : 'No email'}</p>
                            <p><i class="fas fa-phone"></i> ${not empty branch.contactPhone ? branch.contactPhone : 'No phone'}</p>
                            <p><i class="fas fa-users"></i> <strong>${branch.memberCount} members</strong></p>
                            
                            <c:if test="${not empty branch.members}">
                                <div class="member-chips">
                                    <c:forEach items="${branch.members}" var="member">
                                        <span class="member-chip">${member.userName} <span class="remove-btn" onclick="removeMember(${member.memberId})" title="Remove">×</span></span>
                                    </c:forEach>
                                </div>
                            </c:if>

                            <div class="branch-actions">
                                <button class="btn btn-outline btn-sm" onclick="showAssignModal(${branch.committeeId})"><i class="fas fa-user-plus"></i> Assign Member</button>
                                <form action="${pageContext.request.contextPath}/admin/branch-committee" method="post" style="display:inline;">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="committeeId" value="${branch.committeeId}">
                                    <button type="submit" class="btn btn-outline btn-sm" style="color:var(--danger);border-color:var(--danger);" onclick="return confirm('Delete this branch?')"><i class="fas fa-trash"></i> Delete</button>
                                </form>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </c:when>
            <c:otherwise>
                <div class="branch-card" style="display:flex;align-items:center;justify-content:center;min-height:200px;grid-column:1/-1;">
                    <div style="text-align:center;color:var(--text-secondary);">
                        <i class="fas fa-sitemap fa-3x mb-3" style="opacity:0.3;"></i>
                        <h4>No Branches Yet</h4>
                        <p>Click "Add New Branch" to create your first distribution point.</p>
                    </div>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</main>

<!-- Add Branch Modal -->
<div id="addBranchModal" class="modal-overlay"><div class="modal-box">
    <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:20px;"><h3 style="margin:0;">Add New Branch</h3><button onclick="closeModal('addBranchModal')" style="background:none;border:none;font-size:1.5rem;cursor:pointer;color:var(--text-secondary);">&times;</button></div>
    <form action="${pageContext.request.contextPath}/admin/branch-committee" method="post"><input type="hidden" name="action" value="add">
        <div class="form-group"><label class="form-label">Branch Name *</label><input type="text" name="branchName" class="form-input" required placeholder="e.g., Kathmandu Central Hub"></div>
        <div class="form-group"><label class="form-label">Location *</label><input type="text" name="location" class="form-input" required placeholder="e.g., Thamel, Kathmandu"></div>
        <div class="form-group"><label class="form-label">Contact Person *</label><input type="text" name="contactPerson" class="form-input" required></div>
        <div class="form-group"><label class="form-label">Contact Email *</label><input type="email" name="contactEmail" class="form-input" required></div>
        <div class="form-group"><label class="form-label">Contact Phone *</label><input type="text" name="contactPhone" class="form-input" required></div>
        <button type="submit" class="btn btn-primary" style="width:100%;padding:12px;"><i class="fas fa-plus-circle"></i> Create Branch</button>
    </form>
</div></div>

<!-- Assign Member Modal -->
<div id="assignModal" class="modal-overlay"><div class="modal-box">
    <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:20px;"><h3 style="margin:0;">Assign Member</h3><button onclick="closeModal('assignModal')" style="background:none;border:none;font-size:1.5rem;cursor:pointer;color:var(--text-secondary);">&times;</button></div>
    <form action="${pageContext.request.contextPath}/admin/branch-committee" method="post"><input type="hidden" name="action" value="addMember"><input type="hidden" name="committeeId" id="assignCommitteeId">
        <div class="form-group"><label class="form-label">Select User *</label><select name="userId" class="form-select" required><option value="">Choose a user...</option><c:forEach items="${availableUsers}" var="u"><option value="${u.userId}">${u.fullName} (${u.role})</option></c:forEach></select></div>
        <div class="form-group"><label class="form-label">Role *</label><select name="role" class="form-select" required><option value="">Select role...</option><option value="Coordinator">Coordinator</option><option value="Volunteer Manager">Volunteer Manager</option><option value="Logistics Officer">Logistics Officer</option><option value="Inventory Manager">Inventory Manager</option><option value="Community Liaison">Community Liaison</option></select></div>
        <button type="submit" class="btn btn-primary" style="width:100%;padding:12px;">Assign Member</button>
    </form>
</div></div>

<script>
function openModal(id){document.getElementById(id).classList.add('show');}
function closeModal(id){document.getElementById(id).classList.remove('show');}
function showAssignModal(committeeId){document.getElementById('assignCommitteeId').value=committeeId;openModal('assignModal');}
function removeMember(memberId){if(confirm('Remove this member?')){var f=document.createElement('form');f.method='POST';f.action='${pageContext.request.contextPath}/admin/branch-committee';f.innerHTML='<input type="hidden" name="action" value="removeMember"><input type="hidden" name="memberId" value="'+memberId+'">';document.body.appendChild(f);f.submit();}}
document.querySelectorAll('.modal-overlay').forEach(o=>{o.addEventListener('click',function(e){if(e.target===this)closeModal(this.id);});});
</script>
</body>
</html>