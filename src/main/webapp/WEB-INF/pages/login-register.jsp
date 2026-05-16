<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign In — Squatter Platter</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&family=DM+Serif+Display&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #2d6a4f;
            --primary-light: #40916c;
            --primary-dark: #1b4332;
            --accent: #52b788;
            --surface: #ffffff;
            --surface-alt: #f8faf9;
            --surface-dark: #0f1a14;
            --text-primary: #1a1a1a;
            --text-secondary: #5c6b63;
            --text-tertiary: #8a9a91;
            --text-inverse: #ffffff;
            --border: #e8edeb;
            --border-light: #f0f4f2;
            --red-50: #fef2f2;
            --red-500: #ef4444;
            --green-50: #f0fdf4;
            --shadow-sm: 0 1px 2px rgba(0,0,0,0.04);
            --shadow-md: 0 4px 12px rgba(0,0,0,0.06);
            --shadow-lg: 0 12px 40px rgba(0,0,0,0.08);
            --radius-sm: 8px;
            --radius-md: 12px;
            --radius-lg: 20px;
            --radius-xl: 28px;
            --transition: 0.25s cubic-bezier(0.4, 0, 0.2, 1);
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Plus Jakarta Sans', -apple-system, BlinkMacSystemFont, sans-serif;
            background: var(--surface-alt);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 24px;
            -webkit-font-smoothing: antialiased;
        }

        .auth-container {
            width: 100%;
            max-width: 1040px;
            min-height: 620px;
            display: flex;
            background: var(--surface);
            border-radius: var(--radius-xl);
            overflow: hidden;
            box-shadow: var(--shadow-lg);
        }

        /* ========== LEFT PANEL ========== */
        .auth-left {
            flex: 1;
            background: var(--surface-dark);
            position: relative;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 60px 48px;
            overflow: hidden;
            min-width: 380px;
        }

        .auth-left-bg {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            object-fit: cover;
            opacity: 0.35;
        }

        .auth-left-overlay {
            position: absolute;
            inset: 0;
            background: linear-gradient(160deg, rgba(15,26,20,0.95) 0%, rgba(15,26,20,0.85) 100%);
        }

        .auth-left-content {
            position: relative;
            z-index: 1;
            text-align: center;
            color: var(--text-inverse);
        }

        .auth-logo {
            font-family: 'DM Serif Display', serif;
            font-size: 2rem;
            font-weight: 400;
            margin-bottom: 28px;
            letter-spacing: -0.5px;
        }

        .auth-logo span { color: var(--accent); }

        .auth-left-content h2 {
            font-family: 'DM Serif Display', serif;
            font-size: 1.8rem;
            font-weight: 400;
            margin-bottom: 14px;
            line-height: 1.3;
            letter-spacing: -0.3px;
        }

        .auth-left-content p {
            color: rgba(255,255,255,0.65);
            line-height: 1.7;
            margin-bottom: 36px;
            font-size: 0.95rem;
        }

        .auth-features {
            text-align: left;
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .auth-features li {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 16px;
            color: rgba(255,255,255,0.75);
            font-size: 0.9rem;
        }

        .auth-features .feat-icon {
            width: 32px;
            height: 32px;
            background: rgba(82,183,136,0.18);
            border-radius: var(--radius-sm);
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--accent);
            font-size: 0.75rem;
            flex-shrink: 0;
        }

        /* ========== RIGHT PANEL ========== */
        .auth-right {
            flex: 1;
            padding: 48px 52px;
            display: flex;
            flex-direction: column;
            min-width: 440px;
            max-width: 540px;
            overflow-y: auto;
        }

        .auth-header {
            margin-bottom: 32px;
        }

        .auth-header h3 {
            font-family: 'DM Serif Display', serif;
            font-size: 1.6rem;
            font-weight: 400;
            color: var(--text-primary);
            margin-bottom: 6px;
            letter-spacing: -0.3px;
        }

        .auth-header p {
            color: var(--text-tertiary);
            font-size: 0.9rem;
            margin: 0;
        }

        /* Tabs */
        .auth-tabs {
            display: flex;
            background: var(--surface-alt);
            border-radius: var(--radius-md);
            padding: 4px;
            margin-bottom: 28px;
        }

        .auth-tab {
            flex: 1;
            padding: 11px 20px;
            text-align: center;
            border-radius: var(--radius-sm);
            border: none;
            background: transparent;
            font-weight: 600;
            font-size: 0.9rem;
            color: var(--text-tertiary);
            cursor: pointer;
            transition: all var(--transition);
            font-family: 'Plus Jakarta Sans', sans-serif;
        }

        .auth-tab.active {
            background: var(--surface);
            color: var(--text-primary);
            box-shadow: var(--shadow-sm);
        }

        .auth-tab:hover:not(.active) {
            color: var(--text-secondary);
        }

        /* Forms */
        .auth-form {
            display: none;
            flex: 1;
        }

        .auth-form.active {
            display: block;
        }

        .form-group {
            margin-bottom: 18px;
        }

        .form-label {
            display: block;
            font-weight: 600;
            font-size: 0.85rem;
            color: var(--text-primary);
            margin-bottom: 7px;
            letter-spacing: -0.1px;
        }

        .form-label .optional {
            color: var(--text-tertiary);
            font-weight: 400;
        }

        .form-input {
            width: 100%;
            padding: 13px 16px;
            border: 1.5px solid var(--border);
            border-radius: var(--radius-md);
            font-size: 0.95rem;
            font-family: 'Plus Jakarta Sans', sans-serif;
            transition: all var(--transition);
            background: var(--surface-alt);
            color: var(--text-primary);
        }

        .form-input:focus {
            outline: none;
            border-color: var(--primary);
            background: var(--surface);
            box-shadow: 0 0 0 4px rgba(45,106,79,0.08);
        }

        .form-input::placeholder {
            color: var(--text-tertiary);
        }

        .form-input.error {
            border-color: var(--red-500);
            background: var(--red-50);
        }

        .form-textarea {
            resize: vertical;
            min-height: 80px;
        }

        /* Role Selector */
        .role-selector {
            display: flex;
            gap: 12px;
            margin-bottom: 20px;
        }

        .role-card {
            flex: 1;
            padding: 18px 14px;
            border: 1.5px solid var(--border);
            border-radius: var(--radius-md);
            cursor: pointer;
            text-align: center;
            transition: all var(--transition);
            background: var(--surface);
        }

        .role-card:hover {
            border-color: var(--primary-light);
            background: var(--green-50);
        }

        .role-card.selected {
            border-color: var(--primary);
            background: var(--green-50);
            box-shadow: 0 0 0 4px rgba(45,106,79,0.08);
        }

        .role-icon {
            width: 44px;
            height: 44px;
            background: var(--surface-alt);
            border-radius: var(--radius-md);
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 10px;
            font-size: 1.1rem;
            color: var(--text-tertiary);
            transition: all var(--transition);
        }

        .role-card.selected .role-icon {
            background: var(--primary);
            color: var(--text-inverse);
        }

        .role-card h6 {
            font-weight: 600;
            color: var(--text-primary);
            margin-bottom: 2px;
            font-size: 0.85rem;
        }

        .role-card p {
            color: var(--text-tertiary);
            font-size: 0.78rem;
            margin: 0;
        }

        /* Button */
        .btn-submit {
            width: 100%;
            padding: 15px;
            background: var(--primary);
            color: var(--text-inverse);
            border: none;
            border-radius: var(--radius-md);
            font-weight: 600;
            font-size: 0.95rem;
            cursor: pointer;
            transition: all var(--transition);
            font-family: 'Plus Jakarta Sans', sans-serif;
            letter-spacing: -0.2px;
            margin-top: 4px;
        }

        .btn-submit:hover {
            background: var(--primary-dark);
            transform: translateY(-1px);
            box-shadow: 0 6px 20px rgba(45,106,79,0.3);
        }

        .btn-submit:active {
            transform: translateY(0);
        }

        /* Alert */
        .alert {
            padding: 13px 16px;
            border-radius: var(--radius-md);
            margin-bottom: 20px;
            font-size: 0.87rem;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 10px;
            border: none;
        }

        .alert-error {
            background: #fef2f2;
            color: #991b1b;
            border: 1px solid #fecaca;
        }

        .alert-success {
            background: #f0fdf4;
            color: #166534;
            border: 1px solid #bbf7d0;
        }

        /* Footer text */
        .form-footer {
            text-align: center;
            margin-top: 18px;
            font-size: 0.87rem;
            color: var(--text-tertiary);
        }

        .form-footer a {
            color: var(--primary);
            font-weight: 600;
            text-decoration: none;
        }

        .form-footer a:hover {
            text-decoration: underline;
        }

        .back-link {
            display: inline-flex;
            align-items: center;
            gap: 7px;
            color: var(--text-tertiary);
            text-decoration: none;
            font-size: 0.85rem;
            margin-top: auto;
            padding-top: 20px;
            transition: color var(--transition);
        }

        .back-link:hover {
            color: var(--text-primary);
        }

        /* ========== RESPONSIVE ========== */
        @media (max-width: 991px) {
            .auth-container {
                flex-direction: column;
                max-width: 480px;
            }

            .auth-left {
                min-width: 100%;
                padding: 40px 30px;
            }

            .auth-left-content h2 {
                font-size: 1.4rem;
            }

            .auth-features {
                display: none;
            }

            .auth-right {
                min-width: 100%;
                padding: 36px 28px;
            }
        }

        @media (max-width: 576px) {
            body {
                padding: 0;
                align-items: flex-start;
            }

            .auth-container {
                border-radius: 0;
                min-height: 100vh;
            }

            .auth-right {
                padding: 28px 20px;
            }

            .role-selector {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>

    <div class="auth-container">
        <!-- ========== LEFT PANEL ========== -->
        <div class="auth-left">
            <img src="https://live.staticflickr.com/65535/8985907866_cab1a5fbd3_b.jpg" 
                 alt="Food distribution in Nepal" 
                 class="auth-left-bg">
            <div class="auth-left-overlay"></div>

            <div class="auth-left-content">
                <div class="auth-logo">Squatter<span>Platter</span></div>

                <h2>Welcome to the<br>Community</h2>
                <p>
                    Join volunteers and donors across Nepal working together 
                    to eliminate hunger in our communities.
                </p>

                <ul class="auth-features">
                    <li>
                        <span class="feat-icon"><i class="fas fa-check"></i></span>
                        Real-time inventory tracking
                    </li>
                    <li>
                        <span class="feat-icon"><i class="fas fa-check"></i></span>
                        Direct donor-to-recipient connection
                    </li>
                    <li>
                        <span class="feat-icon"><i class="fas fa-check"></i></span>
                        Secure and transparent platform
                    </li>
                    <li>
                        <span class="feat-icon"><i class="fas fa-check"></i></span>
                        Track your community impact
                    </li>
                </ul>
            </div>
        </div>

        <!-- ========== RIGHT PANEL ========== -->
        <div class="auth-right">
            <div class="auth-header">
                <h3>Get Started</h3>
                <p>Sign in to your account or create a new one</p>
            </div>

            <!-- Tabs -->
            <div class="auth-tabs">
                <button class="auth-tab ${activeTab != 'register' ? 'active' : ''}" 
                        onclick="switchTab('login')" id="loginTabBtn">
                    Sign In
                </button>
                <button class="auth-tab ${activeTab == 'register' ? 'active' : ''}" 
                        onclick="switchTab('register')" id="registerTabBtn">
                    Create Account
                </button>
            </div>

            <!-- Error Message -->
            <c:if test="${not empty error}">
                <div class="alert alert-error">
                    <i class="fas fa-exclamation-circle"></i>
                    ${error}
                </div>
            </c:if>

            <!-- Success Message -->
            <c:if test="${not empty success}">
                <div class="alert alert-success">
                    <i class="fas fa-check-circle"></i>
                    ${success}
                </div>
            </c:if>

			<!-- ========== LOGIN FORM ========== -->
			<form id="loginForm" class="auth-form ${activeTab != 'register' ? 'active' : ''}" 
			      action="${pageContext.request.contextPath}/auth" method="post" autocomplete="off">
			    
			    <input type="hidden" name="action" value="login">
			
			    <div class="form-group">
			        <label class="form-label" for="loginUsername">Username</label>
			        <input type="text" class="form-input" id="loginUsername" name="username" 
			               placeholder="Enter your username" required autocomplete="username">
			    </div>
			
			    <div class="form-group">
			        <label class="form-label" for="loginPassword">Password</label>
			        <input type="password" class="form-input" id="loginPassword" name="password" 
			               placeholder="Enter your password" required autocomplete="current-password">
			    </div>
			
			    <!-- Forgot Password Link -->
			    <div style="text-align: right; margin-bottom: 16px;">
			        <a href="${pageContext.request.contextPath}/password-reset" 
			           style="color: #6b7280; font-size: 0.85rem; text-decoration: none; font-weight: 500;"
			           onmouseover="this.style.color='#2d6a4f'" 
			           onmouseout="this.style.color='#6b7280'">
			            Forgot your password?
			        </a>
			    </div>
			
			    <button type="submit" class="btn-submit">
			        <i class="fas fa-sign-in-alt me-2"></i>
			        Sign In to Your Account
			    </button>
			
			    <p class="form-footer">
			        Don't have an account? 
			        <a href="javascript:void(0)" onclick="switchTab('register')">Create one here</a>
			    </p>
			</form>
            <!-- ========== REGISTER FORM ========== -->
            <form id="registerForm" class="auth-form ${activeTab == 'register' ? 'active' : ''}" 
                  action="${pageContext.request.contextPath}/auth" method="post">
                <input type="hidden" name="action" value="register">

                <div class="form-group">
                    <label class="form-label" for="regUsername">Username</label>
                    <input type="text" class="form-input" id="regUsername" name="username" 
                           placeholder="Choose a username" required>
                </div>

                <div class="form-group">
                    <label class="form-label" for="regEmail">Email Address</label>
                    <input type="email" class="form-input" id="regEmail" name="email" 
                           placeholder="your@email.com" required>
                </div>

                <div class="form-group">
                    <label class="form-label" for="regFullName">Full Name</label>
                    <input type="text" class="form-input" id="regFullName" name="fullName" 
                           placeholder="Enter your full name" required>
                </div>

                <div class="form-group">
                    <label class="form-label" for="regPassword">Password</label>
                    <input type="password" class="form-input" id="regPassword" name="password" 
                           placeholder="Create a strong password" required>
                </div>

                <div class="form-group">
                    <label class="form-label" for="regPhone">Phone Number <span class="optional">(optional)</span></label>
                    <input type="tel" class="form-input" id="regPhone" name="phone" 
                           placeholder="+977-1-4XXXXXX">
                </div>

                <div class="form-group">
                    <label class="form-label" for="regAddress">Address <span class="optional">(optional)</span></label>
                    <textarea class="form-input form-textarea" id="regAddress" name="address" 
                              placeholder="Your address in Nepal"></textarea>
                </div>

                <label class="form-label">I want to register as:</label>
                <div class="role-selector">
                    <div class="role-card selected" onclick="selectRole(this, 'DONOR')" id="donorRole">
                        <div class="role-icon">
                            <i class="fas fa-hand-holding-heart"></i>
                        </div>
                        <h6>Donor</h6>
                        <p>Donate food items to communities</p>
                    </div>

                    <div class="role-card" onclick="selectRole(this, 'RECIPIENT')" id="recipientRole">
                        <div class="role-icon">
                            <i class="fas fa-hands"></i>
                        </div>
                        <h6>Recipient</h6>
                        <p>Request food assistance</p>
                    </div>
                </div>
                <input type="hidden" id="regRole" name="role" value="DONOR">

                <button type="submit" class="btn-submit">
                    <i class="fas fa-user-plus me-2"></i>
                    Create Your Account
                </button>

                <p class="form-footer">
                    Already have an account? 
                    <a href="javascript:void(0)" onclick="switchTab('login')">Sign in here</a>
                </p>
            </form>

            <a href="${pageContext.request.contextPath}/home" class="back-link">
                <i class="fas fa-arrow-left"></i>
                Back to Home
            </a>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function switchTab(tab) {
            const loginForm = document.getElementById('loginForm');
            const registerForm = document.getElementById('registerForm');
            const loginTab = document.getElementById('loginTabBtn');
            const registerTab = document.getElementById('registerTabBtn');

            if (tab === 'login') {
                loginForm.classList.add('active');
                registerForm.classList.remove('active');
                loginTab.classList.add('active');
                registerTab.classList.remove('active');
            } else {
                loginForm.classList.remove('active');
                registerForm.classList.add('active');
                loginTab.classList.remove('active');
                registerTab.classList.add('active');
            }
        }

        function selectRole(element, role) {
            document.querySelectorAll('.role-card').forEach(card => card.classList.remove('selected'));
            element.classList.add('selected');
            document.getElementById('regRole').value = role;
        }

        // Form validation
        document.querySelectorAll('.auth-form').forEach(form => {
            form.addEventListener('submit', function(e) {
                const inputs = form.querySelectorAll('input[required], textarea[required]');
                let isValid = true;
                inputs.forEach(input => {
                    if (!input.value.trim()) {
                        input.classList.add('error');
                        isValid = false;
                    } else {
                        input.classList.remove('error');
                    }
                });
                if (!isValid) e.preventDefault();
            });
        });

        // Clear error on input
        document.querySelectorAll('.form-input').forEach(input => {
            input.addEventListener('input', function() {
                this.classList.remove('error');
            });
        });

        // Default role selection
        document.addEventListener('DOMContentLoaded', () => {
            const donorCard = document.getElementById('donorRole');
            if (donorCard) donorCard.classList.add('selected');
        });
    </script>
</body>
</html>