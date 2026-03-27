<%--`<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>--%>
<%--<%@ page import="com.library.model.User" %>--%>
<%--<%--%>
<%--    User user = (User) session.getAttribute("user");--%>
<%--    if (user == null || !"admin".equals(user.getRole())) {--%>
<%--        response.sendRedirect(request.getContextPath() + "/login");--%>
<%--        return;--%>
<%--    }--%>
<%--%>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="en">--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <meta name="viewport" content="width=device-width, initial-scale=1.0">--%>
<%--    <title>Admin Dashboard - Library Management System</title>--%>
<%--    <link rel="stylesheet" href="../css/style.css">--%>
<%--</head>--%>
<%--<body>--%>
<%--<div class="dashboard">--%>
<%--    <nav class="sidebar">--%>
<%--        <div class="sidebar-header">--%>
<%--            <h3>Library Admin</h3>--%>
<%--        </div>--%>
<%--        <ul class="nav-links">--%>
<%--            <li><a href="dashboard" class="active">Dashboard</a></li>--%>
<%--            <li><a href="manageBooks">Manage Books</a></li>--%>
<%--            <li><a href="manageUsers">Manage Users</a></li>--%>
<%--            <li><a href="manageRequests">Manage Requests</a></li>--%>
<%--            <li><a href="reports">Reports</a></li>--%>
<%--            <li><a href="../logout">Logout</a></li>--%>
<%--        </ul>--%>
<%--    </nav>--%>

<%--    <main class="main-content">--%>
<%--        <header>--%>
<%--            <h1>Admin Dashboard</h1>--%>
<%--            <p>Welcome, <%= user.getName() %></p>--%>
<%--            <b></b>--%>
<%--        </header>--%>

<%--        <div class="stats-grid">--%>
<%--            <div class="stat-card">--%>
<%--                <h3>Total Books</h3>--%>
<%--                <p class="stat-number"><%= request.getAttribute("totalBooks") %></p>--%>
<%--            </div>--%>
<%--            <div class="stat-card">--%>
<%--                <h3>Total Users</h3>--%>
<%--                <p class="stat-number"><%= request.getAttribute("totalUsers") %></p>--%>
<%--            </div>--%>
<%--            <div class="stat-card">--%>
<%--                <h3>Pending Requests</h3>--%>
<%--                <p class="stat-number"><%= request.getAttribute("pendingRequests") %></p>--%>
<%--            </div>--%>
<%--            <div class="stat-card">--%>
<%--                <h3>Overdue Books</h3>--%>
<%--                <p class="stat-number"><%= request.getAttribute("overdueBooks") %></p>--%>
<%--            </div>--%>
<%--        </div>--%>

<%--        <div class="quick-actions">--%>
<%--            <h2>Quick Actions</h2>--%>
<%--            <div class="action-buttons">--%>
<%--                <a href="manageBooks?action=add" class="btn btn-primary">Add New Book</a>--%>
<%--                <a href="manageUsers?action=add" class="btn btn-secondary">Add New User</a>--%>
<%--                <a href="manageRequests" class="btn btn-info">View Requests</a>--%>
<%--            </div>--%>
<%--        </div>--%>
<%--    </main>--%>
<%--</div>--%>
<%--</body>--%>
<%--</html>`--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.library.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Library Management System</title>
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
        }

        header h1 {
            font-size: 1.8rem;
            color: #1a2a3a;
            margin-bottom: 8px;
        }

        header p {
            color: #6c757d;
            font-size: 1rem;
        }

        header p span {
            background: #e9ecef;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 0.85rem;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
            gap: 25px;
            margin-bottom: 35px;
        }

        .stat-card {
            background: white;
            padding: 25px;
            border-radius: 20px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.08);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            border: 1px solid rgba(0,0,0,0.05);
            cursor: pointer;
        }

        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 30px rgba(0,0,0,0.1);
        }

        .stat-card h3 {
            font-size: 0.9rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            color: #6c757d;
            margin-bottom: 15px;
        }

        .stat-number {
            font-size: 2.5rem;
            font-weight: 700;
            color: #1a2a3a;
            margin: 0;
        }

        .quick-actions {
            background: white;
            padding: 25px 30px;
            border-radius: 20px;
            margin-bottom: 0;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }

        .quick-actions h2 {
            font-size: 1.3rem;
            color: #1a2a3a;
            margin-bottom: 20px;
        }

        .action-buttons {
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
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

        .btn-info {
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
            color: white;
            box-shadow: 0 4px 10px rgba(79,172,254,0.3);
        }

        .btn-info:hover {
            transform: translateY(-2px);
        }

        @media (max-width: 768px) {
            .sidebar {
                width: 240px;
            }
            .main-content {
                margin-left: 240px;
                padding: 20px;
            }
            .stats-grid {
                grid-template-columns: 1fr;
            }
        }

        /* Modal Styles */
        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.5);
            backdrop-filter: blur(4px);
            z-index: 1000;
            justify-content: center;
            align-items: center;
        }

        .modal-content {
            background: white;
            border-radius: 24px;
            width: 90%;
            max-width: 550px;
            max-height: 85vh;
            overflow-y: auto;
            animation: fadeInUp 0.3s ease;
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

        .modal-header {
            background: linear-gradient(135deg, #1a2a3a 0%, #0f1a24 100%);
            padding: 20px 25px;
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .modal-header h3 {
            margin: 0;
            font-size: 1.3rem;
        }

        .close-modal {
            background: none;
            border: none;
            color: white;
            font-size: 1.8rem;
            cursor: pointer;
            line-height: 1;
            opacity: 0.8;
        }

        .close-modal:hover {
            opacity: 1;
        }

        .modal-body {
            padding: 25px;
        }

        .form-group {
            margin-bottom: 18px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #1e293b;
            font-size: 0.85rem;
        }

        .form-group input, .form-group select, .form-group textarea {
            width: 100%;
            padding: 12px 14px;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            font-size: 0.9rem;
            transition: all 0.2s;
        }

        .form-group input:focus, .form-group select:focus, .form-group textarea:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102,126,234,0.1);
        }

        .form-actions {
            display: flex;
            gap: 12px;
            justify-content: flex-end;
            margin-top: 25px;
        }

        .btn-submit {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            padding: 12px 28px;
            border-radius: 30px;
            cursor: pointer;
            font-weight: 600;
        }

        .btn-cancel {
            background: #f1f5f9;
            color: #475569;
            border: none;
            padding: 12px 28px;
            border-radius: 30px;
            cursor: pointer;
            font-weight: 600;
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
            <li><a href="dashboard" class="active">📊 Dashboard</a></li>
            <li><a href="manageBooks">📖 Manage Books</a></li>
            <li><a href="manageUsers">👥 Manage Users</a></li>
            <li><a href="manageRequests">📋 Manage Requests</a></li>
            <li><a href="reports">📈 Reports</a></li>
            <li><a href="../logout">🚪 Logout</a></li>
        </ul>
    </nav>

    <main class="main-content">
        <header>
            <h1>Admin Dashboard</h1>
            <p>Welcome, <%= user.getName() %> <span>Administrator</span></p>
        </header>

        <div class="stats-grid">
            <div class="stat-card">
                <h3>📚 Total Books</h3>
                <p class="stat-number"><%= request.getAttribute("totalBooks") %></p>
            </div>
            <div class="stat-card">
                <h3>👥 Total Users</h3>
                <p class="stat-number"><%= request.getAttribute("totalUsers") %></p>
            </div>
            <div class="stat-card">
                <h3>⏳ Pending Requests</h3>
                <p class="stat-number"><%= request.getAttribute("pendingRequests") %></p>
            </div>
            <div class="stat-card">
                <h3>⚠️ Overdue Books</h3>
                <p class="stat-number"><%= request.getAttribute("overdueBooks") %></p>
            </div>
        </div>

        <div class="quick-actions">
            <h2>⚡ Quick Actions</h2>
            <div class="action-buttons">
                <button class="btn btn-primary" onclick="openAddModal()">➕ Add New Book</button>
                <a href="manageUsers?action=add" class="btn btn-secondary">👤 Add New User</a>
                <a href="manageRequests" class="btn btn-info">📋 View Requests</a>
            </div>
        </div>
    </main>
</div>

<!-- Add Product Modal -->
<div id="addModal" class="modal">
    <div class="modal-content">
        <div class="modal-header">
            <h3>➕ Add New Book</h3>
            <button class="close-modal" onclick="closeAddModal()">&times;</button>
        </div>
        <div class="modal-body">
            <form action="manageBooks" method="post">
                <input type="hidden" name="action" value="add">

                <div class="form-group">
                    <label for="title">Title</label>
                    <input type="text" id="title" name="title" required>
                </div>

                <div class="form-group">
                    <label for="author">Author</label>
                    <input type="text" id="author" name="author" required>
                </div>

                <div class="form-group">
                    <label for="isbn">ISBN</label>
                    <input type="text" id="isbn" name="isbn">
                </div>

                <div class="form-group">
                    <label for="category">Category</label>
                    <select id="category" name="category">
                        <option value="Fiction">Fiction</option>
                        <option value="Non-Fiction">Non-Fiction</option>
                        <option value="Science">Science</option>
                        <option value="Technology">Technology</option>
                    </select>
                </div>

                <div class="form-group">
                    <label for="quantity">Quantity</label>
                    <input type="number" id="quantity" name="quantity" required min="1" value="1">
                </div>

                <div class="form-group">
                    <label for="description">Description</label>
                    <textarea id="description" name="description" rows="3"></textarea>
                </div>

                <div class="form-actions">
                    <button type="button" class="btn-cancel" onclick="closeAddModal()">Cancel</button>
                    <button type="submit" class="btn-submit">Add Book</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
    function openAddModal() {
        document.getElementById('addModal').style.display = 'flex';
    }

    function closeAddModal() {
        document.getElementById('addModal').style.display = 'none';
    }

    window.onclick = function(event) {
        var modal = document.getElementById('addModal');
        if (event.target === modal) {
            closeAddModal();
        }
    }
</script>
</body>
</html>