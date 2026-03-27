<%--&lt;%&ndash;--%>
<%--  Created by IntelliJ IDEA.--%>
<%--  User: TanishqVijwal--%>
<%--  Date: 27-03-2026--%>
<%--  Time: 20:53--%>
<%--  To change this template use File | Settings | File Templates.--%>
<%--&ndash;%&gt;--%>
<%--<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>--%>
<%--<%@ page import="com.library.model.User, com.library.model.Book" %>--%>
<%--<%--%>
<%--    User user = (User) session.getAttribute("user");--%>
<%--    if (user == null) {--%>
<%--        response.sendRedirect(request.getContextPath() + "/login");--%>
<%--        return;--%>
<%--    }--%>

<%--    Book book = (Book) request.getAttribute("book");--%>
<%--    if (book == null) {--%>
<%--        response.sendRedirect("searchBooks");--%>
<%--        return;--%>
<%--    }--%>
<%--%>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="en">--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <meta name="viewport" content="width=device-width, initial-scale=1.0">--%>
<%--    <title>Confirm Book Request - Library Management System</title>--%>
<%--    <link rel="stylesheet" href="../css/style.css">--%>
<%--    <style>--%>
<%--        .confirmation-container {--%>
<%--            max-width: 600px;--%>
<%--            margin: 50px auto;--%>
<%--            background: white;--%>
<%--            padding: 30px;--%>
<%--            border-radius: 10px;--%>
<%--            box-shadow: 0 5px 15px rgba(0,0,0,0.1);--%>
<%--        }--%>
<%--        .book-details {--%>
<%--            background: #f7fafc;--%>
<%--            padding: 20px;--%>
<%--            border-radius: 8px;--%>
<%--            margin: 20px 0;--%>
<%--        }--%>
<%--        .info-box {--%>
<%--            background: #e3f2fd;--%>
<%--            padding: 15px;--%>
<%--            border-radius: 8px;--%>
<%--            margin: 20px 0;--%>
<%--            border-left: 4px solid #2196f3;--%>
<%--        }--%>
<%--        .warning-box {--%>
<%--            background: #fff3e0;--%>
<%--            padding: 15px;--%>
<%--            border-radius: 8px;--%>
<%--            margin: 20px 0;--%>
<%--            border-left: 4px solid #ff9800;--%>
<%--        }--%>
<%--        .button-group {--%>
<%--            display: flex;--%>
<%--            gap: 10px;--%>
<%--            margin-top: 20px;--%>
<%--        }--%>
<%--        .btn-cancel {--%>
<%--            background: #6c757d;--%>
<%--        }--%>
<%--        .btn-cancel:hover {--%>
<%--            background: #5a6268;--%>
<%--        }--%>
<%--        .book-title {--%>
<%--            color: #4361ee;--%>
<%--            font-size: 1.5rem;--%>
<%--            margin-bottom: 10px;--%>
<%--        }--%>
<%--        .detail-row {--%>
<%--            margin: 10px 0;--%>
<%--            padding: 5px 0;--%>
<%--            border-bottom: 1px solid #e2e8f0;--%>
<%--        }--%>
<%--        .detail-label {--%>
<%--            font-weight: bold;--%>
<%--            display: inline-block;--%>
<%--            width: 120px;--%>
<%--            color: #4a5568;--%>
<%--        }--%>
<%--        .detail-value {--%>
<%--            color: #2d3748;--%>
<%--        }--%>
<%--        h2 {--%>
<%--            text-align: center;--%>
<%--            color: #2d3748;--%>
<%--        }--%>
<%--        .membership-info {--%>
<%--            background: #e8f5e9;--%>
<%--            border-left-color: #4caf50;--%>
<%--        }--%>
<%--        .current-books {--%>
<%--            background: #fff3e0;--%>
<%--            border-left-color: #ff9800;--%>
<%--        }--%>
<%--    </style>--%>
<%--</head>--%>
<%--<body>--%>
<%--<div class="dashboard">--%>
<%--    <nav class="sidebar">--%>
<%--        <div class="sidebar-header">--%>
<%--            <h3>Library User</h3>--%>
<%--            <p><%= user.getName() %></p>--%>
<%--        </div>--%>
<%--        <ul class="nav-links">--%>
<%--            <li><a href="dashboard">Dashboard</a></li>--%>
<%--            <li><a href="searchBooks">Search Books</a></li>--%>
<%--            <li><a href="myBooks">My Books</a></li>--%>
<%--            <li><a href="payFine">Pay Fine</a></li>--%>
<%--            <li><a href="../logout">Logout</a></li>--%>
<%--        </ul>--%>
<%--    </nav>--%>

<%--    <main class="main-content">--%>
<%--        <div class="confirmation-container">--%>
<%--            <h2>📖 Confirm Book Request</h2>--%>

<%--            <% if (request.getAttribute("error") != null) { %>--%>
<%--            <div class="alert alert-danger"><%= request.getAttribute("error") %></div>--%>
<%--            <% } %>--%>

<%--            <div class="book-details">--%>
<%--                <h3 class="book-title"><%= book.getTitle() %></h3>--%>
<%--                <div class="detail-row">--%>
<%--                    <span class="detail-label">Author:</span>--%>
<%--                    <span class="detail-value"><%= book.getAuthor() %></span>--%>
<%--                </div>--%>
<%--                <div class="detail-row">--%>
<%--                    <span class="detail-label">ISBN:</span>--%>
<%--                    <span class="detail-value"><%= book.getIsbn() != null ? book.getIsbn() : "N/A" %></span>--%>
<%--                </div>--%>
<%--                <div class="detail-row">--%>
<%--                    <span class="detail-label">Category:</span>--%>
<%--                    <span class="detail-value"><%= book.getCategory() %></span>--%>
<%--                </div>--%>
<%--                <div class="detail-row">--%>
<%--                    <span class="detail-label">Available Copies:</span>--%>
<%--                    <span class="detail-value badge badge-success"><%= book.getAvailableCount() %></span>--%>
<%--                </div>--%>
<%--            </div>--%>

<%--            <div class="info-box membership-info">--%>
<%--                <h4>📋 Your Membership Details</h4>--%>
<%--                <div class="detail-row">--%>
<%--                    <span class="detail-label">Membership:</span>--%>
<%--                    <span class="detail-value"><%= user.getMembership() != null ? user.getMembership().getType() : "Not Assigned" %></span>--%>
<%--                </div>--%>
<%--                <div class="detail-row">--%>
<%--                    <span class="detail-label">Max Books Allowed:</span>--%>
<%--                    <span class="detail-value"><%= user.getMembership() != null ? user.getMembership().getMaxBooks() : 0 %></span>--%>
<%--                </div>--%>
<%--                <div class="detail-row">--%>
<%--                    <span class="detail-label">Loan Period:</span>--%>
<%--                    <span class="detail-value"><%= user.getMembership() != null ? user.getMembership().getDurationDays() : 0 %> days</span>--%>
<%--                </div>--%>
<%--                <div class="detail-row">--%>
<%--                    <span class="detail-label">Late Fine:</span>--%>
<%--                    <span class="detail-value">₹<%= user.getMembership() != null ? user.getMembership().getFinePerDay() : 0 %> per day</span>--%>
<%--                </div>--%>
<%--            </div>--%>

<%--            <div class="warning-box">--%>
<%--                <h4>⚠️ Please Note:</h4>--%>
<%--                <ul style="margin-left: 20px; margin-bottom: 0;">--%>
<%--                    <li>Your request will be reviewed by the admin</li>--%>
<%--                    <li>You will be notified once approved</li>--%>
<%--                    <li>Books must be returned within the loan period to avoid fines</li>--%>
<%--                    <li>You can track your requests in "My Books" section</li>--%>
<%--                    <li>You cannot request a book you already have issued</li>--%>
<%--                </ul>--%>
<%--            </div>--%>

<%--            <!-- ✅ Form that connects to IssueRequestServlet.doPost() -->--%>
<%--            <div class="button-group">--%>
<%--                <form action="requestIssue" method="post">--%>
<%--                    <input type="hidden" name="bookId" value="<%= book.getBookId() %>">--%>
<%--                    <button type="submit" class="btn btn-primary" onclick="return confirm('Are you sure you want to request this book?')">--%>
<%--                        ✅ Confirm Request--%>
<%--                    </button>--%>
<%--                </form>--%>
<%--                <a href="searchBooks" class="btn btn-cancel">❌ Cancel</a>--%>
<%--            </div>--%>
<%--        </div>--%>
<%--    </main>--%>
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
<%@ page import="com.library.model.User, com.library.model.Book" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }

    Book book = (Book) request.getAttribute("book");
    if (book == null) {
        response.sendRedirect("searchBooks");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Confirm Book Request - Library Management System</title>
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
            margin-bottom: 8px;
        }

        .sidebar-header p {
            font-size: 0.85rem;
            color: #a0aec0;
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
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

        .confirmation-container {
            max-width: 700px;
            width: 100%;
            background: white;
            border-radius: 24px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            overflow: hidden;
            animation: fadeInUp 0.4s ease;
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

        .confirmation-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 25px 30px;
            text-align: center;
        }

        .confirmation-header h2 {
            color: white;
            font-size: 1.8rem;
            margin: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .confirmation-body {
            padding: 30px;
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

        .alert-danger {
            background: #fee2e2;
            color: #991b1b;
            border-left: 4px solid #dc2626;
        }

        .book-details {
            background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);
            border-radius: 20px;
            padding: 25px;
            margin-bottom: 25px;
            border: 1px solid #e2e8f0;
        }

        .book-title {
            font-size: 1.5rem;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .detail-row {
            display: flex;
            padding: 12px 0;
            border-bottom: 1px solid #e2e8f0;
        }

        .detail-row:last-child {
            border-bottom: none;
        }

        .detail-label {
            font-weight: 600;
            width: 140px;
            color: #475569;
        }

        .detail-value {
            color: #1e293b;
            flex: 1;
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

        .info-box {
            padding: 20px;
            border-radius: 16px;
            margin-bottom: 20px;
            border-left: 4px solid;
        }

        .info-box h4 {
            font-size: 1rem;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .membership-info {
            background: #eef2ff;
            border-left-color: #667eea;
        }

        .warning-box {
            background: #fef3c7;
            border-left-color: #f59e0b;
        }

        .warning-box ul {
            margin-left: 20px;
            color: #92400e;
        }

        .warning-box li {
            margin: 8px 0;
            font-size: 0.85rem;
        }

        .button-group {
            display: flex;
            gap: 15px;
            margin-top: 25px;
            justify-content: flex-end;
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

        .btn-cancel {
            background: #e2e8f0;
            color: #475569;
        }

        .btn-cancel:hover {
            background: #cbd5e1;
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
            .confirmation-container {
                margin: 20px;
            }
            .detail-row {
                flex-direction: column;
                gap: 5px;
            }
            .detail-label {
                width: auto;
            }
            .button-group {
                flex-direction: column;
            }
            .btn {
                justify-content: center;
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
        }

        .availability-high {
            font-weight: 600;
            color: #10b981;
        }
    </style>
</head>
<body>
<div class="dashboard">
    <nav class="sidebar">
        <div class="sidebar-header">
            <h3>📚 Library User</h3>
            <p>👤 <%= user.getName() %></p>
        </div>
        <ul class="nav-links">
            <li><a href="dashboard">📊 Dashboard</a></li>
            <li><a href="searchBooks">🔍 Search Books</a></li>
            <li><a href="myBooks">📖 My Books</a></li>
            <li><a href="payFine">💰 Pay Fine</a></li>
            <li><a href="../logout">🚪 Logout</a></li>
        </ul>
    </nav>

    <main class="main-content">
        <div class="confirmation-container">
            <div class="confirmation-header">
                <h2>
                    <span>📖</span> Confirm Book Request
                </h2>
            </div>
            <div class="confirmation-body">
                <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-danger">
                    <span>⚠️</span> <%= request.getAttribute("error") %>
                </div>
                <% } %>

                <div class="book-details">
                    <div class="book-title">
                        <span>📚</span> <%= book.getTitle() %>
                    </div>
                    <div class="detail-row">
                        <span class="detail-label">✍️ Author:</span>
                        <span class="detail-value"><%= book.getAuthor() %></span>
                    </div>
                    <div class="detail-row">
                        <span class="detail-label">🔢 ISBN:</span>
                        <span class="detail-value"><%= book.getIsbn() != null ? book.getIsbn() : "N/A" %></span>
                    </div>
                    <div class="detail-row">
                        <span class="detail-label">📂 Category:</span>
                        <span class="detail-value"><%= book.getCategory() %></span>
                    </div>
                    <div class="detail-row">
                        <span class="detail-label">✅ Available Copies:</span>
                        <span class="detail-value">
                            <span class="badge badge-success">📚 <%= book.getAvailableCount() %> copy(s) available</span>
                        </span>
                    </div>
                </div>

                <div class="info-box membership-info">
                    <h4>
                        <span>🎫</span> Your Membership Details
                    </h4>
                    <div class="detail-row">
                        <span class="detail-label">Membership Type:</span>
                        <span class="detail-value"><%= user.getMembership() != null ? user.getMembership().getType() : "Standard Member" %></span>
                    </div>
                    <div class="detail-row">
                        <span class="detail-label">Max Books Allowed:</span>
                        <span class="detail-value"><%= user.getMembership() != null ? user.getMembership().getMaxBooks() : 5 %></span>
                    </div>
                    <div class="detail-row">
                        <span class="detail-label">Loan Period:</span>
                        <span class="detail-value"><%= user.getMembership() != null ? user.getMembership().getDurationDays() : 14 %> days</span>
                    </div>
                    <div class="detail-row">
                        <span class="detail-label">Late Fine:</span>
                        <span class="detail-value">₹<%= user.getMembership() != null ? user.getMembership().getFinePerDay() : 5 %> per day</span>
                    </div>
                </div>

                <div class="info-box warning-box">
                    <h4>
                        <span>⚠️</span> Please Note:
                    </h4>
                    <ul>
                        <li>✓ Your request will be reviewed by the admin</li>
                        <li>✓ You will be notified once approved</li>
                        <li>✓ Books must be returned within the loan period to avoid fines</li>
                        <li>✓ You can track your requests in "My Books" section</li>
                        <li>✓ You cannot request a book you already have issued</li>
                    </ul>
                </div>

                <div class="button-group">
                    <form action="requestIssue" method="post">
                        <input type="hidden" name="bookId" value="<%= book.getBookId() %>">
                        <button type="submit" class="btn btn-primary" onclick="return confirm('Are you sure you want to request this book?')">
                            ✅ Confirm Request
                        </button>
                    </form>
                    <a href="searchBooks" class="btn btn-cancel">❌ Cancel</a>
                </div>
            </div>
        </div>
    </main>
</div>
</body>
</html>