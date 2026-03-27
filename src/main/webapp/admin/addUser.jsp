<%--&lt;%&ndash;--%>
<%--  Created by IntelliJ IDEA.--%>
<%--  User: TanishqVijwal--%>
<%--  Date: 27-03-2026--%>
<%--  Time: 20:53--%>
<%--  To change this template use File | Settings | File Templates.--%>
<%--&ndash;%&gt;--%>
<%--<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>--%>
<%--<%@ page import="com.library.model.User, com.library.model.Membership, java.util.*" %>--%>
<%--<%--%>
<%--    User user = (User) session.getAttribute("user");--%>
<%--    if (user == null || !"admin".equals(user.getRole())) {--%>
<%--        response.sendRedirect(request.getContextPath() + "/login");--%>
<%--        return;--%>
<%--    }--%>
<%--    List<Membership> memberships = (List<Membership>) request.getAttribute("memberships");--%>
<%--%>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="en">--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <meta name="viewport" content="width=device-width, initial-scale=1.0">--%>
<%--    <title>Add User - Library Management System</title>--%>
<%--    <link rel="stylesheet" href="../css/style.css">--%>
<%--</head>--%>
<%--<body>--%>
<%--<div class="dashboard">--%>
<%--    <nav class="sidebar">--%>
<%--        <div class="sidebar-header">--%>
<%--            <h3>Library Admin</h3>--%>
<%--        </div>--%>
<%--        <ul class="nav-links">--%>
<%--            <li><a href="dashboard">Dashboard</a></li>--%>
<%--            <li><a href="manageBooks">Manage Books</a></li>--%>
<%--            <li><a href="manageUsers" class="active">Manage Users</a></li>--%>
<%--            <li><a href="manageRequests">Manage Requests</a></li>--%>
<%--            <li><a href="reports">Reports</a></li>--%>
<%--            <li><a href="../logout">Logout</a></li>--%>
<%--        </ul>--%>
<%--    </nav>--%>

<%--    <main class="main-content">--%>
<%--        <header>--%>
<%--            <h1>Add New User</h1>--%>
<%--            <a href="manageUsers" class="btn btn-secondary">Back to List</a>--%>
<%--        </header>--%>

<%--        <div class="form-container">--%>
<%--            <form action="manageUsers" method="post" class="user-form" onsubmit="return validateForm('userForm')">--%>
<%--                <input type="hidden" name="action" value="add">--%>

<%--                <div class="form-group">--%>
<%--                    <label for="username">Username *</label>--%>
<%--                    <input type="text" id="username" name="username" required>--%>
<%--                </div>--%>

<%--                <div class="form-group">--%>
<%--                    <label for="password">Password *</label>--%>
<%--                    <input type="password" id="password" name="password" required>--%>
<%--                </div>--%>

<%--                <div class="form-group">--%>
<%--                    <label for="name">Full Name *</label>--%>
<%--                    <input type="text" id="name" name="name" required>--%>
<%--                </div>--%>

<%--                <div class="form-group">--%>
<%--                    <label for="email">Email *</label>--%>
<%--                    <input type="email" id="email" name="email" required>--%>
<%--                </div>--%>

<%--                <div class="form-group">--%>
<%--                    <label for="phone">Phone *</label>--%>
<%--                    <input type="tel" id="phone" name="phone" pattern="[0-9]{10}" required>--%>
<%--                </div>--%>

<%--                <div class="form-group">--%>
<%--                    <label for="membershipId">Membership Type *</label>--%>
<%--                    <select id="membershipId" name="membershipId" required>--%>
<%--                        <option value="">Select Membership</option>--%>
<%--                        <% if (memberships != null) {--%>
<%--                            for (Membership m : memberships) { %>--%>
<%--                        <option value="<%= m.getMembershipId() %>"><%= m.getType() %> (Max: <%= m.getMaxBooks() %> books, <%= m.getDurationDays() %> days)</option>--%>
<%--                        <%   }--%>
<%--                        } %>--%>
<%--                    </select>--%>
<%--                </div>--%>

<%--                <button type="submit" class="btn btn-primary">Add User</button>--%>
<%--            </form>--%>
<%--        </div>--%>
<%--    </main>--%>
<%--</div>--%>

<%--<script src="../js/script.js"></script>--%>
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
<%@ page import="com.library.model.User, com.library.model.Membership, java.util.*" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    List<Membership> memberships = (List<Membership>) request.getAttribute("memberships");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add User - Library Management System</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #e9ecef 100%);
            min-height: 100vh;
        }

        .dashboard {
            display: flex;
            min-height: 100vh;
        }

        .sidebar {
            width: 280px;
            background: linear-gradient(180deg, #1a2a3a 0%, #0f1a24 100%);
            color: white;
            position: fixed;
            height: 100vh;
            overflow-y: auto;
            box-shadow: 2px 0 20px rgba(0,0,0,0.1);
            z-index: 100;
        }

        .sidebar-header {
            padding: 30px 25px;
            border-bottom: 1px solid rgba(255,255,255,0.1);
            margin-bottom: 20px;
        }

        .sidebar-header h3 {
            font-size: 1.6rem;
            font-weight: 600;
            background: linear-gradient(135deg, #fff 0%, #a8c0ff 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .nav-links {
            list-style: none;
            padding: 0 15px;
        }

        .nav-links li {
            margin-bottom: 8px;
        }

        .nav-links li a {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 12px 20px;
            color: #e0e6ed;
            text-decoration: none;
            border-radius: 12px;
            transition: all 0.3s ease;
            font-weight: 500;
        }

        .nav-links li a:hover {
            background: rgba(255,255,255,0.1);
            color: white;
            transform: translateX(5px);
        }

        .nav-links li a.active {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            box-shadow: 0 4px 15px rgba(102,126,234,0.3);
        }

        .main-content {
            flex: 1;
            margin-left: 280px;
            padding: 30px 40px;
        }

        header {
            background: white;
            padding: 25px 30px;
            border-radius: 20px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            margin-bottom: 30px;
            border: 1px solid rgba(0,0,0,0.05);
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }

        header h1 {
            font-size: 1.8rem;
            color: #1a2a3a;
            margin: 0;
        }

        .form-container {
            background: white;
            border-radius: 20px;
            padding: 35px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.08);
        }

        .user-form {
            max-width: 800px;
            margin: 0 auto;
        }

        .form-group {
            margin-bottom: 25px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #1e293b;
            font-size: 0.9rem;
        }

        .form-group input,
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 12px 16px;
            border: 2px solid #e2e8f0;
            border-radius: 12px;
            font-size: 0.95rem;
            transition: all 0.2s;
            font-family: inherit;
        }

        .form-group input:focus,
        .form-group select:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102,126,234,0.1);
        }

        .form-group input:hover,
        .form-group select:hover,
        .form-group textarea:hover {
            border-color: #94a3b8;
        }

        .btn {
            padding: 12px 28px;
            border-radius: 30px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            border: none;
            cursor: pointer;
            font-size: 0.9rem;
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            box-shadow: 0 4px 10px rgba(102,126,234,0.3);
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(102,126,234,0.4);
        }

        .btn-secondary {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
            box-shadow: 0 4px 10px rgba(245,87,108,0.3);
        }

        .btn-secondary:hover {
            transform: translateY(-2px);
        }

        .password-hint {
            font-size: 0.75rem;
            color: #6c757d;
            margin-top: 5px;
            display: block;
        }

        @media (max-width: 768px) {
            .sidebar {
                width: 240px;
            }
            .main-content {
                margin-left: 240px;
                padding: 20px;
            }
            .form-container {
                padding: 20px;
            }
        }

        @media (max-width: 576px) {
            .sidebar {
                transform: translateX(-100%);
                position: fixed;
                transition: transform 0.3s;
            }
            .main-content {
                margin-left: 0;
            }
            header {
                flex-direction: column;
                text-align: center;
            }
        }
    </style>
</head>
<body>
<div class="dashboard">
    <nav class="sidebar">
        <div class="sidebar-header">
            <h3>📚 Library Admin</h3>
        </div>
        <ul class="nav-links">
            <li><a href="dashboard">📊 Dashboard</a></li>
            <li><a href="manageBooks">📖 Manage Books</a></li>
            <li><a href="manageUsers" class="active">👥 Manage Users</a></li>
            <li><a href="manageRequests">📋 Manage Requests</a></li>
            <li><a href="reports">📈 Reports</a></li>
            <li><a href="../logout">🚪 Logout</a></li>
        </ul>
    </nav>

    <main class="main-content">
        <header>
            <h1>➕ Add New User</h1>
            <a href="manageUsers" class="btn btn-secondary">← Back to List</a>
        </header>

        <div class="form-container">
            <form action="manageUsers" method="post" class="user-form" onsubmit="return validateForm()">
                <input type="hidden" name="action" value="add">

                <div class="form-group">
                    <label for="username">👤 Username <span style="color: #ef4444;">*</span></label>
                    <input type="text" id="username" name="username" required placeholder="Enter unique username">
                </div>

                <div class="form-group">
                    <label for="password">🔒 Password <span style="color: #ef4444;">*</span></label>
                    <input type="password" id="password" name="password" required placeholder="Enter password">
                    <small class="password-hint">Password should be at least 6 characters long</small>
                </div>

                <div class="form-group">
                    <label for="confirmPassword">✓ Confirm Password <span style="color: #ef4444;">*</span></label>
                    <input type="password" id="confirmPassword" name="confirmPassword" required placeholder="Re-enter password">
                </div>

                <div class="form-group">
                    <label for="name">👨‍💼 Full Name <span style="color: #ef4444;">*</span></label>
                    <input type="text" id="name" name="name" required placeholder="Enter full name">
                </div>

                <div class="form-group">
                    <label for="email">📧 Email <span style="color: #ef4444;">*</span></label>
                    <input type="email" id="email" name="email" required placeholder="user@example.com">
                </div>

                <div class="form-group">
                    <label for="phone">📞 Phone <span style="color: #ef4444;">*</span></label>
                    <input type="tel" id="phone" name="phone" pattern="[0-9]{10}" required placeholder="10-digit mobile number">
                    <small class="password-hint">Enter 10-digit mobile number</small>
                </div>

                <div class="form-group">
                    <label for="membershipId">🎫 Membership Type <span style="color: #ef4444;">*</span></label>
                    <select id="membershipId" name="membershipId" required>
                        <option value="">Select Membership</option>
                        <% if (memberships != null) {
                            for (Membership m : memberships) { %>
                        <option value="<%= m.getMembershipId() %>"><%= m.getType() %> (Max: <%= m.getMaxBooks() %> books, <%= m.getDurationDays() %> days)</option>
                        <%   }
                        } %>
                    </select>
                </div>

                <div style="display: flex; gap: 15px; justify-content: flex-end; margin-top: 30px;">
                    <button type="reset" class="btn btn-secondary" style="background: #e2e8f0; color: #475569;">Reset</button>
                    <button type="submit" class="btn btn-primary">➕ Add User</button>
                </div>
            </form>
        </div>
    </main>
</div>

<script>
    function validateForm() {
        // Get form values
        var username = document.getElementById('username').value;
        var password = document.getElementById('password').value;
        var confirmPassword = document.getElementById('confirmPassword').value;
        var name = document.getElementById('name').value;
        var email = document.getElementById('email').value;
        var phone = document.getElementById('phone').value;
        var membershipId = document.getElementById('membershipId').value;

        // Validate username
        if (!username.trim()) {
            alert('Please enter a username');
            document.getElementById('username').focus();
            return false;
        }

        if (username.length < 3) {
            alert('Username must be at least 3 characters long');
            document.getElementById('username').focus();
            return false;
        }

        // Validate password
        if (!password) {
            alert('Please enter a password');
            document.getElementById('password').focus();
            return false;
        }

        if (password.length < 6) {
            alert('Password must be at least 6 characters long');
            document.getElementById('password').focus();
            return false;
        }

        // Validate password confirmation
        if (password !== confirmPassword) {
            alert('Passwords do not match');
            document.getElementById('confirmPassword').focus();
            return false;
        }

        // Validate full name
        if (!name.trim()) {
            alert('Please enter full name');
            document.getElementById('name').focus();
            return false;
        }

        // Validate email
        if (!email.trim()) {
            alert('Please enter email address');
            document.getElementById('email').focus();
            return false;
        }

        var emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (!emailPattern.test(email)) {
            alert('Please enter a valid email address');
            document.getElementById('email').focus();
            return false;
        }

        // Validate phone
        if (!phone.trim()) {
            alert('Please enter phone number');
            document.getElementById('phone').focus();
            return false;
        }

        var phonePattern = /^[0-9]{10}$/;
        if (!phonePattern.test(phone)) {
            alert('Please enter a valid 10-digit phone number');
            document.getElementById('phone').focus();
            return false;
        }

        // Validate membership
        if (!membershipId) {
            alert('Please select a membership type');
            document.getElementById('membershipId').focus();
            return false;
        }

        return true;
    }

    // Optional: Add password match validation in real-time
    document.addEventListener('DOMContentLoaded', function() {
        var password = document.getElementById('password');
        var confirmPassword = document.getElementById('confirmPassword');

        function validatePasswordMatch() {
            if (password.value !== confirmPassword.value) {
                confirmPassword.setCustomValidity('Passwords do not match');
            } else {
                confirmPassword.setCustomValidity('');
            }
        }

        password.addEventListener('change', validatePasswordMatch);
        confirmPassword.addEventListener('keyup', validatePasswordMatch);
    });
</script>
</body>
</html>