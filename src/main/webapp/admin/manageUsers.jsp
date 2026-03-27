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
<%--    List<User> users = (List<User>) request.getAttribute("users");--%>
<%--    List<Membership> memberships = (List<Membership>) request.getAttribute("memberships");--%>
<%--%>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="en">--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <meta name="viewport" content="width=device-width, initial-scale=1.0">--%>
<%--    <title>Manage Users - Library Management System</title>--%>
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
<%--            <h1>Manage Users</h1>--%>
<%--            <a href="manageUsers?action=add" class="btn btn-primary">Add New User</a>--%>
<%--        </header>--%>

<%--        <div class="table-container">--%>
<%--            <table>--%>
<%--                <thead>--%>
<%--                <tr>--%>
<%--                    <th>ID</th>--%>
<%--                    <th>Username</th>--%>
<%--                    <th>Name</th>--%>
<%--                    <th>Email</th>--%>
<%--                    <th>Phone</th>--%>
<%--                    <th>Membership</th>--%>
<%--                    <th>Status</th>--%>
<%--                    <th>Actions</th>--%>
<%--                </tr>--%>
<%--                </thead>--%>
<%--                <tbody>--%>
<%--                <% if (users != null) {--%>
<%--                    for (User u : users) { %>--%>
<%--                <tr>--%>
<%--                    <td><%= u.getUserId() %></td>--%>
<%--                    <td><%= u.getUsername() %></td>--%>
<%--                    <td><%= u.getName() %></td>--%>
<%--                    <td><%= u.getEmail() %></td>--%>
<%--                    <td><%= u.getPhone() %></td>--%>
<%--                    <td>--%>
<%--                        <select onchange="updateMembership(<%= u.getUserId() %>, this.value)">--%>
<%--                            <% if (memberships != null) {--%>
<%--                                for (Membership m : memberships) { %>--%>
<%--                            <option value="<%= m.getMembershipId() %>" <%= u.getMembershipId() == m.getMembershipId() ? "selected" : "" %>>--%>
<%--                                <%= m.getType() %>--%>
<%--                            </option>--%>
<%--                            <%   }--%>
<%--                            } %>--%>
<%--                        </select>--%>
<%--                    </td>--%>
<%--                    <td>--%>
<%--                                        <span class="badge badge-<%= u.getStatus().equals("active") ? "success" : "danger" %>">--%>
<%--                                            <%= u.getStatus() %>--%>
<%--                                        </span>--%>
<%--                    </td>--%>
<%--                    <td>--%>
<%--                        <a href="manageUsers?action=edit&id=<%= u.getUserId() %>" class="btn btn-sm btn-primary">Edit</a>--%>
<%--                        <a href="manageUsers?action=delete&id=<%= u.getUserId() %>" class="btn btn-sm btn-danger" onclick="return confirm('Are you sure you want to delete this user?')">Delete</a>--%>
<%--                    </td>--%>
<%--                </tr>--%>
<%--                <%   }--%>
<%--                } %>--%>
<%--                </tbody>--%>
<%--            </table>--%>
<%--        </div>--%>
<%--    </main>--%>
<%--</div>--%>

<%--<script>--%>
<%--    function updateMembership(userId, membershipId) {--%>
<%--        if (confirm('Are you sure you want to update membership?')) {--%>
<%--            window.location.href = 'manageUsers?action=updateMembership&userId=' + userId + '&membershipId=' + membershipId;--%>
<%--        }--%>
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
<%@ page import="com.library.model.User, com.library.model.Membership, java.util.*" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    List<User> users = (List<User>) request.getAttribute("users");
    List<Membership> memberships = (List<Membership>) request.getAttribute("memberships");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Users - Library Management System</title>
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

        .alert {
            padding: 15px 20px;
            border-radius: 12px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
            animation: slideDown 0.3s ease;
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .alert-success {
            background: #d1fae5;
            color: #065f46;
            border-left: 4px solid #10b981;
        }

        .alert-danger {
            background: #fee2e2;
            color: #991b1b;
            border-left: 4px solid #dc2626;
        }

        .table-container {
            background: white;
            border-radius: 20px;
            padding: 0;
            overflow-x: auto;
            box-shadow: 0 5px 20px rgba(0,0,0,0.08);
        }

        .user-table {
            width: 100%;
            border-collapse: collapse;
        }

        .user-table th {
            background: #f8fafc;
            padding: 18px 16px;
            text-align: left;
            font-weight: 600;
            color: #1e293b;
            border-bottom: 2px solid #e2e8f0;
            font-size: 0.85rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .user-table td {
            padding: 16px;
            border-bottom: 1px solid #eef2f6;
            color: #334155;
        }

        .user-table tr:hover {
            background: #fafcff;
        }

        .user-table tr:last-child td {
            border-bottom: none;
        }

        .btn {
            padding: 8px 20px;
            border-radius: 20px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            border: none;
            cursor: pointer;
            font-size: 0.85rem;
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            box-shadow: 0 2px 5px rgba(102,126,234,0.3);
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(102,126,234,0.4);
        }

        .btn-sm {
            padding: 6px 14px;
            font-size: 0.75rem;
        }

        .btn-edit {
            background: linear-gradient(135deg, #3b82f6 0%, #2563eb 100%);
            color: white;
            margin-right: 8px;
        }

        .btn-edit:hover {
            transform: translateY(-2px);
        }

        .btn-delete {
            background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);
            color: white;
        }

        .btn-delete:hover {
            transform: translateY(-2px);
        }

        .badge {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 30px;
            font-size: 0.75rem;
            font-weight: 600;
        }

        .badge-success {
            background: #d1fae5;
            color: #065f46;
        }

        .badge-danger {
            background: #fee2e2;
            color: #991b1b;
        }

        .membership-select {
            padding: 6px 10px;
            border: 2px solid #e2e8f0;
            border-radius: 8px;
            font-size: 0.85rem;
            background: white;
            cursor: pointer;
            transition: all 0.2s;
        }

        .membership-select:hover {
            border-color: #667eea;
        }

        .membership-select:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102,126,234,0.1);
        }

        .user-id {
            font-weight: 600;
            color: #667eea;
        }

        .username {
            font-weight: 500;
            color: #1e293b;
        }

        .user-name {
            font-weight: 500;
            color: #334155;
        }

        .user-email, .user-phone {
            color: #6c757d;
            font-size: 0.85rem;
        }

        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #94a3b8;
        }

        .empty-state span {
            font-size: 3rem;
            display: block;
            margin-bottom: 15px;
        }

        @media (max-width: 768px) {
            .sidebar {
                width: 240px;
            }
            .main-content {
                margin-left: 240px;
                padding: 20px;
            }
            .user-table th, .user-table td {
                padding: 12px 10px;
                font-size: 0.8rem;
            }
            .btn-sm {
                padding: 4px 10px;
                font-size: 0.7rem;
            }
            .membership-select {
                padding: 4px 6px;
                font-size: 0.75rem;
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
            <h1>👥 Manage Users</h1>
            <a href="manageUsers?action=add" class="btn btn-primary">➕ Add New User</a>
        </header>

        <% if (request.getAttribute("message") != null) { %>
        <div class="alert alert-success">
            <span>✅</span> <%= request.getAttribute("message") %>
        </div>
        <% } %>
        <% if (request.getAttribute("error") != null) { %>
        <div class="alert alert-danger">
            <span>⚠️</span> <%= request.getAttribute("error") %>
        </div>
        <% } %>

        <div class="table-container">
            <table class="user-table">
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Username</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Phone</th>
                    <th>Membership</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <% if (users != null && !users.isEmpty()) {
                    for (User u : users) { %>
                <tr>
                    <td class="user-id">#<%= u.getUserId() %></td>
                    <td class="username">@<%= u.getUsername() %></td>
                    <td class="user-name">👤 <%= u.getName() %></td>
                    <td class="user-email">📧 <%= u.getEmail() %></td>
                    <td class="user-phone">📞 <%= u.getPhone() %></td>
                    <td>
                        <select class="membership-select" onchange="updateMembership(<%= u.getUserId() %>, this.value)">
                            <% if (memberships != null) {
                                for (Membership m : memberships) { %>
                            <option value="<%= m.getMembershipId() %>" <%= u.getMembershipId() == m.getMembershipId() ? "selected" : "" %>>
                                <%= m.getType() %>
                            </option>
                            <%   }
                            } %>
                        </select>
                    </td>
                    <td>
                            <span class="badge badge-<%= u.getStatus().equals("active") ? "success" : "danger" %>">
                                <%= u.getStatus().equals("active") ? "🟢 Active" : "🔴 Inactive" %>
                            </span>
                    </td>
                    <td>
                        <a href="manageUsers?action=edit&id=<%= u.getUserId() %>" class="btn btn-sm btn-edit">✏️ Edit</a>
                        <a href="manageUsers?action=delete&id=<%= u.getUserId() %>" class="btn btn-sm btn-delete" onclick="return confirm('Are you sure you want to delete this user? This action cannot be undone.')">🗑️ Delete</a>
                    </td>
                </tr>
                <%   }
                } else { %>
                <tr>
                    <td colspan="8" class="empty-state">
                        <span>👥</span>
                        <p>No users found in the system</p>
                        <a href="manageUsers?action=add" class="btn btn-primary" style="margin-top: 15px;">➕ Add Your First User</a>
                    </td>
                </tr>
                <% } %>
                </tbody>
            </table>
        </div>
    </main>
</div>

<script>
    function updateMembership(userId, membershipId) {
        if (confirm('Are you sure you want to update this user\'s membership?')) {
            window.location.href = 'manageUsers?action=updateMembership&userId=' + userId + '&membershipId=' + membershipId;
        } else {
            // Reload the page to reset the select to its original value
            location.reload();
        }
    }

    // Auto-hide alerts after 5 seconds
    setTimeout(function() {
        const alerts = document.querySelectorAll('.alert');
        alerts.forEach(function(alert) {
            alert.style.transition = 'opacity 0.5s';
            alert.style.opacity = '0';
            setTimeout(function() {
                if(alert.parentNode) alert.remove();
            }, 500);
        });
    }, 5000);
</script>
</body>
</html>