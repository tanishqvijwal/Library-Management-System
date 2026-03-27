package com.library.dao;

import com.library.model.Fine;
import com.library.model.Transaction;
import com.library.utils.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class FineDAO
{
    public List<Fine> getUserFines(int userId)
    {
        List<Fine> fines = new ArrayList<>();
        String query = "SELECT f.*, t.user_id, t.book_id, t.issue_date, t.due_date " +
                "FROM fines f " +
                "JOIN transactions t ON f.transaction_id = t.transaction_id " +
                "WHERE t.user_id = ? AND f.paid_status = false";
        try (PreparedStatement pstmt = DBConnection.getConnection().prepareStatement(query))
        {
            pstmt.setInt(1, userId);
            ResultSet rs = pstmt.executeQuery();
            while (rs.next())
            {
                Fine fine = new Fine();
                fine.setFineId(rs.getInt("fine_id"));
                fine.setTransactionId(rs.getInt("transaction_id"));
                fine.setAmount(rs.getDouble("amount"));
                fine.setPaidStatus(rs.getBoolean("paid_status"));
                Transaction transaction = new Transaction();
                transaction.setTransactionId(rs.getInt("transaction_id"));
                transaction.setUserId(rs.getInt("user_id"));
                transaction.setBookId(rs.getInt("book_id"));
                transaction.setIssueDate(rs.getDate("issue_date"));
                transaction.setDueDate(rs.getDate("due_date"));
                fine.setTransaction(transaction);
                fines.add(fine);
            }
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }
        return fines;
    }
    public boolean payFine(int fineId)
    {
        String query = "UPDATE fines SET paid_status = true, paid_date = CURDATE() WHERE fine_id = ?";
        try (PreparedStatement pstmt = DBConnection.getConnection().prepareStatement(query))
        {
            pstmt.setInt(1, fineId);
            return pstmt.executeUpdate() > 0;
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }
        return false;
    }
    public double getTotalUnpaidFines(int userId)
    {
        String query = "SELECT SUM(f.amount) as total FROM fines f " +
                "JOIN transactions t ON f.transaction_id = t.transaction_id " +
                "WHERE t.user_id = ? AND f.paid_status = false";
        try (PreparedStatement pstmt = DBConnection.getConnection().prepareStatement(query))
        {
            pstmt.setInt(1, userId);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next())
            {
                return rs.getDouble("total");
            }
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }
        return 0;
    }
}