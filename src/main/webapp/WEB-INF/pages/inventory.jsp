<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Available Inventory - Squatter Platter</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&family=DM+Serif+Display&display=swap" rel="stylesheet">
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
        body { font-family: 'Plus Jakarta Sans', sans-serif; background: #f5f7f5; color: var(--text-primary); display: flex; min-height: 100vh; -webkit-font-smoothing: antialiased; }

        /* Sidebar */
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
        .sidebar-divider { border-top: 1px solid rgba(255,255,255,0.06); margin: 8px 12px; padding-top: 8px; }
        .sidebar-divider small { color: rgba(255,255,255,0.25); font-size: 0.6rem; text-transform: uppercase; letter-spacing: 2.5px; padding: 0 16px; font-weight: 700; }
        .sidebar-footer { padding: 16px 24px; border-top: 1px solid rgba(255,255,255,0.08); display: flex; align-items: center; gap: 12px; }
        .sidebar-footer .user-avatar { width: 36px; height: 36px; border-radius: 50%; background: var(--primary); display: flex; align-items: center; justify-content: center; font-weight: 700; font-size: 0.8rem; color: white; }
        .sidebar-footer .user-name { color: white; font-size: 0.85rem; font-weight: 500; }
        .sidebar-footer .user-role { color: rgba(255,255,255,0.4); font-size: 0.7rem; }
        .sidebar-footer .btn-logout { color: rgba(255,255,255,0.4); margin-left: auto; text-decoration: none; font-size: 1rem; }
        .sidebar-footer .btn-logout:hover { color: var(--danger); }

        /* Main Content */
        .main-content { margin-left: var(--sidebar-width); padding: 32px 36px; flex: 1; }
        .page-header { margin-bottom: 24px; }
        .page-header h1 { font-family: 'DM Serif Display', serif; font-size: 2rem; margin: 0 0 4px; }
        .page-header p { color: var(--text-secondary); font-size: 0.9rem; margin: 0; }

        /* Search & Filter Bar */
        .filter-bar {
            background: var(--surface); border: 1px solid var(--border); border-radius: var(--radius-lg);
            padding: 20px 24px; margin-bottom: 24px; display: flex; gap: 16px; flex-wrap: wrap; align-items: center;
        }
        .search-box { position: relative; flex: 1; min-width: 250px; }
        .search-box input { width: 100%; padding: 11px 16px 11px 42px; border: 1.5px solid var(--border); border-radius: 100px; font-size: 0.9rem; font-family: 'Plus Jakarta Sans', sans-serif; }
        .search-box i { position: absolute; left: 16px; top: 50%; transform: translateY(-50%); color: var(--text-tertiary); }
        .filter-select { padding: 11px 16px; border: 1.5px solid var(--border); border-radius: 100px; font-size: 0.9rem; font-family: 'Plus Jakarta Sans', sans-serif; min-width: 180px; }
        .search-box input:focus, .filter-select:focus { outline: none; border-color: var(--primary); }

        /* Category Pills */
        .category-pills { display: flex; gap: 8px; flex-wrap: wrap; margin-bottom: 24px; }
        .category-pill { padding: 8px 18px; border-radius: 100px; border: 1.5px solid var(--border); background: var(--surface); font-size: 0.83rem; font-weight: 500; color: var(--text-secondary); cursor: pointer; transition: all var(--transition); }
        .category-pill:hover, .category-pill.active { background: var(--primary); color: white; border-color: var(--primary); }

        /* Inventory Grid */
        .inventory-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(300px, 1fr)); gap: 20px; }
        .inventory-card {
            background: var(--surface); border: 1px solid var(--border); border-radius: var(--radius-lg);
            padding: 24px; transition: all var(--transition); position: relative; overflow: hidden;
        }
        .inventory-card:hover { box-shadow: var(--shadow-md); transform: translateY(-3px); border-color: transparent; }
        .inventory-card .item-status-line { position: absolute; top: 0; left: 0; width: 4px; height: 100%; }
        .item-status-line.available { background: #16a34a; }
        .item-status-line.low { background: #d97706; }
        .item-status-line.expired { background: #dc2626; }
        .inventory-card .item-icon { font-size: 2rem; color: var(--primary); margin-bottom: 12px; opacity: 0.6; }
        .inventory-card h4 { font-weight: 700; font-size: 1.05rem; margin: 0 0 4px; }
        .inventory-card .item-category { color: var(--primary); font-size: 0.8rem; font-weight: 600; margin-bottom: 12px; }
        .inventory-meta { display: flex; justify-content: space-between; align-items: flex-end; }
        .inventory-meta .qty { font-family: 'DM Serif Display', serif; font-size: 2rem; color: var(--text-primary); line-height: 1; }
        .inventory-meta .qty-label { font-size: 0.78rem; color: var(--text-tertiary); }
        .badge-status { padding: 4px 12px; border-radius: 100px; font-size: 0.72rem; font-weight: 600; }
        .badge-available { background: #dcfce7; color: #166534; }
        .badge-low { background: #fef3c7; color: #92400e; }
        .badge-expired { background: #fee2e2; color: #991b1b; }
        .btn-request { width: 100%; margin-top: 16px; padding: 10px; background: var(--primary); color: white; border: none; border-radius: 100px; font-weight: 600; font-size: 0.85rem; cursor: pointer; transition: all var(--transition); text-decoration: none; display: block; text-align: center; }
        .btn-request:hover { background: var(--primary-dark); transform: translateY(-1px); }

        /* Empty State */
        .empty-state { text-align: center; padding: 60px 20px; background: var(--surface); border-radius: var(--radius-lg); border: 1px solid var(--border); }
        .empty-state i { font-size: 4rem; color: #d1d5db; margin-bottom: 16px; }
        .empty-state h4 { color: var(--text-primary); margin-bottom: 8px; }
        .empty-state p { color: var(--text-tertiary); }

        @media (max-width: 768px) {
            .sidebar { width: 100%; height: auto; position: relative; }
            .main-content { margin-left: 0; padding: 20px; }
            .inventory-grid { grid-template-columns: 1fr; }
            .filter-bar { flex-direction: column; }
        }
    </style>
</head>
<body>

<!-- ========== SIDEBAR ========== -->
<nav class="sidebar">
    <div class="sidebar-brand">Squatter<span>Platter</span></div>
    <ul class="sidebar-nav">
        <li><a href="${pageContext.request.contextPath}/dashboard"><i class="fas fa-home"></i> Dashboard</a></li>
        <li><a href="${pageContext.request.contextPath}/inventory" class="active"><i class="fas fa-box"></i> Inventory Search</a></li>
        
        <c:if test="${sessionScope.userRole == 'DONOR'}">
            <li><a href="${pageContext.request.contextPath}/donate"><i class="fas fa-hand-holding-heart"></i> Donate Food</a></li>
        </c:if>
        <c:if test="${sessionScope.userRole == 'RECIPIENT'}">
            <li><a href="${pageContext.request.contextPath}/request"><i class="fas fa-clipboard-list"></i> Request Food</a></li>
        </c:if>
        
        <c:if test="${sessionScope.userRole == 'ADMIN' || sessionScope.userRole == 'STAFF'}">
            <li class="sidebar-divider"><small>Admin</small></li>
            <li><a href="${pageContext.request.contextPath}/admin/dashboard"><i class="fas fa-shield-alt"></i> Admin Panel</a></li>
        </c:if>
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
        <h1>Available Inventory</h1>
        <p>Browse available food items across all branches in Nepal.</p>
    </div>

    <!-- Messages -->
    <c:if test="${not empty success}">
        <div style="background:#f0fdf4;color:#166534;padding:14px 18px;border-radius:10px;margin-bottom:20px;border:1px solid #bbf7d0;">✓ ${success}</div>
    </c:if>
    <c:if test="${not empty error}">
        <div style="background:#fef2f2;color:#991b1b;padding:14px 18px;border-radius:10px;margin-bottom:20px;border:1px solid #fecaca;">✗ ${error}</div>
    </c:if>

    <!-- Search & Filter Bar -->
    <div class="filter-bar">
        <div class="search-box">
            <i class="fas fa-search"></i>
            <input type="text" id="searchInput" placeholder="Search by item name or category..." onkeyup="filterItems()">
        </div>
        <select class="filter-select" id="statusFilter" onchange="filterItems()">
            <option value="all">All Status</option>
            <option value="AVAILABLE">Available</option>
            <option value="LOW_STOCK">Low Stock</option>
            <option value="EXPIRED">Expired</option>
        </select>
    </div>

    <!-- Category Pills -->
    <div class="category-pills">
        <button class="category-pill active" onclick="filterByCategory('all', this)">All Items</button>
        <button class="category-pill" onclick="filterByCategory('1', this)">Canned Goods</button>
        <button class="category-pill" onclick="filterByCategory('2', this)">Fresh Produce</button>
        <button class="category-pill" onclick="filterByCategory('3', this)">Grains & Pasta</button>
        <button class="category-pill" onclick="filterByCategory('4', this)">Dairy & Eggs</button>
        <button class="category-pill" onclick="filterByCategory('5', this)">Proteins</button>
        <button class="category-pill" onclick="filterByCategory('6', this)">Beverages</button>
        <button class="category-pill" onclick="filterByCategory('7', this)">Snacks</button>
    </div>

    <!-- Inventory Grid -->
    <div class="inventory-grid" id="inventoryGrid">
        <c:choose>
            <c:when test="${not empty inventoryItems}">
                <c:forEach items="${inventoryItems}" var="item">
                    <div class="inventory-card" data-category="${item.categoryId}" data-status="${item.status}">
                        <div class="item-status-line ${item.status == 'AVAILABLE' ? 'available' : item.status == 'LOW_STOCK' ? 'low' : 'expired'}"></div>
                        <div class="item-icon"><i class="fas fa-box-open"></i></div>
                        <h4>${item.itemName}</h4>
                        <div class="item-category">${item.categoryName}</div>
                        
                        <span class="badge-status ${item.status == 'AVAILABLE' ? 'badge-available' : item.status == 'LOW_STOCK' ? 'badge-low' : 'badge-expired'}">
                            ${item.status == 'AVAILABLE' ? 'Available' : item.status == 'LOW_STOCK' ? 'Low Stock' : 'Expired'}
                        </span>
                        
                        <div class="inventory-meta" style="margin-top:16px;">
                            <div>
                                <div class="qty">${item.quantity}</div>
                                <div class="qty-label">${item.unit} in stock</div>
                            </div>
                            <div style="text-align:right;">
                                <div style="font-size:0.78rem;color:var(--text-tertiary);">Expires</div>
                                <div style="font-weight:600;font-size:0.9rem;">${item.expirationDate}</div>
                            </div>
                        </div>
                        
                        <c:if test="${sessionScope.userRole == 'RECIPIENT' && item.status != 'EXPIRED'}">
                            <a href="${pageContext.request.contextPath}/request?itemId=${item.itemId}" class="btn-request">
                                <i class="fas fa-hand-holding-heart me-2"></i> Request This Item
                            </a>
                        </c:if>
                    </div>
                </c:forEach>
            </c:when>
            <c:otherwise>
                <div class="empty-state" style="grid-column:1/-1;">
                    <i class="fas fa-box-open"></i>
                    <h4>No Items Found</h4>
                    <p>Try adjusting your search criteria or check back later for new inventory.</p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</main>

<script>
function filterItems() {
    const searchTerm = document.getElementById('searchInput').value.toLowerCase();
    const statusFilter = document.getElementById('statusFilter').value;
    document.querySelectorAll('.inventory-card').forEach(card => {
        const text = card.textContent.toLowerCase();
        const status = card.getAttribute('data-status');
        const matchesSearch = text.includes(searchTerm);
        const matchesStatus = statusFilter === 'all' || status === statusFilter;
        card.style.display = matchesSearch && matchesStatus ? '' : 'none';
    });
}
function filterByCategory(categoryId, button) {
    document.querySelectorAll('.category-pill').forEach(p => p.classList.remove('active'));
    button.classList.add('active');
    document.querySelectorAll('.inventory-card').forEach(card => {
        card.style.display = categoryId === 'all' || card.getAttribute('data-category') === categoryId ? '' : 'none';
    });
}
</script>
</body>
</html>