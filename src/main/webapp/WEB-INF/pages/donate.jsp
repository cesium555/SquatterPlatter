<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Donate Food - Squatter Platter</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&family=DM+Serif+Display&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #2d6a4f; --primary-dark: #1b4332; --accent: #52b788;
            --surface: #ffffff; --surface-alt: #f8faf9; --surface-dark: #0f1a14;
            --text-primary: #1a1a1a; --text-secondary: #5c6b63; --border: #e8edeb;
            --radius-md: 12px; --radius-lg: 20px; --sidebar-width: 260px;
            --transition: 0.25s; --shadow-md: 0 4px 16px rgba(0,0,0,0.08);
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
        .sidebar-divider { border-top: 1px solid rgba(255,255,255,0.06); margin: 8px 12px; padding-top: 8px; }
        .sidebar-divider small { color: rgba(255,255,255,0.25); font-size: 0.6rem; text-transform: uppercase; letter-spacing: 2.5px; padding: 0 16px; font-weight: 700; }
        .sidebar-footer { padding: 16px 24px; border-top: 1px solid rgba(255,255,255,0.08); display: flex; align-items: center; gap: 12px; }
        .sidebar-footer .user-avatar { width: 36px; height: 36px; border-radius: 50%; background: var(--primary); display: flex; align-items: center; justify-content: center; font-weight: 700; font-size: 0.8rem; color: white; }
        .sidebar-footer .user-name { color: white; font-size: 0.85rem; font-weight: 500; }
        .sidebar-footer .user-role { color: rgba(255,255,255,0.4); font-size: 0.7rem; }
        .sidebar-footer .btn-logout { color: rgba(255,255,255,0.4); margin-left: auto; text-decoration: none; font-size: 1rem; }
        .sidebar-footer .btn-logout:hover { color: #dc2626; }

        .main-content { margin-left: var(--sidebar-width); padding: 32px 36px; flex: 1; }
        .page-header { margin-bottom: 24px; }
        .page-header h1 { font-family: 'DM Serif Display', serif; font-size: 2rem; margin: 0 0 4px; }

        .card { background: var(--surface); border: 1px solid var(--border); border-radius: var(--radius-lg); overflow: hidden; }
        .card-header { padding: 18px 24px; border-bottom: 1px solid var(--border); }
        .card-header h3 { font-weight: 700; font-size: 0.95rem; margin: 0; }
        .card-body { padding: 24px; }

        .form-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; }
        .form-group { margin-bottom: 18px; }
        .form-label { display: block; font-weight: 600; font-size: 0.85rem; margin-bottom: 6px; }
        .form-input, .form-select { width: 100%; padding: 12px 16px; border: 1.5px solid var(--border); border-radius: 10px; font-size: 0.9rem; font-family: 'Plus Jakarta Sans', sans-serif; }
        .form-input:focus, .form-select:focus { outline: none; border-color: var(--primary); box-shadow: 0 0 0 3px rgba(45,106,79,0.08); }

        .btn { padding: 14px 28px; border-radius: 100px; font-weight: 600; font-size: 0.95rem; border: none; cursor: pointer; font-family: 'Plus Jakarta Sans', sans-serif; transition: all var(--transition); }
        .btn-primary { background: var(--primary); color: white; width: 100%; }
        .btn-primary:hover { background: var(--primary-dark); transform: translateY(-1px); }

        @media (max-width: 768px) { .sidebar { width: 100%; height: auto; position: relative; } .main-content { margin-left: 0; padding: 20px; } .form-grid { grid-template-columns: 1fr; } }
    </style>
</head>
<body>

<nav class="sidebar">
    <div class="sidebar-brand">Squatter<span>Platter</span></div>
    <ul class="sidebar-nav">
        <li><a href="${pageContext.request.contextPath}/dashboard"><i class="fas fa-home"></i> Dashboard</a></li>
        <li><a href="${pageContext.request.contextPath}/inventory"><i class="fas fa-box"></i> Inventory</a></li>
        <li><a href="${pageContext.request.contextPath}/donate" class="active"><i class="fas fa-hand-holding-heart"></i> Donate Food</a></li>
    </ul>
    <div class="sidebar-footer">
        <div class="user-avatar"><%= session.getAttribute("user") != null ? ((com.squatterplatter.model.User)session.getAttribute("user")).getFullName().substring(0,1).toUpperCase() : "U" %></div>
        <div><div class="user-name">${sessionScope.user.fullName}</div><div class="user-role">${sessionScope.userRole}</div></div>
        <a href="${pageContext.request.contextPath}/logout" class="btn-logout"><i class="fas fa-sign-out-alt"></i></a>
    </div>
</nav>

<main class="main-content">
    <div class="page-header"><h1>Donate Food</h1><p style="color:var(--text-secondary);">Your generosity helps feed families across Nepal.</p></div>

    <c:if test="${not empty success}"><div style="background:#f0fdf4;color:#166534;padding:14px 18px;border-radius:10px;margin-bottom:20px;border:1px solid #bbf7d0;">✓ ${success}</div></c:if>
    <c:if test="${not empty error}"><div style="background:#fef2f2;color:#991b1b;padding:14px 18px;border-radius:10px;margin-bottom:20px;border:1px solid #fecaca;">✗ ${error}</div></c:if>

    <div class="card">
        <div class="card-header"><h3>Donation Details</h3></div>
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/donate" method="post">
                <div class="form-grid">
                    <div class="form-group" style="grid-column:1/-1;">
                        <label class="form-label">Item Name *</label>
                        <input type="text" name="itemName" class="form-input" required placeholder="e.g., Canned Soup, Basmati Rice, Fresh Apples">
                    </div>
                    <div class="form-group">
                        <label class="form-label">Category *</label>
                        <select name="categoryId" class="form-select" required>
                            <option value="">Select Category</option>
                            <option value="1">Canned Goods</option>
                            <option value="2">Fresh Produce</option>
                            <option value="3">Grains & Pasta</option>
                            <option value="4">Dairy & Eggs</option>
                            <option value="5">Proteins</option>
                            <option value="6">Beverages</option>
                            <option value="7">Snacks</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Quantity *</label>
                        <input type="number" name="quantity" class="form-input" min="1" value="1" required>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Unit *</label>
                        <select name="unit" class="form-select" required>
                            <option value="cans">Cans</option>
                            <option value="packs">Packs</option>
                            <option value="lbs">Pounds (lbs)</option>
                            <option value="kg">Kilograms (kg)</option>
                            <option value="boxes">Boxes</option>
                            <option value="bottles">Bottles</option>
                            <option value="pieces">Pieces</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Expiration Date *</label>
                        <input type="date" name="expirationDate" class="form-input" required>
                    </div>
                </div>
                <button type="submit" class="btn btn-primary"><i class="fas fa-hand-holding-heart me-2"></i> Submit Donation</button>
            </form>
        </div>
    </div>
</main>
</body>
</html>