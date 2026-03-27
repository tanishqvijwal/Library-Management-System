<%--&lt;%&ndash;--%>
<%--  Created by IntelliJ IDEA.--%>
<%--  User: TanishqVijwal--%>
<%--  Date: 27-03-2026--%>
<%--  Time: 20:53--%>
<%--  To change this template use File | Settings | File Templates.--%>
<%--&ndash;%&gt;--%>
<%--<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>--%>
<%--<%@ page import="com.library.model.User, com.library.model.Book, java.util.*" %>--%>
<%--<%--%>
<%--    User user = (User) session.getAttribute("user");--%>
<%--    if (user == null) {--%>
<%--        response.sendRedirect(request.getContextPath() + "/login");--%>
<%--        return;--%>
<%--    }--%>
<%--    List<Book> books = (List<Book>) request.getAttribute("books");--%>
<%--    String searchTerm = (String) request.getAttribute("searchTerm");--%>
<%--%>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="en">--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <meta name="viewport" content="width=device-width, initial-scale=1.0">--%>
<%--    <title>Search Books - Library Management System</title>--%>
<%--    <link rel="stylesheet" href="../css/style.css">--%>
<%--</head>--%>
<%--<body>--%>
<%--<div class="dashboard">--%>
<%--    <nav class="sidebar">--%>
<%--        <div class="sidebar-header">--%>
<%--            <h3>Library User</h3>--%>
<%--        </div>--%>
<%--        <ul class="nav-links">--%>
<%--            <li><a href="dashboard">Dashboard</a></li>--%>
<%--            <li><a href="searchBooks" class="active">Search Books</a></li>--%>
<%--            <li><a href="myBooks">My Books</a></li>--%>
<%--            <li><a href="payFine">Pay Fine</a></li>--%>
<%--            <li><a href="../logout">Logout</a></li>--%>
<%--        </ul>--%>
<%--    </nav>--%>
<%--    <main class="main-content">--%>
<%--        <header>--%>
<%--            <h1>Search Books</h1>--%>
<%--            <!-- FIXED: Changed action to searchBooks with GET method -->--%>
<%--            <form action="searchBooks" method="get" class="search-form">--%>
<%--                <div class="search-group">--%>
<%--                    <input type="text" name="search" placeholder="Search by title, author, or category..." value="<%= searchTerm != null ? searchTerm : "" %>">--%>
<%--                    <button type="submit" class="btn btn-primary">Search</button>--%>
<%--                </div>--%>
<%--            </form>--%>
<%--        </header>--%>

<%--        <% if (request.getAttribute("message") != null) { %>--%>
<%--        <div class="alert alert-success"><%= request.getAttribute("message") %></div>--%>
<%--        <% } %>--%>
<%--        <% if (request.getAttribute("error") != null) { %>--%>
<%--        <div class="alert alert-danger"><%= request.getAttribute("error") %></div>--%>
<%--        <% } %>--%>

<%--        <div class="books-grid">--%>
<%--            <% if (books != null && !books.isEmpty()) {--%>
<%--                for (Book book : books) { %>--%>
<%--            <div class="book-card">--%>
<%--                <h4><%= book.getTitle() %></h4>--%>
<%--                <p><strong>Author:</strong> <%= book.getAuthor() %></p>--%>
<%--                <p><strong>ISBN:</strong> <%= book.getIsbn() != null ? book.getIsbn() : "N/A" %></p>--%>
<%--                <p><strong>Category:</strong> <%= book.getCategory() %></p>--%>
<%--                <p><strong>Available:</strong>--%>
<%--                    <span class="badge badge-<%= book.getAvailableCount() > 0 ? "success" : "danger" %>">--%>
<%--                                    <%= book.getAvailableCount() %> / <%= book.getQuantity() %>--%>
<%--                                </span>--%>
<%--                </p>--%>
<%--                <% if (book.getAvailableCount() > 0) { %>--%>
<%--                <!-- This form is correct - submits to requestIssue with POST -->--%>
<%--                <form action="requestIssue" method="post">--%>
<%--                    <input type="hidden" name="bookId" value="<%= book.getBookId() %>">--%>
<%--                    <button type="submit" class="btn btn-primary btn-sm">Request Issue</button>--%>
<%--                </form>--%>
<%--                <% } else { %>--%>
<%--                <button class="btn btn-secondary btn-sm" disabled>Not Available</button>--%>
<%--                <% } %>--%>
<%--            </div>--%>
<%--            <%   }--%>
<%--            } else { %>--%>
<%--            <div class="alert alert-info">No books found matching your search.</div>--%>
<%--            <% } %>--%>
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
<%@ page import="com.library.model.User, com.library.model.Book, java.util.*" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    List<Book> books = (List<Book>) request.getAttribute("books");
    String searchTerm = (String) request.getAttribute("searchTerm");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Search Books - Library Management System</title>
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
            margin-bottom: 20px;
        }

        .search-form {
            margin-top: 10px;
        }

        .search-group {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
        }

        .search-group input {
            flex: 1;
            padding: 14px 18px;
            border: 2px solid #e2e8f0;
            border-radius: 30px;
            font-size: 1rem;
            transition: all 0.2s;
            font-family: inherit;
        }

        .search-group input:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102,126,234,0.1);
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

        .alert-info {
            background: #dbeafe;
            color: #1e40af;
            border-left: 4px solid #3b82f6;
        }

        .books-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
            gap: 25px;
        }

        .book-card {
            background: white;
            border-radius: 20px;
            padding: 20px;
            transition: all 0.3s ease;
            border: 1px solid #e2e8f0;
            box-shadow: 0 2px 8px rgba(0,0,0,0.05);
        }

        .book-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 30px rgba(0,0,0,0.1);
            border-color: #667eea;
        }

        .book-card h4 {
            font-size: 1.2rem;
            color: #1e293b;
            margin-bottom: 12px;
            font-weight: 700;
        }

        .book-card p {
            color: #6c757d;
            font-size: 0.85rem;
            margin-bottom: 8px;
        }

        .book-card p strong {
            color: #475569;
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
            padding: 6px 16px;
            font-size: 0.75rem;
        }

        .btn-secondary {
            background: #e2e8f0;
            color: #475569;
            cursor: not-allowed;
        }

        .btn-secondary:hover {
            transform: none;
        }

        .result-stats {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            flex-wrap: wrap;
            gap: 10px;
        }

        .result-count {
            color: #6c757d;
            font-size: 0.9rem;
        }

        .clear-search {
            color: #667eea;
            text-decoration: none;
            font-size: 0.85rem;
        }

        .clear-search:hover {
            text-decoration: underline;
        }

        @media (max-width: 768px) {
            .sidebar {
                width: 240px;
            }
            .main-content {
                margin-left: 240px;
                padding: 20px;
            }
            .books-grid {
                grid-template-columns: 1fr;
            }
            .search-group {
                flex-direction: column;
            }
            .search-group input {
                width: 100%;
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
            header h1 {
                text-align: center;
            }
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
            <li><a href="dashboard">📊 Dashboard</a></li>
            <li><a href="searchBooks" class="active">🔍 Search Books</a></li>
            <li><a href="myBooks">📖 My Books</a></li>
            <li><a href="payFine">💰 Pay Fine</a></li>
            <li><a href="../logout">🚪 Logout</a></li>
        </ul>
    </nav>

    <main class="main-content">
        <header>
            <h1>🔍 Search Books</h1>
            <form action="searchBooks" method="get" class="search-form">
                <div class="search-group">
                    <input type="text" name="search" placeholder="Search by title, author, or category..." value="<%= searchTerm != null ? searchTerm : "" %>">
                    <button type="submit" class="btn btn-primary">🔍 Search</button>
                </div>
            </form>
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

        <% if (books != null && !books.isEmpty()) { %>
        <div class="result-stats">
            <div class="result-count">
                📚 Found <strong><%= books.size() %></strong> book(s)
                <% if (searchTerm != null && !searchTerm.trim().isEmpty()) { %>
                for "<%= searchTerm %>"
                <% } %>
            </div>
            <% if (searchTerm != null && !searchTerm.trim().isEmpty()) { %>
            <a href="searchBooks" class="clear-search">✖️ Clear Search</a>
            <% } %>
        </div>
        <% } %>

        <div class="books-grid">
            <% if (books != null && !books.isEmpty()) {
                for (Book book : books) {
                    String availabilityClass = book.getAvailableCount() > 0 ? "badge-success" : "badge-danger";
                    String availabilityText = book.getAvailableCount() > 0 ? "✅ " + book.getAvailableCount() + " / " + book.getQuantity() + " available" : "❌ Out of Stock";
            %>
            <div class="book-card">
                <h4>📖 <%= book.getTitle() %></h4>
                <p><strong>✍️ Author:</strong> <%= book.getAuthor() %></p>
                <p><strong>🔢 ISBN:</strong> <%= book.getIsbn() != null ? book.getIsbn() : "N/A" %></p>
                <p><strong>📂 Category:</strong> <%= book.getCategory() != null ? book.getCategory() : "General" %></p>
                <p><strong>📚 Availability:</strong>
                    <span class="badge <%= availabilityClass %>">
                        <%= availabilityText %>
                    </span>
                </p>
                <% if (book.getAvailableCount() > 0) { %>
                <form action="requestIssue" method="post" style="margin-top: 15px;">
                    <input type="hidden" name="bookId" value="<%= book.getBookId() %>">
                    <button type="submit" class="btn btn-primary btn-sm" onclick="return confirm('Request this book?')">
                        📖 Request Issue
                    </button>
                </form>
                <% } else { %>
                <button class="btn btn-secondary btn-sm" style="margin-top: 15px;" disabled>
                    ❌ Not Available
                </button>
                <% } %>
            </div>
            <%   }
            } else if (searchTerm != null && !searchTerm.trim().isEmpty()) { %>
            <div class="alert alert-info" style="grid-column: 1 / -1;">
                <span>🔍</span> No books found matching "<%= searchTerm %>". Try a different search term.
            </div>
            <% } else { %>
            <div class="alert alert-info" style="grid-column: 1 / -1;">
                <span>📚</span> Welcome! Use the search bar above to find books by title, author, or category.
            </div>
            <% } %>
        </div>
    </main>
</div>

<script>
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