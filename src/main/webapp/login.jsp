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
<%--    <title>Login - Library Management System</title>--%>
<%--    <link rel="stylesheet" href="css/style.css">--%>
<%--</head>--%>
<%--<body>--%>
<%--<div class="form-container">--%>
<%--    <h2>Login to Library System</h2>--%>

<%--    <% if (request.getAttribute("error") != null) { %>--%>
<%--    <div class="alert alert-danger">--%>
<%--        <%= request.getAttribute("error") %>--%>
<%--    </div>--%>
<%--    <% } %>--%>

<%--    <form action="login" method="post" class="login-form">--%>
<%--        <div class="form-group">--%>
<%--            <label for="username">Username:</label>--%>
<%--            <input type="text" id="username" name="username" required>--%>
<%--        </div>--%>

<%--        <div class="form-group">--%>
<%--            <label for="password">Password:</label>--%>
<%--            <input type="password" id="password" name="password" required>--%>
<%--        </div>--%>

<%--        <button type="submit" class="btn btn-primary">Login</button>--%>
<%--    </form>--%>

<%--    <div class="form-footer">--%>
<%--        <p>Don't have an account? <a href="register">Register here</a></p>--%>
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
    <title>Login - Library Management System</title>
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
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
            position: relative;
            overflow: hidden;
        }

        /* Animated background circles */
        body::before {
            content: '';
            position: absolute;
            width: 300px;
            height: 300px;
            background: rgba(255,255,255,0.1);
            border-radius: 50%;
            top: -150px;
            right: -150px;
            animation: float 20s infinite;
        }

        body::after {
            content: '';
            position: absolute;
            width: 400px;
            height: 400px;
            background: rgba(255,255,255,0.05);
            border-radius: 50%;
            bottom: -200px;
            left: -200px;
            animation: float 25s infinite reverse;
        }

        @keyframes float {
            0%, 100% { transform: translate(0, 0) rotate(0deg); }
            50% { transform: translate(50px, 30px) rotate(180deg); }
        }

        .form-container {
            background: white;
            border-radius: 30px;
            box-shadow: 0 25px 50px rgba(0,0,0,0.2);
            width: 100%;
            max-width: 450px;
            padding: 40px;
            position: relative;
            z-index: 1;
            animation: slideUp 0.5s ease;
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .form-container h2 {
            text-align: center;
            color: #1a2a3a;
            font-size: 1.8rem;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .library-icon {
            font-size: 2rem;
        }

        .subtitle {
            text-align: center;
            color: #6c757d;
            font-size: 0.85rem;
            margin-bottom: 30px;
        }

        .alert {
            padding: 12px 16px;
            border-radius: 12px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
            animation: shake 0.5s ease;
        }

        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            25% { transform: translateX(-5px); }
            75% { transform: translateX(5px); }
        }

        .alert-danger {
            background: #fee2e2;
            color: #991b1b;
            border-left: 4px solid #dc2626;
        }

        .login-form {
            margin-top: 25px;
        }

        .form-group {
            margin-bottom: 25px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #1e293b;
            font-size: 0.85rem;
        }

        .input-wrapper {
            position: relative;
        }

        .input-icon {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            font-size: 1.1rem;
            color: #94a3b8;
        }

        .form-group input {
            width: 100%;
            padding: 14px 16px 14px 45px;
            border: 2px solid #e2e8f0;
            border-radius: 14px;
            font-size: 0.95rem;
            transition: all 0.2s;
            font-family: inherit;
        }

        .form-group input:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102,126,234,0.1);
        }

        .form-group input:hover {
            border-color: #94a3b8;
        }

        .btn {
            width: 100%;
            padding: 14px;
            border-radius: 30px;
            font-weight: 600;
            font-size: 1rem;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            border: none;
            cursor: pointer;
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            box-shadow: 0 4px 15px rgba(102,126,234,0.3);
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(102,126,234,0.4);
        }

        .btn-primary:active {
            transform: translateY(0);
        }

        .form-footer {
            text-align: center;
            margin-top: 25px;
            padding-top: 20px;
            border-top: 1px solid #e2e8f0;
        }

        .form-footer p {
            color: #6c757d;
            font-size: 0.85rem;
        }

        .form-footer a {
            color: #667eea;
            text-decoration: none;
            font-weight: 600;
            transition: color 0.2s;
        }

        .form-footer a:hover {
            color: #764ba2;
            text-decoration: underline;
        }

        .demo-credentials {
            background: #f8fafc;
            border-radius: 12px;
            padding: 15px;
            margin-top: 20px;
            border: 1px solid #e2e8f0;
        }

        .demo-credentials p {
            font-size: 0.75rem;
            color: #6c757d;
            margin-bottom: 8px;
            font-weight: 600;
        }

        .demo-credentials ul {
            list-style: none;
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
            justify-content: center;
        }

        .demo-credentials li {
            font-size: 0.7rem;
            background: white;
            padding: 4px 10px;
            border-radius: 20px;
            border: 1px solid #e2e8f0;
            font-family: monospace;
        }

        .demo-credentials li strong {
            color: #667eea;
        }

        @media (max-width: 480px) {
            .form-container {
                padding: 30px 20px;
            }

            .form-container h2 {
                font-size: 1.5rem;
            }

            .demo-credentials ul {
                flex-direction: column;
                gap: 8px;
            }
        }
    </style>
</head>
<body>
<div class="form-container">
    <h2>
        <span class="library-icon">📚</span> Welcome Back
    </h2>
    <div class="subtitle">Sign in to continue to your library</div>

    <% if (request.getAttribute("error") != null) { %>
    <div class="alert alert-danger">
        <span>⚠️</span> <%= request.getAttribute("error") %>
    </div>
    <% } %>

    <form action="login" method="post" class="login-form">
        <div class="form-group">
            <label for="username">👤 Username</label>
            <div class="input-wrapper">
                <span class="input-icon">👤</span>
                <input type="text" id="username" name="username" required placeholder="Enter your username">
            </div>
        </div>

        <div class="form-group">
            <label for="password">🔒 Password</label>
            <div class="input-wrapper">
                <span class="input-icon">🔒</span>
                <input type="password" id="password" name="password" required placeholder="Enter your password">
            </div>
        </div>

        <button type="submit" class="btn btn-primary">
            🔐 Login
        </button>
    </form>

    <div class="form-footer">
        <p>Don't have an account? <a href="register">Create an account</a></p>
    </div>

    <div class="demo-credentials">
        <p>📋 Demo Credentials:</p>
        <ul>
            <li><strong>Admin:</strong> admin / admin123</li>
            <li><strong>User:</strong> john / password</li>
        </ul>
    </div>
</div>

<script>
    // Add loading effect on form submission
    const form = document.querySelector('.login-form');
    const submitBtn = document.querySelector('.btn-primary');

    form.addEventListener('submit', function() {
        if (submitBtn) {
            submitBtn.innerHTML = '⏳ Logging in...';
            submitBtn.disabled = true;
        }
    });

    // Auto-focus on username field
    document.getElementById('username').focus();

    // Optional: Add enter key handler for better UX
    document.getElementById('password').addEventListener('keypress', function(e) {
        if (e.key === 'Enter') {
            form.submit();
        }
    });
</script>
</body>
</html>