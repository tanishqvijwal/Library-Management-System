<%--&lt;%&ndash;--%>
<%--  Created by IntelliJ IDEA.--%>
<%--  User: TanishqVijwal--%>
<%--  Date: 27-03-2026--%>
<%--  Time: 20:53--%>
<%--  To change this template use File | Settings | File Templates.--%>
<%--&ndash;%&gt;--%>
<%--<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>--%>
<%--<%@ page import="com.library.model.User, java.util.List, com.library.model.Book" %>--%>
<%--<%--%>
<%--    User user = (User) session.getAttribute("user");--%>
<%--    if (user == null) {--%>
<%--        response.sendRedirect(request.getContextPath() + "/login");--%>
<%--        return;--%>
<%--    }--%>
<%--    List<Book> recentBooks = (List<Book>) request.getAttribute("recentBooks");--%>
<%--%>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="en">--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <meta name="viewport" content="width=device-width, initial-scale=1.0">--%>
<%--    <title>User Dashboard - Library Management System</title>--%>
<%--    <link rel="stylesheet" href="../css/style.css">--%>
<%--</head>--%>
<%--<body>--%>
<%--<div class="dashboard">--%>
<%--    <nav class="sidebar">--%>
<%--        <div class="sidebar-header">--%>
<%--            <h3>Library User</h3>--%>
<%--        </div>--%>
<%--        <ul class="nav-links">--%>
<%--            <li><a href="dashboard" class="active">Dashboard</a></li>--%>
<%--            <li><a href="searchBooks">Search Books</a></li>--%>
<%--            <li><a href="myBooks">My Books</a></li>--%>
<%--            <li><a href="payFine">Pay Fine</a></li>--%>
<%--            <li><a href="../logout">Logout</a></li>--%>
<%--        </ul>--%>
<%--    </nav>--%>

<%--    <main class="main-content">--%>
<%--        <header>--%>
<%--            <h1>Welcome, <%= user.getName() %></h1>--%>
<%--            <p>Membership Type: <%= user.getMembership() != null ? user.getMembership().getType() : "Not Assigned" %></p>--%>
<%--        </header>--%>

<%--        <div class="user-stats">--%>
<%--            <div class="stat-card">--%>
<%--                <h3>Books Currently Issued</h3>--%>
<%--                <p class="stat-number"><%= request.getAttribute("issuedCount") %></p>--%>
<%--            </div>--%>
<%--            <div class="stat-card">--%>
<%--                <h3>Max Books Allowed</h3>--%>
<%--                <p class="stat-number"><%= user.getMembership() != null ? user.getMembership().getMaxBooks() : 0 %></p>--%>
<%--            </div>--%>
<%--        </div>--%>

<%--        <div class="recent-books">--%>
<%--            <h2>Recently Added Books</h2>--%>
<%--            <div class="books-grid">--%>
<%--                <% if (recentBooks != null) {--%>
<%--                    for (Book book : recentBooks) { %>--%>
<%--                <div class="book-card">--%>
<%--                    <h4><%= book.getTitle() %></h4>--%>
<%--                    <p>Author: <%= book.getAuthor() %></p>--%>
<%--                    <p>Available: <%= book.getAvailableCount() %></p>--%>
<%--                    <a href="requestIssue?bookId=<%= book.getBookId() %>" class="btn btn-sm btn-primary">Request Issue</a>--%>
<%--                </div>--%>
<%--                <%   }--%>
<%--                } %>--%>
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
<%@ page import="com.library.model.User, java.util.List, com.library.model.Book" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    List<Book> recentBooks = (List<Book>) request.getAttribute("recentBooks");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Dashboard - Library Management System</title>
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

        header p {
            color: #6c757d;
            font-size: 1rem;
        }

        .membership-badge {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 8px 20px;
            border-radius: 30px;
            color: white;
            font-weight: 600;
            font-size: 0.9rem;
        }

        .user-stats {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 25px;
            margin-bottom: 40px;
        }

        .stat-card {
            background: white;
            padding: 30px;
            border-radius: 20px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.08);
            transition: all 0.3s ease;
            border: 1px solid rgba(0,0,0,0.05);
            text-align: center;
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
            font-size: 3rem;
            font-weight: 700;
            color: #667eea;
            margin: 0;
        }

        .recent-books {
            background: white;
            border-radius: 20px;
            padding: 25px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.08);
        }

        .recent-books h2 {
            font-size: 1.3rem;
            color: #1a2a3a;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .books-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 20px;
        }

        .book-card {
            background: #f8fafc;
            border-radius: 16px;
            padding: 20px;
            transition: all 0.3s ease;
            border: 1px solid #e2e8f0;
        }

        .book-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
            border-color: #667eea;
        }

        .book-card h4 {
            font-size: 1.1rem;
            color: #1e293b;
            margin-bottom: 12px;
            font-weight: 600;
        }

        .book-card p {
            color: #6c757d;
            font-size: 0.85rem;
            margin-bottom: 8px;
        }

        .book-card .availability {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 0.75rem;
            font-weight: 600;
            margin: 10px 0;
        }

        .availability-available {
            background: #d1fae5;
            color: #065f46;
        }

        .availability-low {
            background: #fed7aa;
            color: #92400e;
        }

        .availability-out {
            background: #fee2e2;
            color: #991b1b;
        }

        .btn {
            padding: 8px 20px;
            border-radius: 25px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            border: none;
            cursor: pointer;
            font-size: 0.85rem;
        }

        .btn-sm {
            padding: 6px 16px;
            font-size: 0.75rem;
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

        .btn-disabled {
            background: #e2e8f0;
            color: #94a3b8;
            cursor: not-allowed;
        }

        .btn-disabled:hover {
            transform: none;
        }

        .empty-state {
            text-align: center;
            padding: 40px 20px;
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
            header {
                flex-direction: column;
                text-align: center;
            }
            .books-grid {
                grid-template-columns: 1fr;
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

        .welcome-message {
            background: linear-gradient(135deg, #667eea15 0%, #764ba215 100%);
            border-radius: 12px;
            padding: 10px 20px;
        }
    </style>
</head>
<body>
<div class="dashboard">
    <nav class="sidebar">
        <div class="sidebar-header">
            <h3>📚 Library User</h3>
        </div>
        <ul class="nav-links">
            <li><a href="dashboard" class="active">📊 Dashboard</a></li>
            <li><a href="searchBooks">🔍 Search Books</a></li>
            <li><a href="myBooks">📖 My Books</a></li>
            <li><a href="payFine">💰 Pay Fine</a></li>
            <li><a href="../logout">🚪 Logout</a></li>
        </ul>
    </nav>

    <main class="main-content">
        <header>
            <div>
                <h1>👋 Welcome, <%= user.getName() %>!</h1>
                <p class="welcome-message" style="display: inline-block; margin-top: 8px;">
                    📅 Happy reading! Explore our collection and borrow your favorite books.
                </p>
            </div>
            <div class="membership-badge">
                🎫 <%= user.getMembership() != null ? user.getMembership().getType() : "Standard Member" %>
            </div>
        </header>

        <div class="user-stats">
            <div class="stat-card">
                <h3>📚 Books Currently Issued</h3>
                <p class="stat-number"><%= request.getAttribute("issuedCount") != null ? request.getAttribute("issuedCount") : "0" %></p>
            </div>
            <div class="stat-card">
                <h3>📖 Max Books Allowed</h3>
                <p class="stat-number"><%= user.getMembership() != null ? user.getMembership().getMaxBooks() : 5 %></p>
            </div>
        </div>

        <div class="recent-books">
            <h2>
                <span>🆕 Recently Added Books</span>
            </h2>
            <div class="books-grid">
                <% if (recentBooks != null && !recentBooks.isEmpty()) {
                    for (Book book : recentBooks) {
                        String availabilityClass = "";
                        String availabilityText = "";
                        int availableCount = book.getAvailableCount();
                        if (availableCount > 2) {
                            availabilityClass = "availability-available";
                            availabilityText = "✅ Available";
                        } else if (availableCount > 0) {
                            availabilityClass = "availability-low";
                            availabilityText = "⚠️ Low Stock (" + availableCount + " left)";
                        } else {
                            availabilityClass = "availability-out";
                            availabilityText = "❌ Out of Stock";
                        }
                %>
                <div class="book-card">
                    <h4>📖 <%= book.getTitle() %></h4>
                    <p>✍️ Author: <%= book.getAuthor() %></p>
                    <p>🏷️ Category: <%= book.getCategory() != null ? book.getCategory() : "General" %></p>
                    <span class="availability <%= availabilityClass %>"><%= availabilityText %></span>
                    <div style="margin-top: 15px;">
                        <% if (availableCount > 0) { %>
                        <a href="requestIssue?bookId=<%= book.getBookId() %>" class="btn btn-sm btn-primary">📖 Request Issue</a>
                        <% } else { %>
                        <button class="btn btn-sm btn-disabled" disabled>📖 Not Available</button>
                        <% } %>
                    </div>
                </div>
                <%   }
                } else { %>
                <div class="empty-state" style="grid-column: 1 / -1;">
                    <span>📚</span>
                    <p>No new books added recently. Check back later!</p>
                </div>
                <% } %>
            </div>
        </div>
    </main>
</div>

<script>
    // Add animation to stat cards
    const statNumbers = document.querySelectorAll('.stat-number');
    statNumbers.forEach(stat => {
        const finalValue = parseInt(stat.innerText);
        if (!isNaN(finalValue)) {
            let current = 0;
            const increment = finalValue / 30;
            const timer = setInterval(() => {
                current += increment;
                if (current >= finalValue) {
                    stat.innerText = finalValue;
                    clearInterval(timer);
                } else {
                    stat.innerText = Math.floor(current);
                }
            }, 30);
        }
    });
</script>
</body>
</html>