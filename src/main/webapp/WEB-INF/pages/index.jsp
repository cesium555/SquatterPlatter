<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Squatter Platter — Nourishing Nepal, One Meal at a Time</title>
    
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
            --shadow-sm: 0 1px 2px rgba(0,0,0,0.04);
            --shadow-md: 0 4px 12px rgba(0,0,0,0.06);
            --shadow-lg: 0 12px 40px rgba(0,0,0,0.08);
            --radius-sm: 8px;
            --radius-md: 12px;
            --radius-lg: 20px;
            --transition: 0.25s cubic-bezier(0.4, 0, 0.2, 1);
        }
        
        * { margin: 0; padding: 0; box-sizing: border-box; }
        
        body {
            font-family: 'Plus Jakarta Sans', -apple-system, BlinkMacSystemFont, sans-serif;
            color: var(--text-primary);
            background: var(--surface);
            line-height: 1.6;
            -webkit-font-smoothing: antialiased;
            overflow-x: hidden;
        }
        
        /* ============================================
           NAVIGATION
           ============================================ */
        .navbar {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            border-bottom: 1px solid var(--border);
            height: 72px;
            transition: all var(--transition);
            z-index: 1000;
        }
        
        .navbar.scrolled { box-shadow: var(--shadow-sm); }
        .navbar .container { height: 72px; display: flex; align-items: center; }
        
        .navbar-brand {
            font-family: 'DM Serif Display', serif;
            font-size: 1.6rem;
            font-weight: 400;
            color: var(--text-primary) !important;
            letter-spacing: -0.3px;
        }
        
        .brand-highlight { color: var(--primary); }
        
        .nav-link {
            color: var(--text-secondary) !important;
            font-weight: 500;
            font-size: 0.9rem;
            padding: 8px 18px !important;
            border-radius: 100px;
            transition: all var(--transition);
        }
        
        .nav-link:hover { color: var(--text-primary) !important; background: var(--surface-alt); }
        
        .btn-nav {
            background: var(--primary);
            color: white !important;
            padding: 10px 22px !important;
            border-radius: 100px;
            font-weight: 600;
            font-size: 0.9rem;
            transition: all var(--transition);
            box-shadow: 0 2px 8px rgba(45, 106, 79, 0.2);
            text-decoration: none;
        }
        
        .btn-nav:hover {
            background: var(--primary-dark);
            transform: translateY(-1px);
            color: white !important;
        }
        
        /* ============================================
           HERO CAROUSEL
           ============================================ */
        .hero-carousel {
            height: 100vh;
            min-height: 700px;
            position: relative;
        }
        
        .hero-carousel .carousel,
        .hero-carousel .carousel-inner,
        .hero-carousel .carousel-item {
            height: 100%;
        }
        
        .hero-slide {
            height: 100%;
            background-size: cover;
            background-position: center;
            position: relative;
            display: flex;
            align-items: center;
        }
        
        .hero-slide-overlay {
            position: absolute;
            inset: 0;
            background: linear-gradient(160deg, rgba(15,26,20,0.92) 0%, rgba(15,26,20,0.7) 50%, rgba(15,26,20,0.4) 100%);
        }
        
        .hero-slide-content {
            position: relative;
            z-index: 2;
            color: var(--text-inverse);
            max-width: 650px;
        }
        
        .hero-slide-badge {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: rgba(64, 145, 108, 0.15);
            border: 1px solid rgba(64, 145, 108, 0.3);
            color: var(--accent);
            padding: 8px 18px;
            border-radius: 100px;
            font-size: 0.85rem;
            font-weight: 600;
            margin-bottom: 24px;
        }
        
        .badge-dot {
            width: 7px; height: 7px;
            background: var(--accent);
            border-radius: 50%;
            animation: pulse-dot 2s infinite;
        }
        
        @keyframes pulse-dot {
            0%, 100% { opacity: 1; transform: scale(1); }
            50% { opacity: 0.4; transform: scale(1.3); }
        }
        
        .hero-slide-title {
            font-family: 'DM Serif Display', serif;
            font-size: 3.8rem;
            font-weight: 400;
            line-height: 1.1;
            margin-bottom: 20px;
            letter-spacing: -1px;
        }
        
        .hero-slide-title em { font-style: normal; color: var(--accent); }
        
        .hero-slide-desc {
            font-size: 1.1rem;
            color: rgba(255,255,255,0.7);
            margin-bottom: 36px;
            line-height: 1.8;
        }
        
        .hero-slide-actions {
            display: flex;
            gap: 14px;
            flex-wrap: wrap;
        }
        
        .btn-primary-hero {
            background: var(--primary);
            color: white;
            padding: 15px 30px;
            border-radius: 100px;
            font-weight: 600;
            font-size: 0.95rem;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 10px;
            transition: all var(--transition);
        }
        
        .btn-primary-hero:hover {
            background: var(--primary-light);
            transform: translateY(-2px);
            color: white;
        }
        
        .btn-outline-hero {
            background: transparent;
            color: white;
            padding: 15px 30px;
            border-radius: 100px;
            font-weight: 600;
            font-size: 0.95rem;
            text-decoration: none;
            border: 1.5px solid rgba(255,255,255,0.3);
            display: inline-flex;
            align-items: center;
            gap: 10px;
            transition: all var(--transition);
        }
        
        .btn-outline-hero:hover {
            background: rgba(255,255,255,0.1);
            border-color: rgba(255,255,255,0.5);
            color: white;
        }
        
        .hero-carousel .carousel-indicators { bottom: 40px; }
        .hero-carousel .carousel-indicators button {
            width: 12px; height: 12px;
            border-radius: 50%;
            border: 2px solid rgba(255,255,255,0.5);
            background: transparent;
            margin: 0 6px;
        }
        .hero-carousel .carousel-indicators button.active {
            background: var(--accent);
            border-color: var(--accent);
        }
        
        .carousel-control-prev, .carousel-control-next { width: 60px; opacity: 0.7; }
        .carousel-control-prev:hover, .carousel-control-next:hover { opacity: 1; }
        
        /* ============================================
           URGENT CAMPAIGNS STRIP
           ============================================ */
        .campaigns-strip {
            background: var(--primary-dark);
            color: white;
            padding: 16px 0;
            overflow: hidden;
        }
        
        .campaigns-strip .marquee {
            display: flex;
            animation: marquee 25s linear infinite;
            gap: 60px;
        }
        
        @keyframes marquee {
            0% { transform: translateX(0); }
            100% { transform: translateX(-50%); }
        }
        
        .campaign-item {
            display: flex;
            align-items: center;
            gap: 12px;
            white-space: nowrap;
            font-weight: 500;
        }
        
        .campaign-dot {
            width: 8px; height: 8px;
            background: var(--accent);
            border-radius: 50%;
            animation: pulse-dot 2s infinite;
        }
        
        /* ============================================
           SECTION COMMONS
           ============================================ */
        .section { padding: 100px 0; }
        .section-alt { background: var(--surface-alt); }
        
        .section-label {
            display: inline-block;
            font-size: 0.8rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 2px;
            color: var(--primary);
            margin-bottom: 16px;
        }
        
        .section-title {
            font-family: 'DM Serif Display', serif;
            font-size: 2.8rem;
            font-weight: 400;
            color: var(--text-primary);
            margin-bottom: 18px;
            letter-spacing: -0.5px;
            line-height: 1.2;
        }
        
        .section-description {
            font-size: 1.05rem;
            color: var(--text-secondary);
            line-height: 1.8;
            max-width: 560px;
        }
        
        .section-header { margin-bottom: 60px; }
        .section-header.center { text-align: center; }
        .section-header.center .section-description { margin: 0 auto; }
        
        /* ============================================
           FEATURED CAMPAIGNS CARDS
           ============================================ */
        .campaigns-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 24px;
            margin-bottom: 60px;
        }
        
        .campaign-card {
            position: relative;
            border-radius: var(--radius-lg);
            overflow: hidden;
            height: 380px;
            background-size: cover;
            background-position: center;
            cursor: pointer;
            transition: all var(--transition);
        }
        
        .campaign-card:hover { transform: translateY(-6px); box-shadow: var(--shadow-lg); }
        
        .campaign-card-overlay {
            position: absolute;
            inset: 0;
            background: linear-gradient(to top, rgba(15,26,20,0.95) 0%, rgba(15,26,20,0.3) 50%, transparent 100%);
        }
        
        .campaign-card-content {
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            padding: 28px;
            color: white;
        }
        
        .campaign-card-content h4 {
            font-family: 'DM Serif Display', serif;
            font-size: 1.5rem;
            margin-bottom: 8px;
        }
        
        .campaign-card-content p {
            font-size: 0.9rem;
            opacity: 0.8;
            margin-bottom: 16px;
        }
        
        .campaign-progress {
            height: 6px;
            background: rgba(255,255,255,0.2);
            border-radius: 3px;
            overflow: hidden;
            margin-bottom: 12px;
        }
        
        .campaign-progress-bar {
            height: 100%;
            background: var(--accent);
            border-radius: 3px;
        }
        
        .campaign-stats {
            display: flex;
            justify-content: space-between;
            font-size: 0.85rem;
        }
        
        .campaign-stats span { opacity: 0.8; }
        .campaign-stats strong { color: var(--accent); }
        
        /* ============================================
           STATS COUNTER SECTION
           ============================================ */
        .stats-section {
            background: var(--surface-dark);
            position: relative;
            overflow: hidden;
        }
        
        .stats-section::before {
            content: '';
            position: absolute;
            top: -30%;
            right: -15%;
            width: 500px;
            height: 500px;
            background: radial-gradient(circle, rgba(64,145,108,0.12) 0%, transparent 70%);
            border-radius: 50%;
        }
        
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 1px;
            background: rgba(255,255,255,0.06);
            border-radius: var(--radius-lg);
            overflow: hidden;
            position: relative;
            z-index: 1;
        }
        
        .stat-card {
            background: rgba(255,255,255,0.02);
            padding: 48px 32px;
            text-align: center;
            transition: all var(--transition);
        }
        
        .stat-card:hover { background: rgba(255,255,255,0.05); }
        
        .stat-icon {
            font-size: 2rem;
            color: var(--accent);
            margin-bottom: 18px;
            opacity: 0.8;
        }
        
        .stat-number {
            font-family: 'DM Serif Display', serif;
            font-size: 3.5rem;
            font-weight: 400;
            color: var(--text-inverse);
            margin-bottom: 6px;
            letter-spacing: -1px;
        }
        
        .stat-label {
            font-size: 0.9rem;
            color: rgba(255,255,255,0.5);
            font-weight: 500;
        }
        
        /* ============================================
           MISSION SECTION
           ============================================ */
        .mission-image-wrapper { position: relative; }
        
        .mission-image {
            width: 100%;
            height: 520px;
            object-fit: cover;
            border-radius: var(--radius-lg);
            box-shadow: var(--shadow-lg);
        }
        
        .mission-badge {
            position: absolute;
            bottom: 24px;
            left: 24px;
            background: white;
            padding: 16px 24px;
            border-radius: var(--radius-md);
            box-shadow: var(--shadow-md);
            display: flex;
            align-items: center;
            gap: 14px;
        }
        
        .mission-badge .badge-number {
            font-family: 'DM Serif Display', serif;
            font-size: 2rem;
            font-weight: 400;
            color: var(--primary);
            line-height: 1;
        }
        
        .mission-badge .badge-text {
            font-size: 0.85rem;
            color: var(--text-secondary);
            font-weight: 500;
            line-height: 1.3;
        }
        
        .mission-content { padding-left: 40px; }
        
        .feature-list {
            list-style: none;
            padding: 0;
            margin: 28px 0 36px;
        }
        
        .feature-list li {
            display: flex;
            align-items: flex-start;
            gap: 14px;
            margin-bottom: 18px;
            color: var(--text-secondary);
            font-size: 0.95rem;
        }
        
        .feature-list .check-icon {
            width: 24px; height: 24px;
            background: rgba(45,106,79,0.1);
            border-radius: 50%;
            display: flex; align-items: center; justify-content: center;
            color: var(--primary);
            font-size: 0.7rem;
            flex-shrink: 0;
            margin-top: 2px;
        }
        
        /* ============================================
           PROCESS SECTION
           ============================================ */
        .process-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 24px;
        }
        
        .process-card {
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: var(--radius-lg);
            overflow: hidden;
            transition: all var(--transition);
        }
        
        .process-card:hover {
            box-shadow: var(--shadow-lg);
            transform: translateY(-4px);
            border-color: transparent;
        }
        
        .process-card-image {
            width: 100%;
            height: 220px;
            object-fit: cover;
        }
        
        .process-card-body { padding: 28px; }
        
        .process-step {
            font-size: 0.75rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 2px;
            color: var(--primary);
            margin-bottom: 10px;
        }
        
        .process-card h4 {
            font-weight: 700;
            font-size: 1.15rem;
            color: var(--text-primary);
            margin-bottom: 8px;
        }
        
        .process-card p {
            color: var(--text-secondary);
            font-size: 0.9rem;
            margin: 0;
            line-height: 1.7;
        }
        
        /* ============================================
           TESTIMONIALS SECTION
           ============================================ */
        .testimonials-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 24px;
        }
        
        .testimonial-card {
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: var(--radius-lg);
            padding: 32px;
            transition: all var(--transition);
        }
        
        .testimonial-card:hover {
            box-shadow: var(--shadow-md);
            border-color: transparent;
        }
        
        .testimonial-quote {
            font-size: 4rem;
            color: var(--accent);
            opacity: 0.3;
            line-height: 1;
            margin-bottom: 16px;
        }
        
        .testimonial-text {
            color: var(--text-secondary);
            font-size: 0.95rem;
            line-height: 1.8;
            margin-bottom: 24px;
        }
        
        .testimonial-author {
            display: flex;
            align-items: center;
            gap: 14px;
        }
        
        .testimonial-avatar {
            width: 48px; height: 48px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
            font-size: 1.1rem;
            color: white;
        }
        
        .avatar-1 { background: #2d6a4f; }
        .avatar-2 { background: #40916c; }
        .avatar-3 { background: #1b4332; }
        
        .testimonial-author strong { display: block; font-size: 0.9rem; color: var(--text-primary); }
        .testimonial-author span { font-size: 0.8rem; color: var(--text-tertiary); }
        
        /* ============================================
           CTA SECTION
           ============================================ */
        .cta-section {
            background: var(--surface-dark);
            position: relative;
            overflow: hidden;
            padding: 100px 0;
            text-align: center;
        }
        
        .cta-section::after {
            content: '';
            position: absolute;
            bottom: -20%;
            left: -10%;
            width: 400px;
            height: 400px;
            background: radial-gradient(circle, rgba(82,183,136,0.15) 0%, transparent 70%);
            border-radius: 50%;
        }
        
        .cta-content { position: relative; z-index: 1; }
        
        .cta-content h2 {
            font-family: 'DM Serif Display', serif;
            font-size: 3rem;
            font-weight: 400;
            color: var(--text-inverse);
            margin-bottom: 16px;
            letter-spacing: -0.8px;
        }
        
        .cta-content p {
            font-size: 1.1rem;
            color: rgba(255,255,255,0.6);
            max-width: 500px;
            margin: 0 auto 36px;
            line-height: 1.8;
        }
        
        /* ============================================
           FOOTER
           ============================================ */
        .footer {
            background: var(--surface-dark);
            border-top: 1px solid rgba(255,255,255,0.06);
            padding: 60px 0 30px;
            color: white;
        }
        
        .footer-brand {
            font-family: 'DM Serif Display', serif;
            font-size: 1.5rem;
            color: var(--text-inverse);
            margin-bottom: 16px;
        }
        
        .footer-brand span { color: var(--accent); }
        .footer p { color: rgba(255,255,255,0.45); font-size: 0.9rem; line-height: 1.8; }
        
        .footer h6 {
            font-size: 0.75rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 2px;
            color: rgba(255,255,255,0.35);
            margin-bottom: 20px;
        }
        
        .footer-links { list-style: none; padding: 0; }
        .footer-links li { margin-bottom: 10px; }
        
        .footer-links a {
            color: rgba(255,255,255,0.55);
            text-decoration: none;
            font-size: 0.9rem;
            transition: color var(--transition);
        }
        
        .footer-links a:hover { color: var(--accent); }
        
        .footer-bottom {
            border-top: 1px solid rgba(255,255,255,0.06);
            margin-top: 48px;
            padding-top: 24px;
            text-align: center;
            font-size: 0.85rem;
            color: rgba(255,255,255,0.3);
        }
        
        /* ============================================
           RESPONSIVE
           ============================================ */
        @media (max-width: 1199px) {
            .hero-slide-title { font-size: 3rem; }
        }
        
        @media (max-width: 991px) {
            .hero-slide-title { font-size: 2.5rem; }
            .campaigns-grid { grid-template-columns: repeat(2, 1fr); }
            .stats-grid { grid-template-columns: repeat(2, 1fr); }
            .process-grid { grid-template-columns: 1fr; }
            .testimonials-grid { grid-template-columns: 1fr; }
            .mission-content { padding-left: 0; margin-top: 40px; }
            .mission-image { height: 380px; }
            .section-title { font-size: 2.3rem; }
        }
        
        @media (max-width: 767px) {
            .hero-slide-title { font-size: 2rem; }
            .hero-slide-actions { flex-direction: column; }
            .btn-primary-hero, .btn-outline-hero { width: 100%; justify-content: center; }
            .campaigns-grid { grid-template-columns: 1fr; }
            .stats-grid { grid-template-columns: 1fr; }
            .section { padding: 60px 0; }
            .section-title { font-size: 2rem; }
            .cta-content h2 { font-size: 2rem; }
        }
    </style>
</head>
<body>

    <!-- ============================================
         NAVIGATION
         ============================================ -->
    <nav class="navbar navbar-expand-lg fixed-top">
        <div class="container">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/home">
                Squatter<span class="brand-highlight">Platter</span>
            </a>
            <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav mx-auto">
                    <li class="nav-item"><a class="nav-link" href="#mission">Mission</a></li>
                    <li class="nav-item"><a class="nav-link" href="#campaigns">Campaigns</a></li>
                    <li class="nav-item"><a class="nav-link" href="#impact">Impact</a></li>
                    <li class="nav-item"><a class="nav-link" href="#testimonials">Stories</a></li>
                </ul>
                <a href="${pageContext.request.contextPath}/auth" class="btn-nav">
                    Get Started <i class="fas fa-arrow-right ms-2" style="font-size:0.8rem;"></i>
                </a>
            </div>
        </div>
    </nav>

    <!-- ============================================
         HERO CAROUSEL
         ============================================ -->
    <div id="heroCarousel" class="carousel slide carousel-fade hero-carousel" data-bs-ride="carousel" data-bs-interval="5000">
        <div class="carousel-indicators">
            <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="0" class="active"></button>
            <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="1"></button>
            <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="2"></button>
        </div>
        
        <div class="carousel-inner">
            <!-- Slide 1: Main Hero -->
            <div class="carousel-item active">
                <div class="hero-slide" style="background-image: url('https://live.staticflickr.com/65535/8985907866_cab1a5fbd3_b.jpg');">
                    <div class="hero-slide-overlay"></div>
                    <div class="container">
                        <div class="hero-slide-content">
                            <div class="hero-slide-badge">
                                <span class="badge-dot"></span> Serving Communities Across Nepal
                            </div>
                            <h1 class="hero-slide-title">Nourishing <em>Nepal</em>,<br>One Meal at a Time</h1>
                            <p class="hero-slide-desc">Connecting generous donors with communities across Nepal. Every contribution helps a family access nutritious food with dignity and hope.</p>
                            <div class="hero-slide-actions">
                                <a href="${pageContext.request.contextPath}/auth" class="btn-primary-hero">Start Donating <i class="fas fa-arrow-right"></i></a>
                                <a href="#mission" class="btn-outline-hero">Learn More</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Slide 2: Emergency Relief -->
            <div class="carousel-item">
                <div class="hero-slide" style="background-image: url('https://redcross.eu/uploads/news/nepal-one-year-on-web.jpg');">
                    <div class="hero-slide-overlay"></div>
                    <div class="container">
                        <div class="hero-slide-content">
                            <div class="hero-slide-badge">
                                <span class="badge-dot"></span> Emergency Response Active
                            </div>
                            <h1 class="hero-slide-title">Responding to <em>Emergencies</em>,<br>Rebuilding Lives</h1>
                            <p class="hero-slide-desc">When disaster strikes, we mobilize quickly to ensure affected families receive immediate food assistance and support.</p>
                            <div class="hero-slide-actions">
                                <a href="${pageContext.request.contextPath}/auth" class="btn-primary-hero">Contribute Now <i class="fas fa-arrow-right"></i></a>
                                <a href="#campaigns" class="btn-outline-hero">View Active Campaigns</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Slide 3: Community Building -->
            <div class="carousel-item">
                <div class="hero-slide" style="background-image: url('https://images.unsplash.com/photo-1469571486292-0ba58a3f068b?w=1400&q=80');">
                    <div class="hero-slide-overlay"></div>
                    <div class="container">
                        <div class="hero-slide-content">
                            <div class="hero-slide-badge">
                                <span class="badge-dot"></span> Building Stronger Communities
                            </div>
                            <h1 class="hero-slide-title">Together We Can<br><em>End Hunger</em></h1>
                            <p class="hero-slide-desc">Join thousands of volunteers and donors working together to create a hunger-free Nepal. Every meal shared is a life touched.</p>
                            <div class="hero-slide-actions">
                                <a href="${pageContext.request.contextPath}/auth" class="btn-primary-hero">Join the Movement <i class="fas fa-arrow-right"></i></a>
                                <a href="#testimonials" class="btn-outline-hero">Hear Their Stories</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
        <button class="carousel-control-prev" type="button" data-bs-target="#heroCarousel" data-bs-slide="prev">
            <span class="carousel-control-prev-icon"></span>
        </button>
        <button class="carousel-control-next" type="button" data-bs-target="#heroCarousel" data-bs-slide="next">
            <span class="carousel-control-next-icon"></span>
        </button>
    </div>

    <!-- ============================================
         URGENT CAMPAIGNS STRIP
         ============================================ -->
    <div class="campaigns-strip">
        <div class="marquee">
            <div class="campaign-item"><span class="campaign-dot"></span> Emergency Food Relief — Sindhupalchok District</div>
            <div class="campaign-item"><span class="campaign-dot"></span> Winter Nutrition Drive — Humla Region</div>
            <div class="campaign-item"><span class="campaign-dot"></span> School Meal Program — Kathmandu Valley</div>
            <div class="campaign-item"><span class="campaign-dot"></span> Monsoon Preparedness — Terai Belt</div>
            <div class="campaign-item"><span class="campaign-dot"></span> Emergency Food Relief — Sindhupalchok District</div>
            <div class="campaign-item"><span class="campaign-dot"></span> Winter Nutrition Drive — Humla Region</div>
        </div>
    </div>

    <!-- ============================================
         FEATURED CAMPAIGNS
         ============================================ -->
    <section id="campaigns" class="section">
        <div class="container">
            <div class="section-header center">
                <span class="section-label">Active Campaigns</span>
                <h2 class="section-title">Support Our Current Initiatives</h2>
                <p class="section-description">Your contribution directly supports these ongoing campaigns across Nepal.</p>
            </div>
            
            <div class="campaigns-grid">
                <div class="campaign-card" style="background-image: url('https://images.unsplash.com/photo-1488521787991-ed7bbaae773c?w=600&q=80');">
                    <div class="campaign-card-overlay"></div>
                    <div class="campaign-card-content">
                        <h4>Earthquake Relief — Western Nepal</h4>
                        <p>Providing emergency food supplies to 500+ affected families</p>
                        <div class="campaign-progress"><div class="campaign-progress-bar" style="width: 75%;"></div></div>
                        <div class="campaign-stats">
                            <span><strong>75%</strong> Funded</span>
                            <span><strong>380</strong> Families Reached</span>
                        </div>
                    </div>
                </div>
                
                <div class="campaign-card" style="background-image: url('https://images.unsplash.com/photo-1593113598332-cd288d649433?w=600&q=80');">
                    <div class="campaign-card-overlay"></div>
                    <div class="campaign-card-content">
                        <h4>Children's Nutrition Program</h4>
                        <p>Nutritious meals for 1,000+ school children in rural areas</p>
                        <div class="campaign-progress"><div class="campaign-progress-bar" style="width: 60%;"></div></div>
                        <div class="campaign-stats">
                            <span><strong>60%</strong> Funded</span>
                            <span><strong>600</strong> Children Served</span>
                        </div>
                    </div>
                </div>
                
                <div class="campaign-card" style="background-image: url('https://images.unsplash.com/photo-1559027615-cd4628902d4a?w=600&q=80');">
                    <div class="campaign-card-overlay"></div>
                    <div class="campaign-card-content">
                        <h4>Monsoon Food Security</h4>
                        <p>Pre-positioning food supplies in flood-prone Terai districts</p>
                        <div class="campaign-progress"><div class="campaign-progress-bar" style="width: 40%;"></div></div>
                        <div class="campaign-stats">
                            <span><strong>40%</strong> Funded</span>
                            <span><strong>200</strong> Kits Prepared</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- ============================================
         IMPACT STATS SECTION
         ============================================ -->
    <section id="impact" class="stats-section section">
        <div class="container position-relative">
            <div class="section-header center mb-5">
                <span class="section-label" style="color: var(--accent);">Our Impact</span>
                <h2 class="section-title text-white">Making a Real Difference</h2>
                <p class="section-description text-center mx-auto" style="color: rgba(255,255,255,0.5); max-width: 600px;">Together with our community, we're creating lasting change across Nepal.</p>
            </div>
            
            <div class="stats-grid">
                <div class="stat-card">
                    <div class="stat-icon"><i class="fas fa-utensils"></i></div>
                    <div class="stat-number">${not empty totalMeals ? totalMeals : '12,580'}+</div>
                    <div class="stat-label">Meals Distributed</div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon"><i class="fas fa-users"></i></div>
                    <div class="stat-number">${not empty activeUsers ? activeUsers : '2,400'}+</div>
                    <div class="stat-label">Community Members</div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon"><i class="fas fa-hand-holding-heart"></i></div>
                    <div class="stat-number">${not empty totalDonations ? totalDonations : '850'}+</div>
                    <div class="stat-label">Monthly Donations</div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon"><i class="fas fa-map-marker-alt"></i></div>
                    <div class="stat-number">${not empty partnerBranches ? partnerBranches : '25'}+</div>
                    <div class="stat-label">Districts Reached</div>
                </div>
            </div>
        </div>
    </section>

    <!-- ============================================
         MISSION SECTION
         ============================================ -->
    <section id="mission" class="section">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-lg-6">
                    <div class="mission-image-wrapper">
                        <img src="https://redcross.eu/uploads/news/nepal-one-year-on-web.jpg" alt="Nepal community support" class="mission-image">
                        <div class="mission-badge">
                            <div class="badge-number">25+</div>
                            <div class="badge-text">Districts<br>Served in Nepal</div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6">
                    <div class="mission-content">
                        <span class="section-label">Our Mission</span>
                        <h2 class="section-title">Every meal brings<br>hope to a family</h2>
                        <p class="section-description">From the valleys of Kathmandu to remote mountain communities, Squatter Platter bridges the gap between surplus food and those facing hunger. Our platform ensures transparency, efficiency, and dignity in every distribution.</p>
                        <ul class="feature-list">
                            <li><span class="check-icon"><i class="fas fa-check"></i></span>Real-time inventory tracking for complete transparency</li>
                            <li><span class="check-icon"><i class="fas fa-check"></i></span>Direct connection between donors and recipient communities</li>
                            <li><span class="check-icon"><i class="fas fa-check"></i></span>Community-driven distribution network across Nepal</li>
                        </ul>
                        <a href="${pageContext.request.contextPath}/auth" class="btn-primary-hero">Join Our Mission <i class="fas fa-arrow-right"></i></a>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- ============================================
         PROCESS SECTION
         ============================================ -->
    <section class="section section-alt">
        <div class="container">
            <div class="section-header center">
                <span class="section-label">How It Works</span>
                <h2 class="section-title">Simple steps to create impact</h2>
                <p class="section-description">Getting started takes less than two minutes. Here's how you can make a difference.</p>
            </div>
            <div class="process-grid">
                <div class="process-card">
                    <img src="https://images.unsplash.com/photo-1529078155058-5d716f45d604?w=600&q=80" alt="Register" class="process-card-image">
                    <div class="process-card-body">
                        <div class="process-step">Step 01</div>
                        <h4>Create Your Account</h4>
                        <p>Register as a donor or recipient in under 2 minutes. Your information is always secure.</p>
                    </div>
                </div>
                <div class="process-card">
                    <img src="https://images.unsplash.com/photo-1593113598332-cd288d649433?w=600&q=80" alt="Donate" class="process-card-image">
                    <div class="process-card-body">
                        <div class="process-step">Step 02</div>
                        <h4>Donate or Request Food</h4>
                        <p>Browse available inventory, pledge donations, or request assistance with ease.</p>
                    </div>
                </div>
                <div class="process-card">
                    <img src="https://images.unsplash.com/photo-1469571486292-0ba58a3f068b?w=600&q=80" alt="Impact" class="process-card-image">
                    <div class="process-card-body">
                        <div class="process-step">Step 03</div>
                        <h4>See Your Impact</h4>
                        <p>Track your contributions and see the real difference you're making in communities.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- ============================================
         TESTIMONIALS
         ============================================ -->
    <section id="testimonials" class="section">
        <div class="container">
            <div class="section-header center">
                <span class="section-label">Community Stories</span>
                <h2 class="section-title">Voices from the Community</h2>
                <p class="section-description">Hear from people whose lives have been touched by Squatter Platter.</p>
            </div>
            <div class="testimonials-grid">
                <div class="testimonial-card">
                    <div class="testimonial-quote">"</div>
                    <p class="testimonial-text">Squatter Platter made it incredibly easy for our restaurant to donate excess food. Now we can track exactly where our contributions go and see the families we're helping.</p>
                    <div class="testimonial-author">
                        <div class="testimonial-avatar avatar-1">RS</div>
                        <div>
                            <strong>Ram Shrestha</strong>
                            <span>Restaurant Owner, Kathmandu</span>
                        </div>
                    </div>
                </div>
                <div class="testimonial-card">
                    <div class="testimonial-quote">"</div>
                    <p class="testimonial-text">After the earthquake, this platform helped us receive food within hours. The dignity and respect with which assistance was provided made all the difference for our family.</p>
                    <div class="testimonial-author">
                        <div class="testimonial-avatar avatar-2">SG</div>
                        <div>
                            <strong>Sita Gurung</strong>
                            <span>Recipient, Gorkha District</span>
                        </div>
                    </div>
                </div>
                <div class="testimonial-card">
                    <div class="testimonial-quote">"</div>
                    <p class="testimonial-text">As a volunteer coordinator, I've seen firsthand how this system has transformed our food distribution efficiency. What used to take days now happens in hours.</p>
                    <div class="testimonial-author">
                        <div class="testimonial-avatar avatar-3">BT</div>
                        <div>
                            <strong>Bikash Tamang</strong>
                            <span>Volunteer Coordinator, Pokhara</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- ============================================
         CTA SECTION
         ============================================ -->
    <section class="cta-section">
        <div class="container">
            <div class="cta-content">
                <h2>Ready to fight hunger in Nepal?</h2>
                <p>Join thousands of Nepali donors and volunteers working together to ensure no family goes to bed hungry.</p>
                <a href="${pageContext.request.contextPath}/auth" class="btn-primary-hero" style="display:inline-flex;">Get Started Today <i class="fas fa-arrow-right"></i></a>
            </div>
        </div>
    </section>

    <!-- ============================================
         FOOTER
         ============================================ -->
    <footer class="footer">
        <div class="container">
            <div class="row">
                <div class="col-lg-4 mb-5 mb-lg-0">
                    <div class="footer-brand">Squatter<span>Platter</span></div>
                    <p>A community-driven food bank platform dedicated to eliminating hunger across Nepal through technology and compassion.</p>
                </div>
                <div class="col-lg-2 col-md-6 mb-4">
                    <h6>Navigate</h6>
                    <ul class="footer-links">
                        <li><a href="#mission">Mission</a></li>
                        <li><a href="#campaigns">Campaigns</a></li>
                        <li><a href="#impact">Impact</a></li>
                        <li><a href="#testimonials">Stories</a></li>
                    </ul>
                </div>
                <div class="col-lg-3 col-md-6 mb-4">
                    <h6>Get Started</h6>
                    <ul class="footer-links">
                        <li><a href="${pageContext.request.contextPath}/auth">Sign In</a></li>
                        <li><a href="${pageContext.request.contextPath}/auth">Register as Donor</a></li>
                        <li><a href="${pageContext.request.contextPath}/auth">Register as Recipient</a></li>
                    </ul>
                </div>
                <div class="col-lg-3">
                    <h6>Contact Us</h6>
                    <p>
                        <i class="fas fa-map-marker-alt me-2"></i> Kathmandu, Nepal<br>
                        <i class="fas fa-envelope me-2"></i> info@squatterplatter.org.np<br>
                        <i class="fas fa-phone me-2"></i> +977-1-4XXXXXX
                    </p>
                </div>
            </div>
            <div class="footer-bottom">
                <p>&copy; 2024 Squatter Platter. All rights reserved. Made with dedication for Nepal.</p>
            </div>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        window.addEventListener('scroll', () => document.querySelector('.navbar').classList.toggle('scrolled', window.scrollY > 20));
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function(e) {
                e.preventDefault();
                const target = document.querySelector(this.getAttribute('href'));
                if (target) window.scrollTo({ top: target.offsetTop - 80, behavior: 'smooth' });
            });
        });
    </script>
</body>
</html>