<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${not empty errorTitle ? errorTitle : 'Error'} - Squatter Platter</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&family=DM+Serif+Display&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #2d6a4f;
            --primary-dark: #1b4332;
            --accent: #52b788;
            --surface-dark: #0f1a14;
            --text-primary: #1a1a1a;
            --text-secondary: #5c6b63;
        }
        
        * { margin: 0; padding: 0; box-sizing: border-box; }
        
        body {
            font-family: 'Plus Jakarta Sans', sans-serif;
            background: #f8faf9;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 24px;
        }
        
        .error-container {
            text-align: center;
            max-width: 550px;
            background: white;
            border-radius: 20px;
            padding: 60px 48px;
            box-shadow: 0 12px 40px rgba(0,0,0,0.08);
        }
        
        .error-code {
            font-family: 'DM Serif Display', serif;
            font-size: 6rem;
            font-weight: 400;
            color: var(--primary);
            line-height: 1;
            margin-bottom: 8px;
        }
        
        .error-icon {
            font-size: 3rem;
            color: var(--accent);
            margin-bottom: 24px;
            opacity: 0.8;
        }
        
        .error-title {
            font-family: 'DM Serif Display', serif;
            font-size: 1.8rem;
            font-weight: 400;
            color: var(--text-primary);
            margin-bottom: 12px;
        }
        
        .error-message {
            color: var(--text-secondary);
            font-size: 1rem;
            line-height: 1.7;
            margin-bottom: 8px;
        }
        
        .error-suggestion {
            color: #8a9a91;
            font-size: 0.9rem;
            margin-bottom: 32px;
        }
        
        .btn-back {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            background: var(--primary);
            color: white;
            padding: 14px 28px;
            border-radius: 100px;
            font-weight: 600;
            font-size: 0.95rem;
            text-decoration: none;
            transition: all 0.25s;
        }
        
        .btn-back:hover {
            background: var(--primary-dark);
            transform: translateY(-2px);
            color: white;
            box-shadow: 0 6px 20px rgba(45,106,79,0.3);
        }
        
        .btn-home {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            background: transparent;
            color: var(--text-secondary);
            padding: 14px 28px;
            border-radius: 100px;
            font-weight: 600;
            font-size: 0.95rem;
            text-decoration: none;
            border: 1.5px solid #e8edeb;
            transition: all 0.25s;
            margin-left: 12px;
        }
        
        .btn-home:hover {
            border-color: var(--primary);
            color: var(--primary);
        }
    </style>
</head>
<body>

    <div class="error-container">
        <div class="error-code">${not empty errorCode ? errorCode : '404'}</div>
        <div class="error-icon">
            <c:choose>
                <c:when test="${errorCode == '403'}">
                    <i class="fas fa-lock"></i>
                </c:when>
                <c:when test="${errorCode == '404'}">
                    <i class="fas fa-search"></i>
                </c:when>
                <c:when test="${errorCode == '500'}">
                    <i class="fas fa-exclamation-triangle"></i>
                </c:when>
                <c:otherwise>
                    <i class="fas fa-exclamation-circle"></i>
                </c:otherwise>
            </c:choose>
        </div>
        
        <h2 class="error-title">${not empty errorTitle ? errorTitle : 'Page Not Found'}</h2>
        
        <p class="error-message">
            ${not empty errorMessage ? errorMessage : 'The page you are looking for does not exist or has been moved.'}
        </p>
        
        <p class="error-suggestion">
            ${not empty errorSuggestion ? errorSuggestion : 'Please check the URL or navigate back to the home page.'}
        </p>
        
        <div>
            <a href="${not empty returnUrl ? returnUrl : pageContext.request.contextPath + '/dashboard'}" class="btn-back">
                <i class="fas fa-arrow-left"></i>
                Go to Dashboard
            </a>
            <a href="${pageContext.request.contextPath}/home" class="btn-home">
                <i class="fas fa-home"></i>
                Home
            </a>
        </div>
    </div>

</body>
</html>