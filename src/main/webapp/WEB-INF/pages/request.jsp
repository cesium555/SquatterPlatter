<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Request Food - Squatter Platter</title>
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

        /* ===== SIDEBAR (Same as inventory) ===== */
        .sidebar { width: var(--sidebar-width); background: var(--surface-dark); color: white; padding: 24px 0; display: flex; flex-direction: column; position: fixed; top: 0; left: 0; height: 100vh; z-index: 100; }
        .sidebar-brand { font-family: 'DM Serif Display', serif; font-size: 1.5rem; padding: 0 24px 24px; border-bottom: 1px solid rgba(255,255,255,0.08); margin-bottom: 8px; }
        .sidebar-brand span { color: var(--accent); }
        .sidebar-nav { list-style: none; padding: 12px; flex: 1; overflow-y: auto; }
        .sidebar-nav li { margin-bottom: 2px; }
        .sidebar-nav a { display: flex; align-items: center; gap: 12px; padding: 11px 16px; color: rgba(255,255,255,0.55); text-decoration: none; border-radius: var(--radius-md); font-size: 0.9rem; font-weight: 500; transition: all var(--transition); }
        .sidebar-nav a:hover { background: rgba(255,255,255,0.06); color: rgba(255,255,255,0.85); }
        .sidebar-nav a.active { background: rgba(82,183,136,0.12); color: var(--accent); font-weight: 600; }
        .sidebar-nav a i { width: 20px; text-align: center; font-size: 0.95rem; }
        .sidebar-divider { border-top: 1px solid rgba(255,255,255,0.06); margin: 8px 12px; padding-top: 8px; }
        .sidebar-divider small { color: rgba(255,255,255,0.25); font-size: 0.6rem; text-transform: uppercase; letter-spacing: 2.5px; padding: 0 16px; font-weight: 700; }
        .sidebar-footer { padding: 16px 24px; border-top: 1px solid rgba(255,255,255,0.08); display: flex; align-items: center; gap: 12px; }
        .sidebar-footer .user-avatar { width: 36px; height: 36px; border-radius: 50%; background: var(--primary); display: flex; align-items: center; justify-content: center; font-weight: 700; font-size: 0.8rem; color: white; flex-shrink: 0; }
        .sidebar-footer .user-name { color: white; font-size: 0.85rem; font-weight: 500; }
        .sidebar-footer .user-role { color: rgba(255,255,255,0.4); font-size: 0.7rem; }
        .sidebar-footer .btn-logout { color: rgba(255,255,255,0.4); margin-left: auto; text-decoration: none; font-size: 1rem; transition: color var(--transition); }
        .sidebar-footer .btn-logout:hover { color: var(--danger); }

        /* ===== MAIN CONTENT ===== */
        .main-content { margin-left: var(--sidebar-width); padding: 32px 36px; flex: 1; min-width: 0; }
        .page-header { margin-bottom: 24px; }
        .page-header h1 { font-family: 'DM Serif Display', serif; font-size: 2rem; font-weight: 400; margin: 0 0 4px; letter-spacing: -0.5px; }
        .page-header p { color: var(--text-secondary); font-size: 0.9rem; margin: 0; }

        /* ===== CONTENT GRID ===== */
        .content-grid { display: grid; grid-template-columns: 1.5fr 1fr; gap: 24px; }
        .card { background: var(--surface); border: 1px solid var(--border); border-radius: var(--radius-lg); overflow: hidden; }
        .card-header { padding: 18px 24px; border-bottom: 1px solid var(--border); }
        .card-header h3 { font-weight: 700; font-size: 0.95rem; margin: 0; }
        .card-body { padding: 24px; }

        /* ===== ITEM PREVIEW ===== */
        .item-preview { display: flex; align-items: center; gap: 16px; padding: 20px; background: var(--surface-alt); border-radius: var(--radius-md); margin-bottom: 24px; }
        .item-preview .item-icon { width: 56px; height: 56px; border-radius: var(--radius-md); background: #dcfce7; color: #166534; display: flex; align-items: center; justify-content: center; font-size: 1.5rem; flex-shrink: 0; }
        .item-preview h4 { font-weight: 700; margin: 0 0 2px; font-size: 1rem; }
        .item-preview p { color: var(--text-secondary); font-size: 0.85rem; margin: 0; }

        /* ===== FORM ===== */
        .form-group { margin-bottom: 20px; }
        .form-label { display: block; font-weight: 600; font-size: 0.85rem; margin-bottom: 6px; color: var(--text-primary); }
        .form-input, .form-textarea { width: 100%; padding: 12px 16px; border: 1.5px solid var(--border); border-radius: 10px; font-size: 0.9rem; font-family: 'Plus Jakarta Sans', sans-serif; transition: all var(--transition); background: var(--surface-alt); }
        .form-textarea { resize: vertical; min-height: 100px; }
        .form-input:focus, .form-textarea:focus { outline: none; border-color: var(--primary); background: var(--surface); box-shadow: 0 0 0 3px rgba(45,106,79,0.08); }
        .qty-control { display: flex; align-items: center; max-width: 180px; }
        .qty-btn { width: 44px; height: 44px; border: 1.5px solid var(--border); background: var(--surface-alt); cursor: pointer; font-size: 1.2rem; font-weight: 600; color: var(--text-primary); transition: all var(--transition); font-family: 'Plus Jakarta Sans', sans-serif; }
        .qty-btn:first-child { border-radius: 10px 0 0 10px; }
        .qty-btn:last-child { border-radius: 0 10px 10px 0; }
        .qty-btn:hover { background: var(--primary); color: white; border-color: var(--primary); }
        .qty-input { width: 70px; height: 44px; border: 1.5px solid var(--border); border-left: none; border-right: none; text-align: center; font-size: 1rem; font-weight: 600; font-family: 'Plus Jakarta Sans', sans-serif; background: var(--surface); }

        /* ===== URGENCY ===== */
        .urgency-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 10px; }
        .urgency-card { padding: 16px 12px; border: 1.5px solid var(--border); border-radius: var(--radius-md); cursor: pointer; text-align: center; transition: all var(--transition); background: var(--surface); }
        .urgency-card:hover { border-color: var(--primary); }
        .urgency-card.selected { border-color: var(--primary); background: #f0fdf4; box-shadow: 0 0 0 3px rgba(45,106,79,0.08); }
        .urgency-card.critical.selected { border-color: var(--danger); background: #fef2f2; box-shadow: 0 0 0 3px rgba(220,38,38,0.08); }
        .urgency-card i { font-size: 1.5rem; margin-bottom: 6px; display: block; }
        .urgency-card .ur-label { font-weight: 600; font-size: 0.85rem; }
        .urgency-card .ur-desc { font-size: 0.7rem; color: var(--text-tertiary); }

        /* ===== HISTORY ===== */
        .history-item { display: flex; justify-content: space-between; align-items: center; padding: 12px 0; border-bottom: 1px solid var(--border); }
        .history-item:last-child { border-bottom: none; }
        .badge-status { padding: 4px 10px; border-radius: 100px; font-size: 0.7rem; font-weight: 600; }
        .badge-pending { background: #fef3c7; color: #92400e; }
        .badge-approved { background: #dcfce7; color: #166534; }
        .badge-rejected { background: #fee2e2; color: #991b1b; }

        /* ===== GUIDELINES ===== */
        .guidelines-list { list-style: none; padding: 0; }
        .guidelines-list li { display: flex; align-items: flex-start; gap: 10px; margin-bottom: 14px; font-size: 0.88rem; color: var(--text-secondary); }
        .guidelines-list li i { color: var(--primary); margin-top: 2px; }

        /* ===== BUTTONS ===== */
        .btn { padding: 12px 24px; border-radius: 100px; font-weight: 600; font-size: 0.9rem; border: none; cursor: pointer; font-family: 'Plus Jakarta Sans', sans-serif; transition: all var(--transition); text-decoration: none; display: inline-flex; align-items: center; gap: 8px; }
        .btn-primary { background: var(--primary); color: white; }
        .btn-primary:hover { background: var(--primary-dark); transform: translateY(-1px); }
        .btn-outline { background: transparent; border: 1.5px solid var(--border); color: var(--text-secondary); }
        .btn-outline:hover { border-color: var(--primary); color: var(--primary); }

        /* ===== RESPONSIVE ===== */
        @media (max-width: 992px) { .content-grid { grid-template-columns: 1fr; } }
        @media (max-width: 768px) { .sidebar { width: 100%; height: auto; position: relative; } .main-content { margin-left: 0; padding: 20px; } .urgency-grid { grid-template-columns: 1fr; } }
    </style>
</head>
<body>

<!-- ===== SIDEBAR ===== -->
<nav class="sidebar">
    <div class="sidebar-brand">Squatter<span>Platter</span></div>
    <ul class="sidebar-nav">
        <li><a href="${pageContext.request.contextPath}/dashboard"><i class="fas fa-home"></i> Dashboard</a></li>
        <li><a href="${pageContext.request.contextPath}/inventory"><i class="fas fa-box"></i> Inventory</a></li>
        <c:if test="${sessionScope.userRole == 'RECIPIENT'}"><li><a href="${pageContext.request.contextPath}/request" class="active"><i class="fas fa-clipboard-list"></i> Request Food</a></li></c:if>
        <c:if test="${sessionScope.userRole == 'ADMIN' || sessionScope.userRole == 'STAFF'}"><li class="sidebar-divider"><small>Admin</small></li><li><a href="${pageContext.request.contextPath}/admin/dashboard"><i class="fas fa-shield-alt"></i> Admin Panel</a></li></c:if>
    </ul>
    <div class="sidebar-footer">
        <div class="user-avatar"><%= session.getAttribute("user") != null ? ((com.squatterplatter.model.User)session.getAttribute("user")).getFullName().substring(0,1).toUpperCase() : "U" %></div>
        <div><div class="user-name">${sessionScope.user.fullName}</div><div class="user-role">${sessionScope.userRole}</div></div>
        <a href="${pageContext.request.contextPath}/logout" class="btn-logout"><i class="fas fa-sign-out-alt"></i></a>
    </div>
</nav>

<!-- ===== MAIN CONTENT ===== -->
<main class="main-content">
    <div class="page-header"><h1>Request Food Assistance</h1><p>Submit a request for food items from our inventory.</p></div>

    <c:if test="${not empty success}"><div style="background:#f0fdf4;color:#166534;padding:14px 18px;border-radius:10px;margin-bottom:20px;border:1px solid #bbf7d0;">✓ ${success}</div></c:if>
    <c:if test="${not empty error}"><div style="background:#fef2f2;color:#991b1b;padding:14px 18px;border-radius:10px;margin-bottom:20px;border:1px solid #fecaca;">✗ ${error}</div></c:if>

    <div class="content-grid">
        <!-- Request Form -->
        <div class="card">
            <div class="card-header"><h3>📝 New Request</h3></div>
            <div class="card-body">
                <c:choose>
                    <c:when test="${not empty selectedItem}">
                        <div class="item-preview">
                            <div class="item-icon"><i class="fas fa-box-open"></i></div>
                            <div><h4>${selectedItem.itemName}</h4><p>${selectedItem.categoryName} • Available: <strong>${selectedItem.quantity} ${selectedItem.unit}</strong></p></div>
                        </div>
                        <form action="${pageContext.request.contextPath}/request" method="post">
                            <input type="hidden" name="itemId" value="${selectedItem.itemId}">
                            <div class="form-group"><label class="form-label">Requested Quantity</label><div class="qty-control"><button type="button" class="qty-btn" onclick="changeQty(-1)">−</button><input type="number" class="qty-input" id="quantityRequested" name="quantityRequested" value="1" min="1" max="${selectedItem.quantity}" required><button type="button" class="qty-btn" onclick="changeQty(1)">+</button></div><small style="color:var(--text-tertiary);margin-top:4px;display:block;">Maximum: ${selectedItem.quantity} ${selectedItem.unit}</small></div>
                            <div class="form-group"><label class="form-label">Reason for Request *</label><textarea class="form-textarea" name="reason" required placeholder="Please explain why you need this food item..."></textarea></div>
                            <div class="form-group"><label class="form-label">Urgency Level</label><div class="urgency-grid"><div class="urgency-card" onclick="setUrgency('Low',this)"><i class="fas fa-clock" style="color:#2563eb;"></i><div class="ur-label">Low</div><div class="ur-desc">Within 2 weeks</div></div><div class="urgency-card" onclick="setUrgency('Medium',this)"><i class="fas fa-exclamation-circle" style="color:#d97706;"></i><div class="ur-label">Medium</div><div class="ur-desc">Within 1 week</div></div><div class="urgency-card critical" onclick="setUrgency('Critical',this)"><i class="fas fa-exclamation-triangle" style="color:#dc2626;"></i><div class="ur-label">Critical</div><div class="ur-desc">Immediately</div></div></div><input type="hidden" id="urgency" name="urgency" value="Low"></div>
                            <div class="form-group"><label class="form-label">Preferred Date</label><input type="date" name="neededBy" class="form-input"></div>
                            <div style="display:flex;gap:12px;justify-content:space-between;"><a href="${pageContext.request.contextPath}/inventory" class="btn btn-outline"><i class="fas fa-arrow-left"></i> Back</a><button type="submit" class="btn btn-primary"><i class="fas fa-paper-plane"></i> Submit Request</button></div>
                        </form>
                    </c:when>
                    <c:otherwise><div style="text-align:center;padding:40px;color:var(--text-secondary);"><i class="fas fa-box-open fa-3x mb-3" style="display:block;opacity:0.3;"></i><h4>No Item Selected</h4><p>Browse the inventory and select an item to request.</p><a href="${pageContext.request.contextPath}/inventory" class="btn btn-primary" style="margin-top:16px;"><i class="fas fa-search"></i> Browse Inventory</a></div></c:otherwise>
                </c:choose>
            </div>
        </div>

        <!-- Sidebar -->
        <div>
            <div class="card" style="margin-bottom:20px;"><div class="card-header"><h3>📋 Guidelines</h3></div><div class="card-body"><ul class="guidelines-list"><li><i class="fas fa-check-circle"></i> Be accurate with quantities</li><li><i class="fas fa-check-circle"></i> Provide clear reasons</li><li><i class="fas fa-check-circle"></i> Reviewed within 24-48 hours</li><li><i class="fas fa-check-circle"></i> Urgent requests prioritized</li></ul></div></div>
            <div class="card"><div class="card-header"><h3>📜 Request History</h3></div><div class="card-body">
                <c:choose><c:when test="${not empty recentRequests}"><c:forEach items="${recentRequests}" var="req"><div class="history-item"><div><strong style="font-size:0.9rem;">${req.itemName}</strong><br><small style="color:var(--text-tertiary);">Qty: ${req.quantityRequested} • ${req.requestDate}</small></div><span class="badge-status ${req.status == 'APPROVED' ? 'badge-approved' : req.status == 'PENDING' ? 'badge-pending' : 'badge-rejected'}">${req.status}</span></div></c:forEach></c:when><c:otherwise><p style="text-align:center;color:var(--text-tertiary);padding:20px 0;">No requests yet</p></c:otherwise></c:choose>
            </div></div>
        </div>
    </div>
</main>

<script>
function changeQty(a){const i=document.getElementById('quantityRequested');let v=parseInt(i.value)+a;const m=parseInt(i.max);if(v<1)v=1;if(v>m)v=m;i.value=v;}
function setUrgency(l,e){document.querySelectorAll('.urgency-card').forEach(c=>c.classList.remove('selected'));e.classList.add('selected');document.getElementById('urgency').value=l;}
</script>
</body>
</html>