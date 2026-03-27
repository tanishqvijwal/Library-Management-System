<%--&lt;%&ndash;--%>
<%--  Created by IntelliJ IDEA.--%>
<%--  User: TanishqVijwal--%>
<%--  Date: 27-03-2026--%>
<%--  Time: 20:53--%>
<%--  To change this template use File | Settings | File Templates.--%>
<%--&ndash;%&gt;--%>
<%--<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>--%>
<%--<%@ page import="com.library.model.User, com.library.model.Book, com.library.model.Transaction, java.util.*" %>--%>
<%--<%--%>
<%--    User user = (User) session.getAttribute("user");--%>
<%--    if (user == null || !"admin".equals(user.getRole())) {--%>
<%--        response.sendRedirect(request.getContextPath() + "/login");--%>
<%--        return;--%>
<%--    }--%>
<%--    String reportTitle = (String) request.getAttribute("reportTitle");--%>
<%--    List<Transaction> overdueBooks = (List<Transaction>) request.getAttribute("overdueBooks");--%>
<%--    List<Book> books = (List<Book>) request.getAttribute("books");--%>
<%--    List<User> users = (List<User>) request.getAttribute("users");--%>
<%--%>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="en">--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <meta name="viewport" content="width=device-width, initial-scale=1.0">--%>
<%--    <title>Reports - Library Management System</title>--%>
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
<%--            <li><a href="manageUsers">Manage Users</a></li>--%>
<%--            <li><a href="manageRequests">Manage Requests</a></li>--%>
<%--            <li><a href="reports" class="active">Reports</a></li>--%>
<%--            <li><a href="../logout">Logout</a></li>--%>
<%--        </ul>--%>
<%--    </nav>--%>

<%--    <main class="main-content">--%>
<%--        <header>--%>
<%--            <h1>Reports</h1>--%>
<%--            <div class="report-filters">--%>
<%--                <a href="reports?type=overdue" class="btn btn-primary">Overdue Books</a>--%>
<%--                <a href="reports?type=available" class="btn btn-secondary">Book Availability</a>--%>
<%--                <a href="reports?type=users" class="btn btn-info">Users Report</a>--%>
<%--                <button onclick="printReport()" class="btn btn-success">Print Report</button>--%>
<%--                <button onclick="exportToCSV('reportTable', 'library_report.csv')" class="btn btn-warning">Export to CSV</button>--%>
<%--            </div>--%>
<%--        </header>--%>

<%--        <h2><%= reportTitle != null ? reportTitle : "Transaction Report" %></h2>--%>

<%--        <div class="table-container">--%>
<%--            <table id="reportTable">--%>
<%--                <thead>--%>
<%--                <tr>--%>
<%--                    <% if (overdueBooks != null) { %>--%>
<%--                    <th>Transaction ID</th>--%>
<%--                    <th>User Name</th>--%>
<%--                    <th>Book Title</th>--%>
<%--                    <th>Issue Date</th>--%>
<%--                    <th>Due Date</th>--%>
<%--                    <th>Days Overdue</th>--%>
<%--                </tr>--%>
<%--                </thead>--%>
<%--                <tbody>--%>
<%--                <% for (Transaction t : overdueBooks) {--%>
<%--                    java.util.Date today = new java.util.Date();--%>
<%--                    long diff = today.getTime() - t.getDueDate().getTime();--%>
<%--                    int daysOverdue = (int) (diff / (1000 * 60 * 60 * 24));--%>
<%--                %>--%>
<%--                <tr>--%>
<%--                    <td><%= t.getTransactionId() %></td>--%>
<%--                    <td><%= t.getUser().getName() %></td>--%>
<%--                    <td><%= t.getBook().getTitle() %></td>--%>
<%--                    <td><%= t.getIssueDate() %></td>--%>
<%--                    <td><%= t.getDueDate() %></td>--%>
<%--                    <td class="text-danger"><%= daysOverdue %></td>--%>
<%--                </tr>--%>
<%--                <% } %>--%>
<%--                </tbody>--%>
<%--                <% } else if (books != null) { %>--%>
<%--                <tr>--%>
<%--                    <th>Book ID</th>--%>
<%--                    <th>Title</th>--%>
<%--                    <th>Author</th>--%>
<%--                    <th>Total Copies</th>--%>
<%--                    <th>Available</th>--%>
<%--                    <th>Issued</th>--%>
<%--                </tr>--%>
<%--                </thead>--%>
<%--                <tbody>--%>
<%--                <% for (Book b : books) { %>--%>
<%--                <tr>--%>
<%--                    <td><%= b.getBookId() %></td>--%>
<%--                    <td><%= b.getTitle() %></td>--%>
<%--                    <td><%= b.getAuthor() %></td>--%>
<%--                    <td><%= b.getQuantity() %></td>--%>
<%--                    <td><%= b.getAvailableCount() %></td>--%>
<%--                    <td><%= b.getQuantity() - b.getAvailableCount() %></td>--%>
<%--                </tr>--%>
<%--                <% } %>--%>
<%--                </tbody>--%>
<%--                <% } else if (users != null) { %>--%>
<%--                <tr>--%>
<%--                    <th>User ID</th>--%>
<%--                    <th>Username</th>--%>
<%--                    <th>Name</th>--%>
<%--                    <th>Email</th>--%>
<%--                    <th>Phone</th>--%>
<%--                    <th>Status</th>--%>
<%--                </tr>--%>
<%--                </thead>--%>
<%--                <tbody>--%>
<%--                <% for (User u : users) { %>--%>
<%--                <tr>--%>
<%--                    <td><%= u.getUserId() %></td>--%>
<%--                    <td><%= u.getUsername() %></td>--%>
<%--                    <td><%= u.getName() %></td>--%>
<%--                    <td><%= u.getEmail() %></td>--%>
<%--                    <td><%= u.getPhone() %></td>--%>
<%--                    <td><%= u.getStatus() %></td>--%>
<%--                </tr>--%>
<%--                <% } %>--%>
<%--                </tbody>--%>
<%--                <% } else { %>--%>
<%--                <tr>--%>
<%--                    <th>No data available</th>--%>
<%--                </tr>--%>
<%--                <% } %>--%>
<%--            </table>--%>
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
<%@ page import="com.library.model.User, com.library.model.Book, com.library.model.Transaction, java.util.*" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    String reportTitle = (String) request.getAttribute("reportTitle");
    List<Transaction> overdueBooks = (List<Transaction>) request.getAttribute("overdueBooks");
    List<Book> books = (List<Book>) request.getAttribute("books");
    List<User> users = (List<User>) request.getAttribute("users");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Reports - Library Management System</title>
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

        .report-filters {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
        }

        .btn {
            padding: 10px 24px;
            border-radius: 30px;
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

        .btn-secondary {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
            box-shadow: 0 2px 5px rgba(245,87,108,0.3);
        }

        .btn-secondary:hover {
            transform: translateY(-2px);
        }

        .btn-info {
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
            color: white;
            box-shadow: 0 2px 5px rgba(79,172,254,0.3);
        }

        .btn-info:hover {
            transform: translateY(-2px);
        }

        .btn-success {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: white;
            box-shadow: 0 2px 5px rgba(16,185,129,0.3);
        }

        .btn-success:hover {
            transform: translateY(-2px);
        }

        .btn-warning {
            background: linear-gradient(135deg, #f59e0b 0%, #d97706 100%);
            color: white;
            box-shadow: 0 2px 5px rgba(245,158,11,0.3);
        }

        .btn-warning:hover {
            transform: translateY(-2px);
        }

        h2 {
            font-size: 1.5rem;
            color: #1a2a3a;
            margin-bottom: 20px;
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

        .report-table {
            width: 100%;
            border-collapse: collapse;
        }

        .report-table th {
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

        .report-table td {
            padding: 16px;
            border-bottom: 1px solid #eef2f6;
            color: #334155;
        }

        .report-table tr:hover {
            background: #fafcff;
        }

        .report-table tr:last-child td {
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

        .badge-warning {
            background: #fed7aa;
            color: #92400e;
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

        .stats-summary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 20px;
            padding: 20px 30px;
            margin-bottom: 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 20px;
            color: white;
        }

        .stat-item {
            text-align: center;
        }

        .stat-number {
            font-size: 2rem;
            font-weight: 700;
        }

        .stat-label {
            font-size: 0.85rem;
            opacity: 0.9;
        }

        @media (max-width: 768px) {
            .sidebar {
                width: 240px;
            }
            .main-content {
                margin-left: 240px;
                padding: 20px;
            }
            .report-table th, .report-table td {
                padding: 12px 10px;
                font-size: 0.8rem;
            }
            .stats-summary {
                flex-direction: column;
                text-align: center;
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
            .report-filters {
                justify-content: center;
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
            <h3>📚 Library Admin</h3>
        </div>
        <ul class="nav-links">
            <li><a href="dashboard">📊 Dashboard</a></li>
            <li><a href="manageBooks">📖 Manage Books</a></li>
            <li><a href="manageUsers">👥 Manage Users</a></li>
            <li><a href="manageRequests">📋 Manage Requests</a></li>
            <li><a href="reports" class="active">📈 Reports</a></li>
            <li><a href="../logout">🚪 Logout</a></li>
        </ul>
    </nav>

    <main class="main-content">
        <header>
            <h1>📈 Reports Dashboard</h1>
            <div class="report-filters">
                <a href="reports?type=overdue" class="btn btn-primary">⚠️ Overdue Books</a>
                <a href="reports?type=available" class="btn btn-secondary">📚 Book Availability</a>
                <a href="reports?type=users" class="btn btn-info">👥 Users Report</a>
                <button onclick="printReport()" class="btn btn-success">🖨️ Print Report</button>
                <button onclick="exportToCSV('reportTable', 'library_report.csv')" class="btn btn-warning">📥 Export to CSV</button>
            </div>
        </header>

        <% if (overdueBooks != null && !overdueBooks.isEmpty()) { %>
        <div class="stats-summary">
            <div class="stat-item">
                <div class="stat-number"><%= overdueBooks.size() %></div>
                <div class="stat-label">Total Overdue Books</div>
            </div>
            <div class="stat-item">
                <div class="stat-number">⚠️</div>
                <div class="stat-label">Action Required</div>
            </div>
        </div>
        <% } %>

        <h2>
            <span><%= reportTitle != null ? reportTitle : "Transaction Report" %></span>
        </h2>

        <div class="table-container">
            <table id="reportTable" class="report-table">
                <thead>
                <tr>
                    <% if (overdueBooks != null) { %>
                    <th>🔢 Transaction ID</th>
                    <th>👤 User Name</th>
                    <th>📖 Book Title</th>
                    <th>📅 Issue Date</th>
                    <th>⏰ Due Date</th>
                    <th>⚠️ Days Overdue</th>
                </tr>
                </thead>
                <tbody>
                <% if (overdueBooks.isEmpty()) { %>
                <tr>
                    <td colspan="6" class="empty-state">
                        <span>✅</span>
                        <p>No overdue books! All books are returned on time.</p>
                    </td>
                </tr>
                <% } else {
                    for (Transaction t : overdueBooks) {
                        java.util.Date today = new java.util.Date();
                        long diff = today.getTime() - t.getDueDate().getTime();
                        int daysOverdue = (int) (diff / (1000 * 60 * 60 * 24));
                %>
                <tr>
                    <td class="user-id">#<%= t.getTransactionId() %></td>
                    <td class="user-name">👤 <%= t.getUser().getName() %></td>
                    <td class="book-title">📖 <%= t.getBook().getTitle() %></td>
                    <td>📅 <%= t.getIssueDate() %></td>
                    <td>⏰ <%= t.getDueDate() %></td>
                    <td class="text-danger">⚠️ <%= daysOverdue %> days</td>
                </tr>
                <% }
                } %>
                </tbody>
                <% } else if (books != null) { %>
                <tr>
                    <th>🔢 Book ID</th>
                    <th>📖 Title</th>
                    <th>✍️ Author</th>
                    <th>📚 Total Copies</th>
                    <th>✅ Available</th>
                    <th>📤 Issued</th>
                </tr>
                </thead>
                <tbody>
                <% if (books.isEmpty()) { %>
                <tr>
                    <td colspan="6" class="empty-state">
                        <span>📚</span>
                        <p>No books found in the library.</p>
                    </td>
                </tr>
                <% } else {
                    int totalBooks = 0;
                    int totalAvailable = 0;
                    int totalIssued = 0;
                    for (Book b : books) {
                        totalBooks += b.getQuantity();
                        totalAvailable += b.getAvailableCount();
                        totalIssued += (b.getQuantity() - b.getAvailableCount());
                %>
                <tr>
                    <td class="user-id">#<%= b.getBookId() %></td>
                    <td class="book-title"><%= b.getTitle() %></td>
                    <td><%= b.getAuthor() %></td>
                    <td><%= b.getQuantity() %></td>
                    <td><span class="badge badge-success" style="background: #d1fae5; color: #065f46;">✅ <%= b.getAvailableCount() %></span></td>
                    <td><span class="badge badge-warning">📤 <%= b.getQuantity() - b.getAvailableCount() %></span></td>
                </tr>
                <% }
                    if (!books.isEmpty()) { %>
                <tr style="background: #f8fafc; font-weight: 600;">
                    <td colspan="3" style="text-align: right;"><strong>Total:</strong></td>
                    <td><strong><%= totalBooks %></strong></td>
                    <td><strong><%= totalAvailable %></strong></td>
                    <td><strong><%= totalIssued %></strong></td>
                </tr>
                <% }
                } %>
                </tbody>
                <% } else if (users != null) { %>
                <tr>
                    <th>🔢 User ID</th>
                    <th>👤 Username</th>
                    <th>👨‍💼 Name</th>
                    <th>📧 Email</th>
                    <th>📞 Phone</th>
                    <th>🟢 Status</th>
                </tr>
                </thead>
                <tbody>
                <% if (users.isEmpty()) { %>
                <tr>
                    <td colspan="6" class="empty-state">
                        <span>👥</span>
                        <p>No users found in the system.</p>
                    </td>
                </tr>
                <% } else {
                    int activeCount = 0;
                    int inactiveCount = 0;
                    for (User u : users) {
                        if (u.getStatus().equals("active")) activeCount++;
                        else inactiveCount++;
                %>
                <tr>
                    <td class="user-id">#<%= u.getUserId() %></td>
                    <td class="username">@<%= u.getUsername() %></td>
                    <td><%= u.getName() %></td>
                    <td><%= u.getEmail() %></td>
                    <td><%= u.getPhone() %></td>
                    <td>
                        <span class="badge <%= u.getStatus().equals("active") ? "badge-success" : "badge-danger" %>">
                            <%= u.getStatus().equals("active") ? "🟢 Active" : "🔴 Inactive" %>
                        </span>
                    </td>
                </tr>
                <% }
                    if (!users.isEmpty()) { %>
                <tr style="background: #f8fafc; font-weight: 600;">
                    <td colspan="5" style="text-align: right;"><strong>Summary:</strong></td>
                    <td><strong>🟢 Active: <%= activeCount %> | 🔴 Inactive: <%= inactiveCount %></strong></td>
                </tr>
                <% }
                } %>
                </tbody>
                <% } else { %>
                <tr>
                    <td colspan="6" class="empty-state">
                        <span>📊</span>
                        <p>Select a report type to view data</p>
                        <div style="margin-top: 15px;">
                            <a href="reports?type=overdue" class="btn btn-primary">⚠️ View Overdue Books</a>
                            <a href="reports?type=available" class="btn btn-secondary">📚 View Book Availability</a>
                            <a href="reports?type=users" class="btn btn-info">👥 View Users Report</a>
                        </div>
                    </td>
                </tr>
                <% } %>
            </table>
        </div>
    </main>
</div>

<script>
    function printReport() {
        window.print();
    }

    function exportToCSV(tableId, filename) {
        var table = document.getElementById(tableId);
        if (!table) {
            alert('Table not found!');
            return;
        }

        var csv = [];
        var rows = table.querySelectorAll('tr');

        for (var i = 0; i < rows.length; i++) {
            var row = [], cols = rows[i].querySelectorAll('td, th');

            for (var j = 0; j < cols.length; j++) {
                var text = cols[j].innerText.replace(/,/g, ';'); // Replace commas to avoid CSV issues
                row.push('"' + text + '"');
            }
            csv.push(row.join(','));
        }

        var csvFile = new Blob([csv.join('\n')], {type: 'text/csv'});
        var downloadLink = document.createElement('a');
        downloadLink.download = filename;
        downloadLink.href = window.URL.createObjectURL(csvFile);
        downloadLink.style.display = 'none';
        document.body.appendChild(downloadLink);
        downloadLink.click();
        document.body.removeChild(downloadLink);
    }

    // Add print styles
    var style = document.createElement('style');
    style.innerHTML = `
        @media print {
            .sidebar, .report-filters, .btn {
                display: none !important;
            }
            .main-content {
                margin-left: 0 !important;
                padding: 0 !important;
            }
            .table-container {
                box-shadow: none !important;
            }
            .stats-summary {
                background: #f0f0f0 !important;
                color: #000 !important;
            }
        }
    `;
    document.head.appendChild(style);
</script>
</body>
</html>