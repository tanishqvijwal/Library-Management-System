<%--&lt;%&ndash;--%>
<%--  Created by IntelliJ IDEA.--%>
<%--  User: TanishqVijwal--%>
<%--  Date: 27-03-2026--%>
<%--  Time: 20:53--%>
<%--  To change this template use File | Settings | File Templates.--%>
<%--&ndash;%&gt;--%>
<%--<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>--%>
<%--<%@ page import="com.library.model.User, com.library.model.Transaction, com.library.model.Fine, java.util.*" %>--%>
<%--<%--%>
<%--    User user = (User) session.getAttribute("user");--%>
<%--    if (user == null) {--%>
<%--        response.sendRedirect(request.getContextPath() + "/login");--%>
<%--        return;--%>
<%--    }--%>
<%--    List<Transaction> issuedBooks = (List<Transaction>) request.getAttribute("issuedBooks");--%>
<%--    List<Fine> fines = (List<Fine>) request.getAttribute("fines");--%>
<%--    Double totalFines = (Double) request.getAttribute("totalFines");--%>
<%--%>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="en">--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <meta name="viewport" content="width=device-width, initial-scale=1.0">--%>
<%--    <title>My Books - Library Management System</title>--%>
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
<%--            <li><a href="searchBooks">Search Books</a></li>--%>
<%--            <li><a href="myBooks" class="active">My Books</a></li>--%>
<%--            <li><a href="payFine">Pay Fine</a></li>--%>
<%--            <li><a href="../logout">Logout</a></li>--%>
<%--        </ul>--%>
<%--    </nav>--%>

<%--    <main class="main-content">--%>
<%--        <header>--%>
<%--            <h1>My Books</h1>--%>
<%--            <p>Books currently issued to you</p>--%>
<%--        </header>--%>

<%--        <% if (request.getAttribute("message") != null) { %>--%>
<%--        <div class="alert alert-success"><%= request.getAttribute("message") %></div>--%>
<%--        <% } %>--%>
<%--        <% if (request.getAttribute("error") != null) { %>--%>
<%--        <div class="alert alert-danger"><%= request.getAttribute("error") %></div>--%>
<%--        <% } %>--%>

<%--        <h2>Currently Issued Books</h2>--%>
<%--        <div class="table-container">--%>
<%--            <table>--%>
<%--                <thead>--%>
<%--                <tr>--%>
<%--                    <th>Book Title</th>--%>
<%--                    <th>Author</th>--%>
<%--                    <th>Issue Date</th>--%>
<%--                    <th>Due Date</th>--%>
<%--                    <th>Status</th>--%>
<%--                    <th>Action</th>--%>
<%--                </tr>--%>
<%--                </thead>--%>
<%--                <tbody>--%>
<%--                <% if (issuedBooks != null && !issuedBooks.isEmpty()) {--%>
<%--                    for (Transaction transaction : issuedBooks) {--%>
<%--                        java.util.Date today = new java.util.Date();--%>
<%--                        boolean isOverdue = today.after(transaction.getDueDate());--%>
<%--                %>--%>
<%--                <tr>--%>
<%--                    <td><%= transaction.getBook().getTitle() %></td>--%>
<%--                    <td><%= transaction.getBook().getAuthor() %></td>--%>
<%--                    <td><%= transaction.getIssueDate() %></td>--%>
<%--                    <td class="<%= isOverdue ? "text-danger" : "" %>">--%>
<%--                        <%= transaction.getDueDate() %>--%>
<%--                        <% if (isOverdue) { %>--%>
<%--                        <br><small class="text-danger">Overdue!</small>--%>
<%--                        <% } %>--%>
<%--                    </td>--%>
<%--                    <td><span class="badge badge-<%= isOverdue ? "danger" : "success" %>"><%= transaction.getStatus() %></span></td>--%>
<%--                    <td>--%>
<%--                        <form action="returnBook" method="post" style="display:inline;">--%>
<%--                            <input type="hidden" name="transactionId" value="<%= transaction.getTransactionId() %>">--%>
<%--                            <button type="submit" class="btn btn-sm btn-primary" onclick="return confirm('Are you sure you want to return this book?')">Return</button>--%>
<%--                        </form>--%>
<%--                    </td>--%>
<%--                </tr>--%>
<%--                <%   }--%>
<%--                } else { %>--%>
<%--                <tr>--%>
<%--                    <td colspan="6" class="text-center">No books currently issued.</td>--%>
<%--                </tr>--%>
<%--                <% } %>--%>
<%--                </tbody>--%>
<%--            </table>--%>
<%--        </div>--%>

<%--        <% if (fines != null && !fines.isEmpty()) { %>--%>
<%--        <h2>Outstanding Fines</h2>--%>
<%--        <div class="table-container">--%>
<%--            <table>--%>
<%--                <thead>--%>
<%--                <tr>--%>
<%--                    <th>Book Title</th>--%>
<%--                    <th>Fine Amount</th>--%>
<%--                    <th>Action</th>--%>
<%--                </tr>--%>
<%--                </thead>--%>
<%--                <tbody>--%>
<%--                <% for (Fine fine : fines) { %>--%>
<%--                <tr>--%>
<%--                    <td><%= fine.getTransaction().getBook().getTitle() %></td>--%>
<%--                    <td class="text-danger">₹<%= String.format("%.2f", fine.getAmount()) %></td>--%>
<%--                    <td>--%>
<%--                        <form action="payFine" method="post">--%>
<%--                            <input type="hidden" name="fineId" value="<%= fine.getFineId() %>">--%>
<%--                            <button type="submit" class="btn btn-sm btn-warning">Pay Fine</button>--%>
<%--                        </form>--%>
<%--                    </td>--%>
<%--                </tr>--%>
<%--                <% } %>--%>
<%--                <tr class="table-info">--%>
<%--                    <td><strong>Total Fines:</strong></td>--%>
<%--                    <td><strong>₹<%= String.format("%.2f", totalFines != null ? totalFines : 0) %></strong></td>--%>
<%--                    <td></td>--%>
<%--                </tr>--%>
<%--                </tbody>--%>
<%--            </table>--%>
<%--        </div>--%>
<%--        <% } %>--%>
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
<%@ page import="com.library.model.User, com.library.model.Transaction, com.library.model.Fine, java.util.*" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    List<Transaction> issuedBooks = (List<Transaction>) request.getAttribute("issuedBooks");
    List<Fine> fines = (List<Fine>) request.getAttribute("fines");
    Double totalFines = (Double) request.getAttribute("totalFines");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Books - Library Management System</title>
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

        h2 {
            font-size: 1.3rem;
            color: #1a2a3a;
            margin: 30px 0 20px 0;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .table-container {
            background: white;
            border-radius: 20px;
            padding: 0;
            overflow-x: auto;
            box-shadow: 0 5px 20px rgba(0,0,0,0.08);
        }

        .books-table {
            width: 100%;
            border-collapse: collapse;
        }

        .books-table th {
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

        .books-table td {
            padding: 16px;
            border-bottom: 1px solid #eef2f6;
            color: #334155;
        }

        .books-table tr:hover {
            background: #fafcff;
        }

        .books-table tr:last-child td {
            border-bottom: none;
        }

        .text-danger {
            color: #dc2626;
            font-weight: 600;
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

        .badge-warning {
            background: #fed7aa;
            color: #92400e;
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

        .btn-warning {
            background: linear-gradient(135deg, #f59e0b 0%, #d97706 100%);
            color: white;
            box-shadow: 0 2px 5px rgba(245,158,11,0.3);
        }

        .btn-warning:hover {
            transform: translateY(-2px);
        }

        .table-info {
            background: #f8fafc;
            font-weight: 600;
        }

        .table-info td {
            border-top: 2px solid #e2e8f0;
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

        .fine-summary {
            background: linear-gradient(135deg, #fef3c7 0%, #fde68a 100%);
            border-radius: 12px;
            padding: 15px 20px;
            margin-bottom: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }

        .fine-amount {
            font-size: 1.5rem;
            font-weight: 700;
            color: #dc2626;
        }

        @media (max-width: 768px) {
            .sidebar {
                width: 240px;
            }
            .main-content {
                margin-left: 240px;
                padding: 20px;
            }
            .books-table th, .books-table td {
                padding: 12px 10px;
                font-size: 0.8rem;
            }
            .btn-sm {
                padding: 4px 10px;
                font-size: 0.7rem;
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
            <li><a href="searchBooks">🔍 Search Books</a></li>
            <li><a href="myBooks" class="active">📖 My Books</a></li>
            <li><a href="payFine">💰 Pay Fine</a></li>
            <li><a href="../logout">🚪 Logout</a></li>
        </ul>
    </nav>

    <main class="main-content">
        <header>
            <h1>📖 My Books</h1>
            <p>Manage your borrowed books and track due dates</p>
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

        <h2>
            <span>📚 Currently Issued Books</span>
            <span style="font-size: 0.85rem; color: #6c757d;">(<%= issuedBooks != null ? issuedBooks.size() : 0 %> books)</span>
        </h2>
        <div class="table-container">
            <table class="books-table">
                <thead>
                <tr>
                    <th>📖 Book Title</th>
                    <th>✍️ Author</th>
                    <th>📅 Issue Date</th>
                    <th>⏰ Due Date</th>
                    <th>🟢 Status</th>
                    <th>⚡ Action</th>
                </tr>
                </thead>
                <tbody>
                <% if (issuedBooks != null && !issuedBooks.isEmpty()) {
                    for (Transaction transaction : issuedBooks) {
                        java.util.Date today = new java.util.Date();
                        boolean isOverdue = today.after(transaction.getDueDate());
                        long diff = today.getTime() - transaction.getDueDate().getTime();
                        int daysOverdue = (int) (diff / (1000 * 60 * 60 * 24));
                %>
                <tr>
                    <td class="book-title"><strong><%= transaction.getBook().getTitle() %></strong></td>
                    <td><%= transaction.getBook().getAuthor() %></td>
                    <td>📅 <%= transaction.getIssueDate() %></td>
                    <td class="<%= isOverdue ? "text-danger" : "" %>">
                        ⏰ <%= transaction.getDueDate() %>
                        <% if (isOverdue) { %>
                        <br><small class="text-danger">⚠️ <%= daysOverdue %> day(s) overdue!</small>
                        <% } %>
                    </td>
                    <td>
                            <span class="badge <%= isOverdue ? "badge-danger" : "badge-success" %>">
                                <%= transaction.getStatus() %>
                                <%= isOverdue ? " (Overdue)" : "" %>
                            </span>
                    </td>
                    <td>
                        <form action="returnBook" method="post" style="display:inline;">
                            <input type="hidden" name="transactionId" value="<%= transaction.getTransactionId() %>">
                            <button type="submit" class="btn btn-sm btn-primary" onclick="return confirm('Are you sure you want to return this book?')">
                                🔄 Return
                            </button>
                        </form>
                    </td>
                </tr>
                <%   }
                } else { %>
                <tr>
                    <td colspan="6" class="empty-state">
                        <span>📚</span>
                        <p>You haven't borrowed any books yet.</p>
                        <a href="searchBooks" class="btn btn-primary" style="margin-top: 15px;">🔍 Browse Books</a>
                    </td>
                </tr>
                <% } %>
                </tbody>
            </table>
        </div>

        <% if (fines != null && !fines.isEmpty()) { %>
        <h2>
            <span>💰 Outstanding Fines</span>
        </h2>
        <% if (totalFines != null && totalFines > 0) { %>
        <div class="fine-summary">
            <span>📋 Total Outstanding Fines:</span>
            <span class="fine-amount">₹<%= String.format("%.2f", totalFines) %></span>
        </div>
        <% } %>
        <div class="table-container">
            <table class="books-table">
                <thead>
                <tr>
                    <th>📖 Book Title</th>
                    <th>💰 Fine Amount</th>
                    <th>⚡ Action</th>
                </tr>
                </thead>
                <tbody>
                <% for (Fine fine : fines) { %>
                <tr>
                    <td class="book-title"><strong><%= fine.getTransaction().getBook().getTitle() %></strong></td>
                    <td class="text-danger">₹<%= String.format("%.2f", fine.getAmount()) %></td>
                    <td>
                        <form action="payFine" method="post">
                            <input type="hidden" name="fineId" value="<%= fine.getFineId() %>">
                            <button type="submit" class="btn btn-sm btn-warning" onclick="return confirm('Pay fine for this book?')">
                                💰 Pay Fine
                            </button>
                        </form>
                    </td>
                </tr>
                <% } %>
                <tr class="table-info">
                    <td><strong>Total Fines:</strong></td>
                    <td><strong class="text-danger">₹<%= String.format("%.2f", totalFines != null ? totalFines : 0) %></strong></td>
                    <td>
                        <form action="payFine" method="post">
                            <input type="hidden" name="payAll" value="true">
                            <button type="submit" class="btn btn-sm btn-warning" onclick="return confirm('Pay all outstanding fines?')">
                                💰 Pay All Fines
                            </button>
                        </form>
                    </td>
                </tr>
                </tbody>
            </table>
        </div>
        <% } %>

        <% if ((issuedBooks == null || issuedBooks.isEmpty()) && (fines == null || fines.isEmpty())) { %>
        <div class="empty-state" style="margin-top: 30px;">
            <span>📖</span>
            <p>Your bookshelf is empty. Start exploring our collection!</p>
            <a href="searchBooks" class="btn btn-primary" style="margin-top: 15px;">🔍 Browse Books</a>
        </div>
        <% } %>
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