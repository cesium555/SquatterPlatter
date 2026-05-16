<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Inventory - Squatter Platter</title>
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
        .stats-row { display: grid; grid-template-columns: repeat(4, 1fr); gap: 16px; margin-bottom: 24px; }
        .stat-box { background: var(--surface); border: 1px solid var(--border); border-radius: var(--radius-lg); padding: 20px; text-align: center; }
        .stat-box h3 { font-family: 'DM Serif Display', serif; font-size: 1.8rem; margin: 0; }
        .stat-box p { color: var(--text-tertiary); font-size: 0.8rem; margin: 2px 0 0; }

        /* ===== CARDS ===== */
        .card { background: var(--surface); border: 1px solid var(--border); border-radius: var(--radius-lg); overflow: hidden; margin-bottom: 24px; }
        .card-header { padding: 18px 24px; border-bottom: 1px solid var(--border); display: flex; justify-content: space-between; align-items: center; }
        .card-header h3 { font-weight: 700; font-size: 0.95rem; margin: 0; }
        .card-body { padding: 0; }
        .card-body.padded { padding: 24px; }

        /* ===== TABLE ===== */
        .table-wrap { overflow-x: auto; }
        .table { width: 100%; border-collapse: collapse; min-width: 900px; }
        .table th { text-align: left; padding: 12px 16px; font-size: 0.73rem; text-transform: uppercase; letter-spacing: 1px; color: var(--text-tertiary); border-bottom: 2px solid var(--border); background: var(--surface-alt); font-weight: 700; }
        .table td { padding: 14px 16px; border-bottom: 1px solid var(--border); font-size: 0.88rem; }
        .table tbody tr:hover { background: var(--surface-alt); }

        /* ===== BADGES ===== */
        .badge-status { padding: 4px 12px; border-radius: 100px; font-size: 0.72rem; font-weight: 600; display: inline-block; }
        .badge-available { background: #dcfce7; color: #166534; }
        .badge-low { background: #fef3c7; color: #92400e; }
        .badge-expired { background: #fee2e2; color: #991b1b; }
        .badge-pending { background: #fef3c7; color: #92400e; }
        .badge-received { background: #dcfce7; color: #166534; }

        /* ===== TABS ===== */
        .tab-nav { display: flex; border-bottom: 2px solid var(--border); margin-bottom: 24px; gap: 4px; }
        .tab-btn { padding: 12px 24px; border: none; background: none; font-weight: 600; color: var(--text-secondary); cursor: pointer; border-bottom: 2px solid transparent; margin-bottom: -2px; transition: all var(--transition); font-family: 'Plus Jakarta Sans', sans-serif; font-size: 0.9rem; }
        .tab-btn:hover { color: var(--text-primary); }
        .tab-btn.active { color: var(--primary); border-bottom-color: var(--primary); }
        .tab-pane { display: none; }
        .tab-pane.active { display: block; }

        /* ===== REQUEST CARDS ===== */
        .request-card { background: var(--surface); border: 1px solid var(--border); border-radius: var(--radius-md); padding: 20px; margin-bottom: 12px; border-left: 4px solid var(--warning); transition: all var(--transition); }
        .request-card:hover { box-shadow: var(--shadow-md); }

        /* ===== FORMS ===== */
        .form-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; }
        .form-group { margin-bottom: 16px; }
        .form-label { display: block; font-weight: 600; font-size: 0.85rem; margin-bottom: 6px; }
        .form-input, .form-select, .form-textarea { width: 100%; padding: 10px 14px; border: 1.5px solid var(--border); border-radius: 8px; font-size: 0.9rem; font-family: 'Plus Jakarta Sans', sans-serif; transition: all var(--transition); background: var(--surface-alt); }
        .form-input:focus, .form-select:focus, .form-textarea:focus { outline: none; border-color: var(--primary); background: var(--surface); box-shadow: 0 0 0 3px rgba(45,106,79,0.08); }
        .form-textarea { resize: vertical; min-height: 80px; }

        /* ===== BUTTONS ===== */
        .btn { padding: 8px 16px; border-radius: 100px; font-weight: 600; font-size: 0.83rem; border: none; cursor: pointer; transition: all var(--transition); text-decoration: none; display: inline-flex; align-items: center; gap: 6px; font-family: 'Plus Jakarta Sans', sans-serif; }
        .btn-primary { background: var(--primary); color: white; }
        .btn-primary:hover { background: var(--primary-dark); transform: translateY(-1px); }
        .btn-success { background: #16a34a; color: white; }
        .btn-success:hover { background: #15803d; }
        .btn-danger { background: var(--danger); color: white; }
        .btn-danger:hover { background: #b91c1c; }
        .btn-outline { background: transparent; border: 1.5px solid var(--border); color: var(--text-secondary); }
        .btn-outline:hover { border-color: var(--primary); color: var(--primary); }
        .btn-sm { padding: 6px 12px; font-size: 0.78rem; }
        .btn-xs { padding: 4px 10px; font-size: 0.72rem; }

        /* ===== MODAL ===== */
        .modal-overlay { position: fixed; inset: 0; background: rgba(0,0,0,0.5); z-index: 200; display: none; align-items: center; justify-content: center; }
        .modal-overlay.show { display: flex; }
        .modal-box { background: white; border-radius: var(--radius-lg); padding: 32px; max-width: 550px; width: 90%; max-height: 90vh; overflow-y: auto; }
        .modal-box h3 { font-family: 'DM Serif Display', serif; font-size: 1.5rem; margin: 0 0 20px; }

        @media (max-width: 1200px) { .stats-row { grid-template-columns: repeat(2, 1fr); } }
        @media (max-width: 768px) { .sidebar { width: 100%; height: auto; position: relative; } .main-content { margin-left: 0; padding: 20px; } .stats-row { grid-template-columns: 1fr; } .form-grid { grid-template-columns: 1fr; } }
    </style>
</head>
<body>

<!-- ===== SIDEBAR ===== -->
<nav class="sidebar">
    <div class="sidebar-brand">Squatter<span>Platter</span></div>
    <ul class="sidebar-nav">
        <li><a href="${pageContext.request.contextPath}/admin/dashboard"><i class="fas fa-tachometer-alt"></i> Dashboard</a></li>
        <li><a href="${pageContext.request.contextPath}/admin/manage-users"><i class="fas fa-users-cog"></i> Manage Users</a></li>
        <li><a href="${pageContext.request.contextPath}/admin/manage-inventory" class="active"><i class="fas fa-warehouse"></i> Inventory & Requests</a></li>
        <li><a href="${pageContext.request.contextPath}/admin/branch-committee"><i class="fas fa-sitemap"></i> Branch Committees</a></li>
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
        <div><h1>Inventory & Request Management</h1><p style="margin:0;">Manage food items and process assistance requests</p></div>
        <button class="btn btn-primary" onclick="openModal('addItemModal')"><i class="fas fa-plus-circle"></i> Add New Item</button>
    </div>

    <c:if test="${not empty success}"><div style="background:#f0fdf4;color:#166534;padding:14px 18px;border-radius:10px;margin-bottom:20px;border:1px solid #bbf7d0;">✓ ${success}</div></c:if>
    <c:if test="${not empty error}"><div style="background:#fef2f2;color:#991b1b;padding:14px 18px;border-radius:10px;margin-bottom:20px;border:1px solid #fecaca;">✗ ${error}</div></c:if>

    <!-- Quick Stats -->
    <div class="stats-row">
        <c:set var="totalQty" value="0"/><c:forEach items="${allInventory}" var="item"><c:set var="totalQty" value="${totalQty + item.quantity}"/></c:forEach>
        <div class="stat-box"><h3 style="color:var(--primary);">${totalQty}</h3><p>Total Items in Stock</p></div>
        <div class="stat-box"><h3 style="color:var(--info);">${not empty allInventory ? allInventory.size() : 0}</h3><p>Unique Items</p></div>
        <div class="stat-box"><h3 style="color:var(--warning);">${not empty pendingRequests ? pendingRequests.size() : 0}</h3><p>Pending Requests</p></div>
        <div class="stat-box"><h3 style="color:#16a34a;">${not empty allDonations ? allDonations.size() : 0}</h3><p>Total Donations</p></div>
    </div>

    <!-- Tabs -->
    <div class="tab-nav">
        <button class="tab-btn active" onclick="switchTab('inventoryTab',this)">📦 Inventory</button>
        <button class="tab-btn" onclick="switchTab('requestsTab',this)">📋 Pending Requests</button>
        <button class="tab-btn" onclick="switchTab('donationsTab',this)">🎁 Donations</button>
    </div>

    <!-- Inventory Tab -->
    <div id="inventoryTab" class="tab-pane active">
        <div class="card">
            <div class="card-header"><h3>All Inventory Items</h3><span style="color:var(--text-tertiary);font-size:0.85rem;">${not empty allInventory ? allInventory.size() : 0} items</span></div>
            <div class="card-body"><div class="table-wrap"><table class="table"><thead><tr><th>ID</th><th>Item</th><th>Category</th><th>Qty</th><th>Unit</th><th>Status</th><th>Expires</th><th>Actions</th></tr></thead><tbody>
                <c:choose><c:when test="${not empty allInventory}"><c:forEach items="${allInventory}" var="item"><tr>
                    <td><strong>#${item.itemId}</strong></td><td>${item.itemName}</td><td>${item.categoryName}</td><td>${item.quantity}</td><td>${item.unit}</td>
                    <td><span class="badge-status ${item.status == 'AVAILABLE' ? 'badge-available' : item.status == 'LOW_STOCK' ? 'badge-low' : 'badge-expired'}">${item.status}</span></td>
                    <td>${item.expirationDate}</td>
                    <td><div style="display:flex;gap:4px;"><button class="btn btn-outline btn-xs" onclick="editItem('${item.itemId}','${item.itemName}','${item.categoryId}','${item.quantity}','${item.unit}','${item.expirationDate}')"><i class="fas fa-edit"></i></button>
                    <form action="${pageContext.request.contextPath}/admin/manage-inventory" method="post" style="display:inline;"><input type="hidden" name="action" value="delete"><input type="hidden" name="itemId" value="${item.itemId}"><button type="submit" class="btn btn-outline btn-xs" style="color:var(--danger);border-color:var(--danger);" onclick="return confirm('Delete this item?')"><i class="fas fa-trash"></i></button></form></div></td>
                </tr></c:forEach></c:when><c:otherwise><tr><td colspan="8" style="text-align:center;padding:40px;color:var(--text-tertiary);">No inventory items found</td></tr></c:otherwise></c:choose>
            </tbody></table></div></div>
        </div>
    </div>

    <!-- Requests Tab -->
    <div id="requestsTab" class="tab-pane">
        <div class="card"><div class="card-header"><h3>Pending Requests</h3><span style="color:var(--text-tertiary);font-size:0.85rem;">${not empty pendingRequests ? pendingRequests.size() : 0} pending</span></div>
        <div class="card-body padded">
            <c:choose><c:when test="${not empty pendingRequests}"><c:forEach items="${pendingRequests}" var="req">
                <div class="request-card"><div style="display:flex;justify-content:space-between;align-items:center;flex-wrap:wrap;gap:12px;"><div><span class="badge-status badge-pending">PENDING</span> <strong>${req.itemName}</strong><br><small style="color:var(--text-secondary);">Requested by: ${req.recipientName} • Qty: ${req.quantityRequested} • ${req.requestDate}</small></div>
                <div style="display:flex;gap:6px;"><form action="${pageContext.request.contextPath}/admin/manage-inventory" method="post"><input type="hidden" name="action" value="approve"><input type="hidden" name="requestId" value="${req.requestId}"><button type="submit" class="btn btn-success btn-sm"><i class="fas fa-check"></i> Approve</button></form>
                <button class="btn btn-danger btn-sm" onclick="showRejectModal(${req.requestId})"><i class="fas fa-times"></i> Reject</button></div></div></div>
            </c:forEach></c:when><c:otherwise><p style="text-align:center;padding:40px;color:var(--text-tertiary);">No pending requests</p></c:otherwise></c:choose>
        </div></div>
    </div>

    <!-- Donations Tab -->
    <div id="donationsTab" class="tab-pane">
        <div class="card"><div class="card-header"><h3>Recent Donations</h3></div><div class="card-body"><div class="table-wrap"><table class="table"><thead><tr><th>ID</th><th>Donor</th><th>Item</th><th>Qty</th><th>Date</th><th>Status</th></tr></thead><tbody>
            <c:choose><c:when test="${not empty allDonations}"><c:forEach items="${allDonations}" var="d"><tr><td><strong>#${d.donationId}</strong></td><td>${d.donorName}</td><td>${d.itemName}</td><td>${d.quantity}</td><td>${d.donationDate}</td><td><span class="badge-status badge-received">${d.status}</span></td></tr></c:forEach></c:when><c:otherwise><tr><td colspan="6" style="text-align:center;padding:40px;color:var(--text-tertiary);">No donations recorded</td></tr></c:otherwise></c:choose>
        </tbody></table></div></div></div>
    </div>
</main>

<!-- Add Item Modal -->
<div id="addItemModal" class="modal-overlay"><div class="modal-box">
    <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:20px;"><h3 style="margin:0;">Add New Item</h3><button onclick="closeModal('addItemModal')" style="background:none;border:none;font-size:1.5rem;cursor:pointer;color:var(--text-secondary);">&times;</button></div>
    <form action="${pageContext.request.contextPath}/admin/manage-inventory" method="post"><input type="hidden" name="action" value="add">
        <div class="form-grid">
            <div class="form-group" style="grid-column:1/-1;"><label class="form-label">Item Name *</label><input type="text" name="itemName" class="form-input" required></div>
            <div class="form-group"><label class="form-label">Category *</label><select name="categoryId" class="form-select" required><option value="">Select</option><option value="1">Canned Goods</option><option value="2">Fresh Produce</option><option value="3">Grains & Pasta</option><option value="4">Dairy & Eggs</option><option value="5">Proteins</option><option value="6">Beverages</option><option value="7">Snacks</option></select></div>
            <div class="form-group"><label class="form-label">Quantity *</label><input type="number" name="quantity" class="form-input" min="0" required></div>
            <div class="form-group"><label class="form-label">Unit *</label><select name="unit" class="form-select" required><option value="cans">Cans</option><option value="packs">Packs</option><option value="lbs">Pounds</option><option value="kg">Kilograms</option><option value="boxes">Boxes</option><option value="pieces">Pieces</option></select></div>
            <div class="form-group"><label class="form-label">Expiration *</label><input type="date" name="expirationDate" class="form-input" required></div>
        </div>
        <button type="submit" class="btn btn-primary" style="width:100%;margin-top:16px;padding:12px;"><i class="fas fa-plus-circle"></i> Add Item</button>
    </form>
</div></div>

<!-- Edit Item Modal -->
<div id="editItemModal" class="modal-overlay"><div class="modal-box">
    <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:20px;"><h3 style="margin:0;">Edit Item</h3><button onclick="closeModal('editItemModal')" style="background:none;border:none;font-size:1.5rem;cursor:pointer;color:var(--text-secondary);">&times;</button></div>
    <form action="${pageContext.request.contextPath}/admin/manage-inventory" method="post"><input type="hidden" name="action" value="update"><input type="hidden" name="itemId" id="editItemId">
        <div class="form-grid">
            <div class="form-group" style="grid-column:1/-1;"><label class="form-label">Item Name *</label><input type="text" name="itemName" id="editItemName" class="form-input" required></div>
            <div class="form-group"><label class="form-label">Category *</label><select name="categoryId" id="editCategoryId" class="form-select" required><option value="1">Canned Goods</option><option value="2">Fresh Produce</option><option value="3">Grains & Pasta</option><option value="4">Dairy & Eggs</option><option value="5">Proteins</option><option value="6">Beverages</option><option value="7">Snacks</option></select></div>
            <div class="form-group"><label class="form-label">Quantity *</label><input type="number" name="quantity" id="editQuantity" class="form-input" min="0" required></div>
            <div class="form-group"><label class="form-label">Unit *</label><select name="unit" id="editUnit" class="form-select" required><option value="cans">Cans</option><option value="packs">Packs</option><option value="lbs">Pounds</option><option value="kg">Kilograms</option><option value="boxes">Boxes</option><option value="pieces">Pieces</option></select></div>
            <div class="form-group"><label class="form-label">Expiration *</label><input type="date" name="expirationDate" id="editExpDate" class="form-input" required></div>
        </div>
        <button type="submit" class="btn btn-primary" style="width:100%;margin-top:16px;padding:12px;"><i class="fas fa-save"></i> Update Item</button>
    </form>
</div></div>

<!-- Reject Modal -->
<div id="rejectModal" class="modal-overlay"><div class="modal-box">
    <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:20px;"><h3 style="margin:0;">Reject Request</h3><button onclick="closeModal('rejectModal')" style="background:none;border:none;font-size:1.5rem;cursor:pointer;color:var(--text-secondary);">&times;</button></div>
    <form action="${pageContext.request.contextPath}/admin/manage-inventory" method="post"><input type="hidden" name="action" value="reject"><input type="hidden" name="requestId" id="rejectRequestId">
        <div class="form-group"><label class="form-label">Reason *</label><textarea name="reason" class="form-textarea" required placeholder="Why is this request being rejected?"></textarea></div>
        <button type="submit" class="btn btn-danger" style="width:100%;padding:12px;">Confirm Rejection</button>
    </form>
</div></div>

<script>
function switchTab(tabId,btn){document.querySelectorAll('.tab-pane').forEach(p=>p.classList.remove('active'));document.querySelectorAll('.tab-btn').forEach(b=>b.classList.remove('active'));document.getElementById(tabId).classList.add('active');btn.classList.add('active');}
function openModal(id){document.getElementById(id).classList.add('show');}
function closeModal(id){document.getElementById(id).classList.remove('show');}
function editItem(id,name,cat,qty,unit,exp){document.getElementById('editItemId').value=id;document.getElementById('editItemName').value=name;document.getElementById('editCategoryId').value=cat;document.getElementById('editQuantity').value=qty;document.getElementById('editUnit').value=unit;document.getElementById('editExpDate').value=exp;openModal('editItemModal');}
function showRejectModal(requestId){document.getElementById('rejectRequestId').value=requestId;openModal('rejectModal');}
document.querySelectorAll('.modal-overlay').forEach(o=>{o.addEventListener('click',function(e){if(e.target===this)closeModal(this.id);});});
</script>
</body>
</html>