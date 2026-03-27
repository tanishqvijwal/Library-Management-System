<%--&lt;%&ndash;--%>
<%--  Created by IntelliJ IDEA.--%>
<%--  User: TanishqVijwal--%>
<%--  Date: 27-03-2026--%>
<%--  Time: 20:53--%>
<%--  To change this template use File | Settings | File Templates.--%>
<%--&ndash;%&gt;<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>--%>
<%--<%@ page import="com.library.model.User" %>--%>
<%--<%--%>
<%--  User user = (User) session.getAttribute("user");--%>
<%--  if (user == null || !"admin".equals(user.getRole())) {--%>
<%--    response.sendRedirect(request.getContextPath() + "/login");--%>
<%--    return;--%>
<%--  }--%>
<%--%>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="en">--%>
<%--<head>--%>
<%--  <meta charset="UTF-8">--%>
<%--  <meta name="viewport" content="width=device-width, initial-scale=1.0">--%>
<%--  <title>Add Book - Library Management System</title>--%>
<%--  <link rel="stylesheet" href="../css/style.css">--%>
<%--</head>--%>
<%--<body>--%>
<%--<div class="dashboard">--%>
<%--  <nav class="sidebar">--%>
<%--    <div class="sidebar-header">--%>
<%--      <h3>Library Admin</h3>--%>
<%--    </div>--%>
<%--    <ul class="nav-links">--%>
<%--      <li><a href="dashboard">Dashboard</a></li>--%>
<%--      <li><a href="manageBooks" class="active">Manage Books</a></li>--%>
<%--      <li><a href="manageUsers">Manage Users</a></li>--%>
<%--      <li><a href="manageRequests">Manage Requests</a></li>--%>
<%--      <li><a href="reports">Reports</a></li>--%>
<%--      <li><a href="../logout">Logout</a></li>--%>
<%--    </ul>--%>
<%--  </nav>--%>

<%--  <main class="main-content">--%>
<%--    <header>--%>
<%--      <h1>Add New Book</h1>--%>
<%--      <a href="manageBooks" class="btn btn-secondary">Back to List</a>--%>
<%--    </header>--%>

<%--    <div class="form-container">--%>
<%--      <form action="manageBooks" method="post" class="book-form" onsubmit="return validateForm('bookForm')">--%>
<%--        <input type="hidden" name="action" value="add">--%>

<%--        <div class="form-group">--%>
<%--          <label for="title">Title *</label>--%>
<%--          <input type="text" id="title" name="title" required>--%>
<%--        </div>--%>

<%--        <div class="form-group">--%>
<%--          <label for="author">Author *</label>--%>
<%--          <input type="text" id="author" name="author" required>--%>
<%--        </div>--%>

<%--        <div class="form-group">--%>
<%--          <label for="isbn">ISBN</label>--%>
<%--          <input type="text" id="isbn" name="isbn">--%>
<%--        </div>--%>

<%--        <div class="form-group">--%>
<%--          <label for="category">Category *</label>--%>
<%--          <select id="category" name="category" required>--%>
<%--            <option value="">Select Category</option>--%>
<%--            <option value="Fiction">Fiction</option>--%>
<%--            <option value="Non-Fiction">Non-Fiction</option>--%>
<%--            <option value="Programming">Programming</option>--%>
<%--            <option value="Science">Science</option>--%>
<%--            <option value="History">History</option>--%>
<%--            <option value="Biography">Biography</option>--%>
<%--          </select>--%>
<%--        </div>--%>

<%--        <div class="form-group">--%>
<%--          <label for="publisher">Publisher</label>--%>
<%--          <input type="text" id="publisher" name="publisher">--%>
<%--        </div>--%>

<%--        <div class="form-group">--%>
<%--          <label for="publicationYear">Publication Year</label>--%>
<%--          <input type="number" id="publicationYear" name="publicationYear" min="1900" max="2024">--%>
<%--        </div>--%>

<%--        <div class="form-group">--%>
<%--          <label for="quantity">Quantity *</label>--%>
<%--          <input type="number" id="quantity" name="quantity" min="1" required>--%>
<%--        </div>--%>

<%--        <button type="submit" class="btn btn-primary">Add Book</button>--%>
<%--      </form>--%>
<%--    </div>--%>
<%--  </main>--%>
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
  <title>Add Book - Library Management System</title>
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

    .book-form {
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

    .form-group label::after {
      content: attr(data-required);
      color: #ef4444;
      margin-left: 4px;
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
      <li><a href="manageBooks" class="active">📖 Manage Books</a></li>
      <li><a href="manageUsers">👥 Manage Users</a></li>
      <li><a href="manageRequests">📋 Manage Requests</a></li>
      <li><a href="reports">📈 Reports</a></li>
      <li><a href="../logout">🚪 Logout</a></li>
    </ul>
  </nav>

  <main class="main-content">
    <header>
      <h1>➕ Add New Book</h1>
      <a href="manageBooks" class="btn btn-secondary">← Back to List</a>
    </header>

    <div class="form-container">
      <form action="manageBooks" method="post" class="book-form" onsubmit="return validateForm('bookForm')">
        <input type="hidden" name="action" value="add">

        <div class="form-group">
          <label for="title">📖 Title <span style="color: #ef4444;">*</span></label>
          <input type="text" id="title" name="title" required placeholder="Enter book title">
        </div>

        <div class="form-group">
          <label for="author">✍️ Author <span style="color: #ef4444;">*</span></label>
          <input type="text" id="author" name="author" required placeholder="Enter author name">
        </div>

        <div class="form-group">
          <label for="isbn">🔢 ISBN</label>
          <input type="text" id="isbn" name="isbn" placeholder="978-3-16-148410-0">
        </div>

        <div class="form-group">
          <label for="category">📚 Category <span style="color: #ef4444;">*</span></label>
          <select id="category" name="category" required>
            <option value="">Select Category</option>
            <option value="Fiction">Fiction</option>
            <option value="Non-Fiction">Non-Fiction</option>
            <option value="Programming">Programming</option>
            <option value="Science">Science</option>
            <option value="History">History</option>
            <option value="Biography">Biography</option>
          </select>
        </div>

        <div class="form-group">
          <label for="publisher">🏢 Publisher</label>
          <input type="text" id="publisher" name="publisher" placeholder="Publisher name">
        </div>

        <div class="form-group">
          <label for="publicationYear">📅 Publication Year</label>
          <input type="number" id="publicationYear" name="publicationYear" min="1900" max="2026" placeholder="2024">
        </div>

        <div class="form-group">
          <label for="quantity">🔢 Quantity <span style="color: #ef4444;">*</span></label>
          <input type="number" id="quantity" name="quantity" min="1" required placeholder="Number of copies">
        </div>

        <div style="display: flex; gap: 15px; justify-content: flex-end; margin-top: 30px;">
          <button type="reset" class="btn btn-secondary" style="background: #e2e8f0; color: #475569;">Reset</button>
          <button type="submit" class="btn btn-primary">➕ Add Book</button>
        </div>
      </form>
    </div>
  </main>
</div>

<script>
  function validateForm(formName) {
    // Basic validation to ensure required fields are filled
    var title = document.getElementById('title').value;
    var author = document.getElementById('author').value;
    var category = document.getElementById('category').value;
    var quantity = document.getElementById('quantity').value;

    if (!title.trim()) {
      alert('Please enter the book title');
      document.getElementById('title').focus();
      return false;
    }

    if (!author.trim()) {
      alert('Please enter the author name');
      document.getElementById('author').focus();
      return false;
    }

    if (!category) {
      alert('Please select a category');
      document.getElementById('category').focus();
      return false;
    }

    if (!quantity || quantity < 1) {
      alert('Please enter a valid quantity (minimum 1)');
      document.getElementById('quantity').focus();
      return false;
    }

    return true;
  }
</script>
</body>
</html>