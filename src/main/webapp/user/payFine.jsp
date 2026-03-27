<%--&lt;%&ndash;--%>
<%--  Created by IntelliJ IDEA.--%>
<%--  User: TanishqVijwal--%>
<%--  Date: 27-03-2026--%>
<%--  Time: 20:53--%>
<%--  To change this template use File | Settings | File Templates.--%>
<%--&ndash;%&gt;--%>
<%--<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>--%>
<%--<%@ page import="com.library.model.User, com.library.model.Fine, java.util.*" %>--%>
<%--<%--%>
<%--    User user = (User) session.getAttribute("user");--%>
<%--    if (user == null) {--%>
<%--        response.sendRedirect(request.getContextPath() + "/login");--%>
<%--        return;--%>
<%--    }--%>
<%--    List<Fine> fines = (List<Fine>) request.getAttribute("fines");--%>
<%--    Double totalFines = (Double) request.getAttribute("totalFines");--%>
<%--%>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="en">--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <meta name="viewport" content="width=device-width, initial-scale=1.0">--%>
<%--    <title>Pay Fine - Library Management System</title>--%>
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
<%--            <li><a href="myBooks">My Books</a></li>--%>
<%--            <li><a href="payFine" class="active">Pay Fine</a></li>--%>
<%--            <li><a href="../logout">Logout</a></li>--%>
<%--        </ul>--%>
<%--    </nav>--%>

<%--    <main class="main-content">--%>
<%--        <header>--%>
<%--            <h1>Pay Fines</h1>--%>
<%--        </header>--%>

<%--        <% if (request.getAttribute("message") != null) { %>--%>
<%--        <div class="alert alert-success"><%= request.getAttribute("message") %></div>--%>
<%--        <% } %>--%>
<%--        <% if (request.getAttribute("error") != null) { %>--%>
<%--        <div class="alert alert-danger"><%= request.getAttribute("error") %></div>--%>
<%--        <% } %>--%>

<%--        <div class="fine-summary">--%>
<%--            <div class="stat-card">--%>
<%--                <h3>Total Outstanding Fines</h3>--%>
<%--                <p class="stat-number text-danger">₹<%= String.format("%.2f", totalFines != null ? totalFines : 0) %></p>--%>
<%--            </div>--%>
<%--        </div>--%>

<%--        <% if (fines != null && !fines.isEmpty()) { %>--%>
<%--        <div class="table-container">--%>
<%--            <table>--%>
<%--                <thead>--%>
<%--                <tr>--%>
<%--                    <th>Book Title</th>--%>
<%--                    <th>Issue Date</th>--%>
<%--                    <th>Due Date</th>--%>
<%--                    <th>Fine Amount</th>--%>
<%--                    <th>Action</th>--%>
<%--                </tr>--%>
<%--                </thead>--%>
<%--                <tbody>--%>
<%--                <% for (Fine fine : fines) { %>--%>
<%--                <tr>--%>
<%--                    <td><%= fine.getTransaction().getBook().getTitle() %></td>--%>
<%--                    <td><%= fine.getTransaction().getIssueDate() %></td>--%>
<%--                    <td><%= fine.getTransaction().getDueDate() %></td>--%>
<%--                    <td class="text-danger">₹<%= String.format("%.2f", fine.getAmount()) %></td>--%>
<%--                    <td>--%>
<%--                        <form action="payFine" method="post">--%>
<%--                            <input type="hidden" name="fineId" value="<%= fine.getFineId() %>">--%>
<%--                            <button type="submit" class="btn btn-sm btn-success">Pay Now</button>--%>
<%--                        </form>--%>
<%--                    </td>--%>
<%--                </tr>--%>
<%--                <% } %>--%>
<%--                </tbody>--%>
<%--            </table>--%>
<%--        </div>--%>

<%--        <div class="payment-methods">--%>
<%--            <h3>Payment Methods</h3>--%>
<%--            <div class="payment-options">--%>
<%--                <div class="payment-card">--%>
<%--                    <h4>Credit/Debit Card</h4>--%>
<%--                    <p>Secure payment via card</p>--%>
<%--                </div>--%>
<%--                <div class="payment-card">--%>
<%--                    <h4>Net Banking</h4>--%>
<%--                    <p>All major banks supported</p>--%>
<%--                </div>--%>
<%--                <div class="payment-card">--%>
<%--                    <h4>UPI</h4>--%>
<%--                    <p>Google Pay, PhonePe, Paytm</p>--%>
<%--                </div>--%>
<%--            </div>--%>
<%--        </div>--%>
<%--        <% } else { %>--%>
<%--        <div class="alert alert-success">--%>
<%--            <h3>No Outstanding Fines!</h3>--%>
<%--            <p>You have no pending fines to pay. Keep up the good work!</p>--%>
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
<%@ page import="com.library.model.User, com.library.model.Fine, java.util.*" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    List<Fine> fines = (List<Fine>) request.getAttribute("fines");
    Double totalFines = (Double) request.getAttribute("totalFines");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Pay Fine - Library Management System</title>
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

        .fine-summary {
            margin-bottom: 30px;
        }

        .stat-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 35px;
            border-radius: 20px;
            box-shadow: 0 5px 20px rgba(102,126,234,0.3);
            text-align: center;
            transition: transform 0.3s ease;
        }

        .stat-card:hover {
            transform: translateY(-5px);
        }

        .stat-card h3 {
            font-size: 1rem;
            text-transform: uppercase;
            letter-spacing: 2px;
            color: rgba(255,255,255,0.9);
            margin-bottom: 15px;
        }

        .stat-number {
            font-size: 3rem;
            font-weight: 700;
            color: white;
            margin: 0;
        }

        .table-container {
            background: white;
            border-radius: 20px;
            padding: 0;
            overflow-x: auto;
            box-shadow: 0 5px 20px rgba(0,0,0,0.08);
            margin-bottom: 30px;
        }

        .fine-table {
            width: 100%;
            border-collapse: collapse;
        }

        .fine-table th {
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

        .fine-table td {
            padding: 16px;
            border-bottom: 1px solid #eef2f6;
            color: #334155;
        }

        .fine-table tr:hover {
            background: #fafcff;
        }

        .fine-table tr:last-child td {
            border-bottom: none;
        }

        .text-danger {
            color: #dc2626;
            font-weight: 700;
            font-size: 1.1rem;
        }

        .btn {
            padding: 8px 24px;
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
            padding: 6px 18px;
            font-size: 0.8rem;
        }

        .btn-success {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: white;
            box-shadow: 0 2px 5px rgba(16,185,129,0.3);
        }

        .btn-success:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(16,185,129,0.4);
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            box-shadow: 0 2px 5px rgba(102,126,234,0.3);
        }

        .btn-primary:hover {
            transform: translateY(-2px);
        }

        .payment-methods {
            background: white;
            border-radius: 20px;
            padding: 25px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.08);
        }

        .payment-methods h3 {
            font-size: 1.2rem;
            color: #1a2a3a;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .payment-options {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
        }

        .payment-card {
            background: #f8fafc;
            border-radius: 16px;
            padding: 20px;
            text-align: center;
            transition: all 0.3s ease;
            border: 1px solid #e2e8f0;
            cursor: pointer;
        }

        .payment-card:hover {
            transform: translateY(-3px);
            border-color: #667eea;
            box-shadow: 0 5px 15px rgba(102,126,234,0.2);
        }

        .payment-card h4 {
            font-size: 1rem;
            color: #1e293b;
            margin-bottom: 8px;
        }

        .payment-card p {
            font-size: 0.75rem;
            color: #6c757d;
        }

        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #94a3b8;
        }

        .empty-state span {
            font-size: 4rem;
            display: block;
            margin-bottom: 15px;
        }

        .empty-state h3 {
            font-size: 1.5rem;
            color: #1e293b;
            margin-bottom: 10px;
        }

        .bulk-payment {
            margin-top: 15px;
            text-align: right;
        }

        @media (max-width: 768px) {
            .sidebar {
                width: 240px;
            }
            .main-content {
                margin-left: 240px;
                padding: 20px;
            }
            .fine-table th, .fine-table td {
                padding: 12px 10px;
                font-size: 0.8rem;
            }
            .stat-number {
                font-size: 2rem;
            }
            .payment-options {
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
            <li><a href="myBooks">📖 My Books</a></li>
            <li><a href="payFine" class="active">💰 Pay Fine</a></li>
            <li><a href="../logout">🚪 Logout</a></li>
        </ul>
    </nav>

    <main class="main-content">
        <header>
            <h1>💰 Pay Fines</h1>
            <p>Clear your outstanding dues and continue borrowing</p>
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

        <div class="fine-summary">
            <div class="stat-card">
                <h3>💰 Total Outstanding Fines</h3>
                <p class="stat-number">₹<%= String.format("%.2f", totalFines != null ? totalFines : 0) %></p>
            </div>
        </div>

        <% if (fines != null && !fines.isEmpty()) { %>
        <div class="table-container">
            <table class="fine-table">
                <thead>
                <tr>
                    <th>📖 Book Title</th>
                    <th>📅 Issue Date</th>
                    <th>⏰ Due Date</th>
                    <th>💰 Fine Amount</th>
                    <th>⚡ Action</th>
                </tr>
                </thead>
                <tbody>
                <% for (Fine fine : fines) {
                    java.util.Date today = new java.util.Date();
                    boolean isOverdue = today.after(fine.getTransaction().getDueDate());
                %>
                <tr>
                    <td class="book-title"><strong><%= fine.getTransaction().getBook().getTitle() %></strong></td>
                    <td>📅 <%= fine.getTransaction().getIssueDate() %></td>
                    <td class="<%= isOverdue ? "text-danger" : "" %>">
                        ⏰ <%= fine.getTransaction().getDueDate() %>
                        <% if (isOverdue) { %>
                        <br><small style="color: #dc2626;">⚠️ Overdue</small>
                        <% } %>
                    </td>
                    <td class="text-danger">₹<%= String.format("%.2f", fine.getAmount()) %></td>
                    <td>
                        <form action="payFine" method="post" style="display:inline;">
                            <input type="hidden" name="fineId" value="<%= fine.getFineId() %>">
                            <button type="submit" class="btn btn-sm btn-success" onclick="return confirm('Pay ₹<%= String.format("%.2f", fine.getAmount()) %> for this book?')">
                                💳 Pay Now
                            </button>
                        </form>
                    </td>
                </tr>
                <% } %>
                <% if (totalFines != null && totalFines > 0) { %>
                <tr style="background: #f8fafc; font-weight: 600;">
                    <td colspan="3" style="text-align: right;"><strong>Total Amount:</strong></td>
                    <td class="text-danger"><strong>₹<%= String.format("%.2f", totalFines) %></strong></td>
                    <td>
                        <form action="payFine" method="post">
                            <input type="hidden" name="payAll" value="true">
                            <button type="submit" class="btn btn-sm btn-primary" onclick="return confirm('Pay all fines totaling ₹<%= String.format("%.2f", totalFines) %>?')">
                                💰 Pay All Fines
                            </button>
                        </form>
                    </td>
                </tr>
                <% } %>
                </tbody>
            </table>
        </div>

        <div class="payment-methods">
            <h3>
                <span>💳</span> Payment Methods
            </h3>
            <div class="payment-options">
                <div class="payment-card">
                    <h4>💳 Credit/Debit Card</h4>
                    <p>Visa, MasterCard, RuPay, American Express</p>
                </div>
                <div class="payment-card">
                    <h4>🏦 Net Banking</h4>
                    <p>All major banks supported</p>
                </div>
                <div class="payment-card">
                    <h4>📱 UPI</h4>
                    <p>Google Pay, PhonePe, Paytm, BHIM</p>
                </div>
                <div class="payment-card">
                    <h4>💰 Wallet</h4>
                    <p>Paytm Wallet, Amazon Pay</p>
                </div>
            </div>
            <div class="bulk-payment">
                <small style="color: #6c757d;">🔒 Secure payment gateway integration</small>
            </div>
        </div>
        <% } else { %>
        <div class="empty-state">
            <span>🎉</span>
            <h3>No Outstanding Fines!</h3>
            <p>You have no pending fines to pay. Keep up the good work!</p>
            <a href="dashboard" class="btn btn-primary" style="margin-top: 20px;">📊 Go to Dashboard</a>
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