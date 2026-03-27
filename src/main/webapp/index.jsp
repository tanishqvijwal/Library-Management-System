<%--&lt;%&ndash;--%>
<%--  Created by IntelliJ IDEA.--%>
<%--  User: TanishqVijwal--%>
<%--  Date: 27-03-2026--%>
<%--  Time: 20:53--%>
<%--  To change this template use File | Settings | File Templates.--%>
<%--&ndash;%&gt;--%>
<%--<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="en">--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <meta name="viewport" content="width=device-width, initial-scale=1.0">--%>
<%--    <title>Library Management System</title>--%>
<%--    <link rel="stylesheet" href="css/style.css">--%>
<%--</head>--%>
<%--<body>--%>
<%--<div class="landing-container">--%>
<%--    <div class="hero-section">--%>
<%--        <h1>Welcome to Acxiom Library Management System</h1>--%>
<%--        <p>Your gateway to knowledge and learning</p>--%>
<%--        <div class="cta-buttons">--%>
<%--            <a href="login" class="btn btn-primary">Login</a>--%>
<%--            <a href="register" class="btn btn-secondary">Register</a>--%>
<%--        </div>--%>
<%--    </div>--%>

<%--    <div class="features">--%>
<%--        <div class="feature-card">--%>
<%--            <h3>📚 Browse Books</h3>--%>
<%--            <p>Search and explore our vast collection of books</p>--%>
<%--        </div>--%>
<%--        <div class="feature-card">--%>
<%--            <h3>🔄 Easy Transactions</h3>--%>
<%--            <p>Issue and return books with just a few clicks</p>--%>
<%--        </div>--%>
<%--        <div class="feature-card">--%>
<%--            <h3>📊 Track Records</h3>--%>
<%--            <p>Keep track of your issued books and due dates</p>--%>
<%--        </div>--%>
<%--    </div>--%>
<%--</div>--%>
<%--</body>--%>
<%--</html>--%>

<%--
  Created by IntelliJ IDEA.
  User: TanishqVijwal
  Date: 27-03-2026
  Time: 20:53
  To change this template use File | Settings | File Templates.
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Acxiom Library Management System</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            overflow-x: hidden;
        }

        .landing-container {
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* Hero Section */
        .hero-section {
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
            padding: 80px 20px;
            color: white;
            position: relative;
            overflow: hidden;
        }

        .hero-section::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1440 320"><path fill="rgba(255,255,255,0.1)" fill-opacity="1" d="M0,96L48,112C96,128,192,160,288,160C384,160,480,128,576,122.7C672,117,768,139,864,154.7C960,171,1056,181,1152,165.3C1248,149,1344,107,1392,85.3L1440,64L1440,320L1392,320C1344,320,1248,320,1152,320C1056,320,960,320,864,320C768,320,672,320,576,320C480,320,384,320,288,320C192,320,96,320,48,320L0,320Z"></path></svg>') no-repeat bottom;
            background-size: cover;
            opacity: 0.3;
            pointer-events: none;
        }

        .hero-section h1 {
            font-size: 3rem;
            font-weight: 700;
            margin-bottom: 20px;
            animation: fadeInUp 0.8s ease;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.2);
        }

        .hero-section p {
            font-size: 1.2rem;
            margin-bottom: 40px;
            opacity: 0.95;
            animation: fadeInUp 0.8s ease 0.2s forwards;
            opacity: 0;
            animation-fill-mode: forwards;
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .cta-buttons {
            display: flex;
            gap: 20px;
            flex-wrap: wrap;
            justify-content: center;
            animation: fadeInUp 0.8s ease 0.4s forwards;
            opacity: 0;
            animation-fill-mode: forwards;
        }

        .btn {
            padding: 14px 40px;
            border-radius: 50px;
            text-decoration: none;
            font-weight: 600;
            font-size: 1rem;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 10px;
            border: none;
            cursor: pointer;
        }

        .btn-primary {
            background: white;
            color: #667eea;
            box-shadow: 0 4px 15px rgba(0,0,0,0.2);
        }

        .btn-primary:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.3);
        }

        .btn-secondary {
            background: rgba(255,255,255,0.2);
            color: white;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255,255,255,0.3);
        }

        .btn-secondary:hover {
            background: rgba(255,255,255,0.3);
            transform: translateY(-3px);
        }

        /* Features Section */
        .features {
            background: white;
            padding: 60px 40px;
            border-radius: 40px 40px 0 0;
            margin-top: auto;
        }

        .features h2 {
            text-align: center;
            font-size: 2rem;
            color: #1a2a3a;
            margin-bottom: 40px;
        }

        .features-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 30px;
            max-width: 1200px;
            margin: 0 auto;
        }

        .feature-card {
            background: linear-gradient(135deg, #f8fafc 0%, #ffffff 100%);
            padding: 30px;
            border-radius: 20px;
            text-align: center;
            transition: all 0.3s ease;
            border: 1px solid #e2e8f0;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
        }

        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            border-color: #667eea;
        }

        .feature-icon {
            font-size: 3rem;
            margin-bottom: 20px;
            display: inline-block;
        }

        .feature-card h3 {
            font-size: 1.3rem;
            color: #1e293b;
            margin-bottom: 15px;
        }

        .feature-card p {
            color: #6c757d;
            line-height: 1.6;
        }

        /* Stats Section */
        .stats-section {
            background: linear-gradient(135deg, #f8fafc 0%, #e9ecef 100%);
            padding: 60px 40px;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 30px;
            max-width: 1000px;
            margin: 0 auto;
            text-align: center;
        }

        .stat-item {
            padding: 20px;
        }

        .stat-number {
            font-size: 2.5rem;
            font-weight: 700;
            color: #667eea;
            margin-bottom: 10px;
        }

        .stat-label {
            color: #6c757d;
            font-size: 0.9rem;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        /* Footer */
        .footer {
            background: #1a2a3a;
            color: #94a3b8;
            text-align: center;
            padding: 30px;
            font-size: 0.85rem;
        }

        @media (max-width: 768px) {
            .hero-section h1 {
                font-size: 2rem;
                padding: 0 20px;
            }

            .hero-section p {
                font-size: 1rem;
                padding: 0 20px;
            }

            .cta-buttons {
                flex-direction: column;
                width: 80%;
            }

            .btn {
                text-align: center;
                justify-content: center;
            }

            .features {
                padding: 40px 20px;
            }

            .features h2 {
                font-size: 1.5rem;
            }

            .stats-section {
                padding: 40px 20px;
            }
        }

        /* Animation for stats */
        @keyframes countUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .stat-item {
            animation: countUp 0.6s ease forwards;
            opacity: 0;
        }

        .stat-item:nth-child(1) { animation-delay: 0.2s; }
        .stat-item:nth-child(2) { animation-delay: 0.4s; }
        .stat-item:nth-child(3) { animation-delay: 0.6s; }
        .stat-item:nth-child(4) { animation-delay: 0.8s; }
    </style>
</head>
<body>
<div class="landing-container">
    <div class="hero-section">
        <h1>📚 Welcome to Acxiom Library</h1>
        <p>Your gateway to knowledge, learning, and endless possibilities</p>
        <div class="cta-buttons">
            <a href="login" class="btn btn-primary">🔐 Login to Your Account</a>
            <a href="register" class="btn btn-secondary">📝 Create New Account</a>
        </div>
    </div>

    <div class="features">
        <h2>✨ Why Choose Acxiom Library?</h2>
        <div class="features-grid">
            <div class="feature-card">
                <div class="feature-icon">📚</div>
                <h3>Vast Collection</h3>
                <p>Browse through thousands of books across various genres, from fiction to technical literature.</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">🔄</div>
                <h3>Easy Transactions</h3>
                <p>Issue and return books with just a few clicks. Track your borrowed books in real-time.</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">📊</div>
                <h3>Smart Tracking</h3>
                <p>Keep track of due dates, receive reminders, and manage your reading history effortlessly.</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">💰</div>
                <h3>Digital Fine Payment</h3>
                <p>Pay overdue fines securely online without any hassle.</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">🔍</div>
                <h3>Advanced Search</h3>
                <p>Find books by title, author, category, or ISBN in seconds.</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">📱</div>
                <h3>Responsive Design</h3>
                <p>Access the library from any device - desktop, tablet, or mobile.</p>
            </div>
        </div>
    </div>

    <div class="stats-section">
        <div class="stats-grid">
            <div class="stat-item">
                <div class="stat-number" id="booksCount">0+</div>
                <div class="stat-label">Books Available</div>
            </div>
            <div class="stat-item">
                <div class="stat-number" id="usersCount">0+</div>
                <div class="stat-label">Active Readers</div>
            </div>
            <div class="stat-item">
                <div class="stat-number" id="categoriesCount">0+</div>
                <div class="stat-label">Categories</div>
            </div>
            <div class="stat-item">
                <div class="stat-number" id="transactionsCount">0+</div>
                <div class="stat-label">Transactions</div>
            </div>
        </div>
    </div>


</div>

<script>
    // Animated counter for statistics
    function animateCounter(elementId, targetValue, suffix = '+') {
        const element = document.getElementById(elementId);
        if (!element) return;

        let current = 0;
        const increment = Math.ceil(targetValue / 50);
        const timer = setInterval(() => {
            current += increment;
            if (current >= targetValue) {
                element.innerText = targetValue + suffix;
                clearInterval(timer);
            } else {
                element.innerText = current + suffix;
            }
        }, 30);
    }

    // You can replace these numbers with actual data from your backend
    // For now, using sample numbers
    animateCounter('booksCount', 50);
    animateCounter('usersCount', 5);
    animateCounter('categoriesCount', 5);
    animateCounter('transactionsCount', 5);

    // Add scroll animation for features
    const observerOptions = {
        threshold: 0.1,
        rootMargin: '0px 0px -50px 0px'
    };

    const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.style.opacity = '1';
                entry.target.style.transform = 'translateY(0)';
                observer.unobserve(entry.target);
            }
        });
    }, observerOptions);

    // Observe all feature cards
    document.querySelectorAll('.feature-card').forEach((card, index) => {
        card.style.opacity = '0';
        card.style.transform = 'translateY(30px)';
        card.style.transition = `opacity 0.6s ease ${index * 0.1}s, transform 0.6s ease ${index * 0.1}s`;
        observer.observe(card);
    });
</script>
</body>
</html>