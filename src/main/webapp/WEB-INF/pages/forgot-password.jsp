<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Forgot Password - Squatter Platter</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700&family=DM+Serif+Display&display=swap" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Plus Jakarta Sans', sans-serif;
            background: #f8faf9; min-height: 100vh;
            display: flex; align-items: center; justify-content: center; padding: 24px;
        }
        .card {
            background: white; border-radius: 20px; padding: 48px;
            max-width: 480px; width: 100%;
            box-shadow: 0 12px 40px rgba(0,0,0,0.08);
        }
        .card h2 {
            font-family: 'DM Serif Display', serif; font-size: 1.6rem;
            color: #1a1a1a; margin-bottom: 8px; text-align: center;
        }
        .card p { color: #5c6b63; text-align: center; margin-bottom: 28px; font-size: 0.95rem; }
        .form-group { margin-bottom: 18px; }
        .form-label { display: block; font-weight: 600; font-size: 0.85rem; color: #1a1a1a; margin-bottom: 6px; }
        .form-input {
            width: 100%; padding: 13px 16px; border: 2px solid #e8edeb; border-radius: 10px;
            font-size: 0.95rem; font-family: 'Plus Jakarta Sans', sans-serif;
            transition: all 0.25s;
        }
        .form-input:focus { outline: none; border-color: #2d6a4f; box-shadow: 0 0 0 4px rgba(45,106,79,0.08); }
        .btn {
            width: 100%; padding: 15px; background: #2d6a4f; color: white; border: none;
            border-radius: 10px; font-weight: 600; font-size: 0.95rem; cursor: pointer;
            transition: all 0.25s; font-family: 'Plus Jakarta Sans', sans-serif;
        }
        .btn:hover { background: #1b4332; transform: translateY(-1px); }
        .alert { padding: 14px 16px; border-radius: 10px; margin-bottom: 20px; font-size: 0.87rem; display: flex; align-items: center; gap: 10px; }
        .alert-error { background: #fef2f2; color: #991b1b; border: 1px solid #fecaca; }
        .alert-success { background: #f0fdf4; color: #166534; border: 1px solid #bbf7d0; }
        .reset-link-box { background: #fefce8; border: 1px solid #fef08a; border-radius: 10px; padding: 16px; margin-bottom: 20px; word-break: break-all; }
        .reset-link-box strong { font-size: 0.8rem; color: #854d0e; }
        .reset-link-box a { font-size: 0.8rem; color: #2d6a4f; }
        .back-link { text-align: center; margin-top: 20px; }
        .back-link a { color: #5c6b63; text-decoration: none; font-size: 0.9rem; }
        .back-link a:hover { color: #2d6a4f; }
    </style>
</head>
<body>

<div class="card">
    <h2>Forgot Your Password?</h2>
    <p>Enter your email address and we'll send you a link to reset your password.</p>
    
    <c:if test="${not empty error}">
        <div class="alert alert-error">✗ ${error}</div>
    </c:if>
    <c:if test="${not empty success}">
        <div class="alert alert-success">✓ ${success}</div>
    </c:if>
    
    <c:if test="${not empty resetLink}">
        <div class="reset-link-box">
            <strong>🔗 Password Reset Link (Click to reset):</strong><br>
            <a href="${resetLink}">${resetLink}</a>
        </div>
    </c:if>
    
    <form action="${pageContext.request.contextPath}/password-reset" method="post">
        <input type="hidden" name="action" value="forgot">
        <div class="form-group">
            <label class="form-label" for="email">Email Address</label>
            <input type="email" class="form-input" id="email" name="email" 
                   placeholder="your@email.com" required>
        </div>
        <button type="submit" class="btn">Send Reset Link</button>
    </form>
    
    <div class="back-link">
        <a href="${pageContext.request.contextPath}/auth">← Back to Sign In</a>
    </div>
</div>

</body>
</html>