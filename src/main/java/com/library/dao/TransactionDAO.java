package com.library.dao;

import com.library.model.Transaction;
import com.library.model.Book;
import com.library.model.User;
import com.library.utils.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Date;
import java.util.ArrayList;
import java.util.List;

public class TransactionDAO
{
    public boolean requestIssueBook(int userId, int bookId)
    {
        String query = "INSERT INTO issue_requests (user_id, book_id, status) VALUES (?, ?, 'pending')";
        try (PreparedStatement pstmt = DBConnection.getConnection().prepareStatement(query))
        {
            pstmt.setInt(1, userId);
            pstmt.setInt(2, bookId);
            return pstmt.executeUpdate() > 0;
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }
        return false;
    }
    public List<Transaction> getPendingRequests()
    {
        List<Transaction> requests = new ArrayList<>();
        String query = "SELECT ir.request_id, u.name as user_name, b.title as book_title, ir.request_date " +
                "FROM issue_requests ir " +
                "JOIN users u ON ir.user_id = u.user_id " +
                "JOIN books b ON ir.book_id = b.book_id " +
                "WHERE ir.status = 'pending'";
        try (Statement stmt = DBConnection.getConnection().createStatement())
        {
            ResultSet rs = stmt.executeQuery(query);
            while (rs.next())
            {
                Transaction transaction = new Transaction();
                transaction.setTransactionId(rs.getInt("request_id"));
                User user = new User();
                user.setName(rs.getString("user_name"));
                transaction.setUser(user);
                Book book = new Book();
                book.setTitle(rs.getString("book_title"));
                transaction.setBook(book);
                transaction.setIssueDate(rs.getDate("request_date"));
                requests.add(transaction);
            }
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }
        return requests;
    }
    public boolean approveIssueRequest(int requestId)
    {
        try
        {
            Connection conn = DBConnection.getConnection();
            conn.setAutoCommit(false);
            String getRequest = "SELECT user_id, book_id FROM issue_requests WHERE request_id = ?";
            PreparedStatement pstmt1 = conn.prepareStatement(getRequest);
            pstmt1.setInt(1, requestId);
            ResultSet rs = pstmt1.executeQuery();
            if (rs.next())
            {
                int userId = rs.getInt("user_id");
                int bookId = rs.getInt("book_id");
                BookDAO bookDAO = new BookDAO();
                Book book = bookDAO.getBookById(bookId);
                if (book == null || book.getAvailableCount() <= 0)
                {
                    conn.rollback();
                    System.out.println("Book not available for approval");
                    return false;
                }
                UserDAO userDAO = new UserDAO();
                User user = userDAO.getUserById(userId);
                if (user == null)
                {
                    conn.rollback();
                    System.out.println("User not found for ID: " + userId);
                    return false;
                }
                if (user.getMembership() == null)
                {
                    conn.rollback();
                    System.out.println("User has no membership assigned");
                    return false;
                }
                int duration = user.getMembership().getDurationDays();
                System.out.println("Duration days for user: " + duration);
                long dueDateMillis = System.currentTimeMillis() + (duration * 24L * 60L * 60L * 1000L);
                Date dueDate = new Date(dueDateMillis);
                String insertTransaction = "INSERT INTO transactions (user_id, book_id, issue_date, due_date, status) " +
                        "VALUES (?, ?, CURDATE(), ?, 'issued')";
                PreparedStatement pstmt2 = conn.prepareStatement(insertTransaction);
                pstmt2.setInt(1, userId);
                pstmt2.setInt(2, bookId);
                pstmt2.setDate(3, dueDate);
                int transactionResult = pstmt2.executeUpdate();
                if (transactionResult <= 0)
                {
                    conn.rollback();
                    System.out.println("Failed to create transaction");
                    return false;
                }
                boolean availabilityUpdated = bookDAO.updateBookAvailability(bookId, -1);
                if (!availabilityUpdated)
                {
                    conn.rollback();
                    System.out.println("Failed to update book availability");
                    return false;
                }
                String updateRequest = "UPDATE issue_requests SET status = 'approved' WHERE request_id = ?";
                PreparedStatement pstmt3 = conn.prepareStatement(updateRequest);
                pstmt3.setInt(1, requestId);
                int requestUpdated = pstmt3.executeUpdate();
                if (requestUpdated > 0)
                {
                    conn.commit();
                    System.out.println("Request approved successfully for user: " + user.getUsername());
                    return true;
                }
                else
                {
                    conn.rollback();
                    System.out.println("Failed to update request status");
                    return false;
                }
            }
            conn.rollback();
        }
        catch (SQLException e)
        {
            e.printStackTrace();
            try
            {
                DBConnection.getConnection().rollback();
            }
            catch (SQLException ex)
            {
                ex.printStackTrace();
            }
        }
        return false;
    }
    public boolean rejectIssueRequest(int requestId)
    {
        String query = "UPDATE issue_requests SET status = 'rejected' WHERE request_id = ?";
        try (PreparedStatement pstmt = DBConnection.getConnection().prepareStatement(query))
        {
            pstmt.setInt(1, requestId);
            return pstmt.executeUpdate() > 0;
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }
        return false;
    }
    public List<Transaction> getUserIssuedBooks(int userId)
    {
        List<Transaction> transactions = new ArrayList<>();
        String query = "SELECT t.*, b.title, b.author, b.isbn " +
                "FROM transactions t " +
                "JOIN books b ON t.book_id = b.book_id " +
                "WHERE t.user_id = ? AND t.status = 'issued'";
        try (PreparedStatement pstmt = DBConnection.getConnection().prepareStatement(query))
        {
            pstmt.setInt(1, userId);
            ResultSet rs = pstmt.executeQuery();
            while (rs.next())
            {
                Transaction transaction = new Transaction();
                transaction.setTransactionId(rs.getInt("transaction_id"));
                transaction.setIssueDate(rs.getDate("issue_date"));
                transaction.setDueDate(rs.getDate("due_date"));
                transaction.setStatus(rs.getString("status"));
                Book book = new Book();
                book.setTitle(rs.getString("title"));
                book.setAuthor(rs.getString("author"));
                book.setIsbn(rs.getString("isbn"));
                transaction.setBook(book);
                transactions.add(transaction);
            }
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }
        return transactions;
    }
    public boolean returnBook(int transactionId)
    {
        try
        {
            Connection conn = DBConnection.getConnection();
            conn.setAutoCommit(false);
            String getTransaction = "SELECT user_id, book_id, due_date FROM transactions WHERE transaction_id = ? AND status = 'issued'";
            PreparedStatement pstmt1 = conn.prepareStatement(getTransaction);
            pstmt1.setInt(1, transactionId);
            ResultSet rs = pstmt1.executeQuery();
            if (rs.next())
            {
                int userId = rs.getInt("user_id");
                int bookId = rs.getInt("book_id");
                Date dueDate = rs.getDate("due_date");
                Date today = new Date(System.currentTimeMillis());
                if (today.after(dueDate))
                {
                    long diff = today.getTime() - dueDate.getTime();
                    int daysOverdue = (int) (diff / (24 * 60 * 60 * 1000));
                    UserDAO userDAO = new UserDAO();
                    User user = userDAO.getUserById(userId);
                    if (user != null && user.getMembership() != null)
                    {
                        double fineAmount = daysOverdue * user.getMembership().getFinePerDay();
                        String insertFine = "INSERT INTO fines (transaction_id, amount, paid_status) VALUES (?, ?, false)";
                        PreparedStatement pstmt2 = conn.prepareStatement(insertFine);
                        pstmt2.setInt(1, transactionId);
                        pstmt2.setDouble(2, fineAmount);
                        pstmt2.executeUpdate();
                        System.out.println("Fine created: ₹" + fineAmount + " for " + daysOverdue + " days overdue");
                    }
                }
                String updateTransaction = "UPDATE transactions SET return_date = CURDATE(), status = 'returned' WHERE transaction_id = ?";
                PreparedStatement pstmt3 = conn.prepareStatement(updateTransaction);
                pstmt3.setInt(1, transactionId);
                pstmt3.executeUpdate();
                BookDAO bookDAO = new BookDAO();
                bookDAO.updateBookAvailability(bookId, 1);
                conn.commit();
                System.out.println("Book returned successfully. Transaction ID: " + transactionId);
                return true;
            }
            conn.rollback();
        }
        catch (SQLException e)
        {
            e.printStackTrace();
            try
            {
                DBConnection.getConnection().rollback();
            }
            catch (SQLException ex)
            {
                ex.printStackTrace();
            }
        }
        return false;
    }
    public List<Transaction> getOverdueBooks()
    {
        List<Transaction> overdue = new ArrayList<>();
        String query = "SELECT t.*, u.name as user_name, b.title as book_title " +
                "FROM transactions t " +
                "JOIN users u ON t.user_id = u.user_id " +
                "JOIN books b ON t.book_id = b.book_id " +
                "WHERE t.status = 'issued' AND t.due_date < CURDATE()";
        try (Statement stmt = DBConnection.getConnection().createStatement())
        {
            ResultSet rs = stmt.executeQuery(query);
            while (rs.next())
            {
                Transaction transaction = new Transaction();
                transaction.setTransactionId(rs.getInt("transaction_id"));
                transaction.setIssueDate(rs.getDate("issue_date"));
                transaction.setDueDate(rs.getDate("due_date"));
                User user = new User();
                user.setName(rs.getString("user_name"));
                transaction.setUser(user);
                Book book = new Book();
                book.setTitle(rs.getString("book_title"));
                transaction.setBook(book);
                overdue.add(transaction);
            }
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }
        return overdue;
    }
    public boolean hasUserRequestedBook(int userId, int bookId) {
        String query = "SELECT COUNT(*) FROM issue_requests WHERE user_id = ? AND book_id = ? AND status = 'pending'";
        try (PreparedStatement pstmt = DBConnection.getConnection().prepareStatement(query)) {
            pstmt.setInt(1, userId);
            pstmt.setInt(2, bookId);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean hasUserIssuedBook(int userId, int bookId) {
        String query = "SELECT COUNT(*) FROM transactions WHERE user_id = ? AND book_id = ? AND status = 'issued'";
        try (PreparedStatement pstmt = DBConnection.getConnection().prepareStatement(query)) {
            pstmt.setInt(1, userId);
            pstmt.setInt(2, bookId);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public int getUserIssuedBooksCount(int userId) {
        String query = "SELECT COUNT(*) FROM transactions WHERE user_id = ? AND status = 'issued'";
        try (PreparedStatement pstmt = DBConnection.getConnection().prepareStatement(query)) {
            pstmt.setInt(1, userId);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
}