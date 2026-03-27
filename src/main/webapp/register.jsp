<%--&lt;%&ndash;--%>
<%--  Created by IntelliJ IDEA.--%>
<%--  User: TanishqVijwal--%>
<%--  Date: 27-03-2026--%>
<%--  Time: 20:53--%>
<%--  To change this template use File | Settings | File Templates.--%>
<%--&ndash;%&gt;--%>
<%--<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>--%>
<%--<%@ page import="com.library.dao.MembershipDAO, com.library.model.Membership, java.util.*" %>--%>
<%--<%--%>
<%--    MembershipDAO membershipDAO = new MembershipDAO();--%>
<%--    List<Membership> memberships = membershipDAO.getAllMemberships();--%>
<%--%>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="en">--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <meta name="viewport" content="width=device-width, initial-scale=1.0">--%>
<%--    <title>Register - Library Management System</title>--%>
<%--    <link rel="stylesheet" href="css/style.css">--%>
<%--</head>--%>
<%--<body>--%>
<%--<div class="form-container">--%>
<%--    <h2>Create New Account</h2>--%>

<%--    <% if (request.getAttribute("error") != null) { %>--%>
<%--    <div class="alert alert-danger">--%>
<%--        <%= request.getAttribute("error") %>--%>
<%--    </div>--%>
<%--    <% } %>--%>

<%--    <form action="register" method="post" class="register-form" onsubmit="return validateRegistration()">--%>
<%--        <div class="form-group">--%>
<%--            <label for="username">Username *</label>--%>
<%--            <input type="text" id="username" name="username" required minlength="3" maxlength="20">--%>
<%--            <small>Username must be 3-20 characters</small>--%>
<%--        </div>--%>

<%--        <div class="form-group">--%>
<%--            <label for="password">Password *</label>--%>
<%--            <input type="password" id="password" name="password" required minlength="6">--%>
<%--            <small>Password must be at least 6 characters</small>--%>
<%--        </div>--%>

<%--        <div class="form-group">--%>
<%--            <label for="confirmPassword">Confirm Password *</label>--%>
<%--            <input type="password" id="confirmPassword" name="confirmPassword" required>--%>
<%--        </div>--%>

<%--        <div class="form-group">--%>
<%--            <label for="name">Full Name *</label>--%>
<%--            <input type="text" id="name" name="name" required>--%>
<%--        </div>--%>

<%--        <div class="form-group">--%>
<%--            <label for="email">Email *</label>--%>
<%--            <input type="email" id="email" name="email" required>--%>
<%--        </div>--%>

<%--        <div class="form-group">--%>
<%--            <label for="phone">Phone Number *</label>--%>
<%--            <input type="tel" id="phone" name="phone" pattern="[0-9]{10}" required>--%>
<%--            <small>10-digit mobile number</small>--%>
<%--        </div>--%>

<%--        <div class="form-group">--%>
<%--            <label for="membershipId">Membership Type *</label>--%>
<%--            <select id="membershipId" name="membershipId" required>--%>
<%--                <option value="">Select Membership</option>--%>
<%--                <% if (memberships != null) {--%>
<%--                    for (Membership m : memberships) { %>--%>
<%--                <option value="<%= m.getMembershipId() %>"><%= m.getType() %> (Max: <%= m.getMaxBooks() %> books, <%= m.getDurationDays() %> days)</option>--%>
<%--                <%   }--%>
<%--                } %>--%>
<%--            </select>--%>
<%--        </div>--%>

<%--        <button type="submit" class="btn btn-primary">Register</button>--%>
<%--    </form>--%>

<%--    <div class="form-footer">--%>
<%--        <p>Already have an account? <a href="login">Login here</a></p>--%>
<%--    </div>--%>
<%--</div>--%>

<%--<script>--%>
<%--    function validateRegistration() {--%>
<%--        var password = document.getElementById("password").value;--%>
<%--        var confirmPassword = document.getElementById("confirmPassword").value;--%>

<%--        if (password !== confirmPassword) {--%>
<%--            alert("Passwords do not match!");--%>
<%--            return false;--%>
<%--        }--%>

<%--        var phone = document.getElementById("phone").value;--%>
<%--        if (!/^[0-9]{10}$/.test(phone)) {--%>
<%--            alert("Please enter a valid 10-digit phone number!");--%>
<%--            return false;--%>
<%--        }--%>

<%--        return true;--%>
<%--    }--%>
<%--</script>--%>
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
<%@ page import="com.library.dao.MembershipDAO, com.library.model.Membership, java.util.*" %>
<%
    MembershipDAO membershipDAO = new MembershipDAO();
    List<Membership> memberships = membershipDAO.getAllMemberships();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - Library Management System</title>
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
            padding: 40px 20px;
            position: relative;
            overflow-x: hidden;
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
            max-width: 550px;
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

        .register-form {
            margin-top: 20px;
        }

        .form-group {
            margin-bottom: 20px;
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
            font-size: 1rem;
            color: #94a3b8;
        }

        .form-group input,
        .form-group select {
            width: 100%;
            padding: 12px 16px 12px 45px;
            border: 2px solid #e2e8f0;
            border-radius: 12px;
            font-size: 0.9rem;
            transition: all 0.2s;
            font-family: inherit;
            background: white;
        }

        .form-group select {
            padding-left: 45px;
            cursor: pointer;
            appearance: none;
            background-image: url('data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="%236c757d" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="6 9 12 15 18 9"></polyline></svg>');
            background-repeat: no-repeat;
            background-position: right 15px center;
        }

        .form-group input:focus,
        .form-group select:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102,126,234,0.1);
        }

        .form-group input:hover,
        .form-group select:hover {
            border-color: #94a3b8;
        }

        .form-group small {
            display: block;
            margin-top: 5px;
            font-size: 0.7rem;
            color: #6c757d;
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
            margin-top: 10px;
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

        .password-strength {
            margin-top: 8px;
            font-size: 0.7rem;
        }

        .strength-bar {
            height: 4px;
            background: #e2e8f0;
            border-radius: 2px;
            margin-top: 5px;
            overflow: hidden;
        }

        .strength-fill {
            height: 100%;
            width: 0%;
            transition: width 0.3s ease;
            border-radius: 2px;
        }

        .strength-text {
            margin-top: 4px;
            font-size: 0.7rem;
        }

        @media (max-width: 480px) {
            .form-container {
                padding: 30px 20px;
            }

            .form-container h2 {
                font-size: 1.5rem;
            }

            .form-group input,
            .form-group select {
                padding: 10px 12px 10px 40px;
                font-size: 0.85rem;
            }
        }
    </style>
</head>
<body>
<div class="form-container">
    <h2>
        <span>📝</span> Create New Account
    </h2>
    <div class="subtitle">Join our library community and start your reading journey</div>

    <% if (request.getAttribute("error") != null) { %>
    <div class="alert alert-danger">
        <span>⚠️</span> <%= request.getAttribute("error") %>
    </div>
    <% } %>

    <form action="register" method="post" class="register-form" onsubmit="return validateRegistration()">
        <div class="form-group">
            <label for="username">👤 Username *</label>
            <div class="input-wrapper">
                <span class="input-icon">👤</span>
                <input type="text" id="username" name="username" required minlength="3" maxlength="20" placeholder="Enter username">
            </div>
            <small>Username must be 3-20 characters (letters, numbers, underscore)</small>
        </div>

        <div class="form-group">
            <label for="password">🔒 Password *</label>
            <div class="input-wrapper">
                <span class="input-icon">🔒</span>
                <input type="password" id="password" name="password" required minlength="6" placeholder="Create a password">
            </div>
            <small>Password must be at least 6 characters</small>
            <div class="password-strength" id="passwordStrength"></div>
        </div>

        <div class="form-group">
            <label for="confirmPassword">✓ Confirm Password *</label>
            <div class="input-wrapper">
                <span class="input-icon">✓</span>
                <input type="password" id="confirmPassword" name="confirmPassword" required placeholder="Confirm your password">
            </div>
        </div>

        <div class="form-group">
            <label for="name">👨‍💼 Full Name *</label>
            <div class="input-wrapper">
                <span class="input-icon">👨‍💼</span>
                <input type="text" id="name" name="name" required placeholder="Enter your full name">
            </div>
        </div>

        <div class="form-group">
            <label for="email">📧 Email *</label>
            <div class="input-wrapper">
                <span class="input-icon">📧</span>
                <input type="email" id="email" name="email" required placeholder="your.email@example.com">
            </div>
        </div>

        <div class="form-group">
            <label for="phone">📞 Phone Number *</label>
            <div class="input-wrapper">
                <span class="input-icon">📞</span>
                <input type="tel" id="phone" name="phone" pattern="[0-9]{10}" required placeholder="10-digit mobile number">
            </div>
            <small>10-digit mobile number (e.g., 9876543210)</small>
        </div>

        <div class="form-group">
            <label for="membershipId">🎫 Membership Type *</label>
            <div class="input-wrapper">
                <span class="input-icon">🎫</span>
                <select id="membershipId" name="membershipId" required>
                    <option value="">Select Membership Plan</option>
                    <% if (memberships != null) {
                        for (Membership m : memberships) { %>
                    <option value="<%= m.getMembershipId() %>"><%= m.getType() %> - Max: <%= m.getMaxBooks() %> books, <%= m.getDurationDays() %> days loan</option>
                    <%   }
                    } %>
                </select>
            </div>
        </div>

        <button type="submit" class="btn btn-primary">
            📝 Create Account
        </button>
    </form>

    <div class="form-footer">
        <p>Already have an account? <a href="login">Login here</a></p>
    </div>
</div>

<script>
    // Password strength checker
    const passwordInput = document.getElementById('password');
    const strengthDiv = document.getElementById('passwordStrength');

    function checkPasswordStrength(password) {
        let strength = 0;

        if (password.length >= 6) strength++;
        if (password.length >= 8) strength++;
        if (/[A-Z]/.test(password)) strength++;
        if (/[0-9]/.test(password)) strength++;
        if (/[^A-Za-z0-9]/.test(password)) strength++;

        return strength;
    }

    function getStrengthText(strength) {
        if (strength === 0) return { text: 'Very Weak', color: '#dc2626', width: '20%' };
        if (strength === 1) return { text: 'Weak', color: '#f59e0b', width: '40%' };
        if (strength === 2) return { text: 'Fair', color: '#fbbf24', width: '60%' };
        if (strength === 3) return { text: 'Good', color: '#10b981', width: '80%' };
        return { text: 'Strong', color: '#059669', width: '100%' };
    }

    passwordInput.addEventListener('input', function() {
        const password = this.value;
        const strength = checkPasswordStrength(password);
        const strengthInfo = getStrengthText(strength);

        strengthDiv.innerHTML = `
            <div class="strength-bar">
                <div class="strength-fill" style="width: ${strengthInfo.width}; background: ${strengthInfo.color};"></div>
            </div>
            <div class="strength-text" style="color: ${strengthInfo.color};">${strengthInfo.text}</div>
        `;
    });

    function validateRegistration() {
        var username = document.getElementById("username").value;
        var password = document.getElementById("password").value;
        var confirmPassword = document.getElementById("confirmPassword").value;
        var email = document.getElementById("email").value;
        var phone = document.getElementById("phone").value;
        var membershipId = document.getElementById("membershipId").value;

        // Username validation
        if (username.length < 3) {
            alert("Username must be at least 3 characters long!");
            document.getElementById("username").focus();
            return false;
        }

        // Password validation
        if (password.length < 6) {
            alert("Password must be at least 6 characters long!");
            document.getElementById("password").focus();
            return false;
        }

        // Password match
        if (password !== confirmPassword) {
            alert("Passwords do not match!");
            document.getElementById("confirmPassword").focus();
            return false;
        }

        // Email validation
        var emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (!emailPattern.test(email)) {
            alert("Please enter a valid email address!");
            document.getElementById("email").focus();
            return false;
        }

        // Phone validation
        var phonePattern = /^[0-9]{10}$/;
        if (!phonePattern.test(phone)) {
            alert("Please enter a valid 10-digit phone number!");
            document.getElementById("phone").focus();
            return false;
        }

        // Membership validation
        if (!membershipId) {
            alert("Please select a membership type!");
            document.getElementById("membershipId").focus();
            return false;
        }

        return true;
    }

    // Auto-focus on username field
    document.getElementById('username').focus();

    // Real-time password match indicator
    const confirmInput = document.getElementById('confirmPassword');
    confirmInput.addEventListener('input', function() {
        const password = passwordInput.value;
        const confirm = this.value;

        if (confirm.length > 0) {
            if (password !== confirm) {
                this.style.borderColor = '#dc2626';
            } else {
                this.style.borderColor = '#10b981';
            }
        } else {
            this.style.borderColor = '#e2e8f0';
        }
    });

    // Add loading effect on form submission
    const form = document.querySelector('.register-form');
    const submitBtn = document.querySelector('.btn-primary');

    form.addEventListener('submit', function() {
        if (submitBtn && validateRegistration()) {
            submitBtn.innerHTML = '⏳ Creating Account...';
            submitBtn.disabled = true;
        }
    });
</script>
</body>
</html>