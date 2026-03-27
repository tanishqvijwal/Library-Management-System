package com.library.dao;

import com.library.model.User;
import com.library.model.Membership;
import com.library.utils.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class UserDAO
{
    public boolean validateUser(String username, String password)
    {
        String query = "SELECT * FROM users WHERE username = ? AND password = ? AND status = 'active'";
        try (PreparedStatement pstmt = DBConnection.getConnection().prepareStatement(query))
        {
            pstmt.setString(1, username);
            pstmt.setString(2, password);
            ResultSet rs = pstmt.executeQuery();
            return rs.next();
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }
        return false;
    }
    public User getUserByUsername(String username)
    {
        String query = "SELECT u.*, m.type, m.max_books, m.duration_days, m.fine_per_day " +
                "FROM users u LEFT JOIN memberships m ON u.membership_id = m.membership_id " +
                "WHERE u.username = ?";
        try (PreparedStatement pstmt = DBConnection.getConnection().prepareStatement(query))
        {
            pstmt.setString(1, username);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next())
            {
                User user = new User();
                user.setUserId(rs.getInt("user_id"));
                user.setUsername(rs.getString("username"));
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));
                user.setPhone(rs.getString("phone"));
                user.setRole(rs.getString("role"));
                user.setMembershipId(rs.getInt("membership_id"));
                user.setStatus(rs.getString("status"));
                Membership membership = new Membership();
                membership.setMembershipId(rs.getInt("membership_id"));
                membership.setType(rs.getString("type"));
                membership.setMaxBooks(rs.getInt("max_books"));
                membership.setDurationDays(rs.getInt("duration_days"));
                membership.setFinePerDay(rs.getDouble("fine_per_day"));
                user.setMembership(membership);
                return user;
            }
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }
        return null;
    }
    public User getUserById(int userId)
    {
        String query = "SELECT u.*, m.type, m.max_books, m.duration_days, m.fine_per_day " +
                "FROM users u LEFT JOIN memberships m ON u.membership_id = m.membership_id " +
                "WHERE u.user_id = ?";
        try (PreparedStatement pstmt = DBConnection.getConnection().prepareStatement(query))
        {
            pstmt.setInt(1, userId);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next())
            {
                User user = new User();
                user.setUserId(rs.getInt("user_id"));
                user.setUsername(rs.getString("username"));
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));
                user.setPhone(rs.getString("phone"));
                user.setRole(rs.getString("role"));
                user.setMembershipId(rs.getInt("membership_id"));
                user.setStatus(rs.getString("status"));
                Membership membership = new Membership();
                membership.setMembershipId(rs.getInt("membership_id"));
                membership.setType(rs.getString("type"));
                membership.setMaxBooks(rs.getInt("max_books"));
                membership.setDurationDays(rs.getInt("duration_days"));
                membership.setFinePerDay(rs.getDouble("fine_per_day"));
                user.setMembership(membership);
                return user;
            }
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }
        return null;
    }
    public List<User> getAllUsers()
    {
        List<User> users = new ArrayList<>();
        String query = "SELECT * FROM users WHERE role = 'user'";
        try (Statement stmt = DBConnection.getConnection().createStatement())
        {
            ResultSet rs = stmt.executeQuery(query);
            while (rs.next())
            {
                User user = new User();
                user.setUserId(rs.getInt("user_id"));
                user.setUsername(rs.getString("username"));
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));
                user.setPhone(rs.getString("phone"));
                user.setRole(rs.getString("role"));
                user.setStatus(rs.getString("status"));
                users.add(user);
            }
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }
        return users;
    }
    public boolean addUser(User user)
    {
        String query = "INSERT INTO users (username, password, name, email, phone, role, membership_id) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement pstmt = DBConnection.getConnection().prepareStatement(query))
        {
            pstmt.setString(1, user.getUsername());
            pstmt.setString(2, user.getPassword());
            pstmt.setString(3, user.getName());
            pstmt.setString(4, user.getEmail());
            pstmt.setString(5, user.getPhone());
            pstmt.setString(6, user.getRole());
            pstmt.setInt(7, user.getMembershipId());
            return pstmt.executeUpdate() > 0;
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }
        return false;
    }
    public boolean updateUser(User user)
    {
        String query = "UPDATE users SET name=?, email=?, phone=?, membership_id=? WHERE user_id=?";
        try (PreparedStatement pstmt = DBConnection.getConnection().prepareStatement(query))
        {
            pstmt.setString(1, user.getName());
            pstmt.setString(2, user.getEmail());
            pstmt.setString(3, user.getPhone());
            pstmt.setInt(4, user.getMembershipId());
            pstmt.setInt(5, user.getUserId());
            return pstmt.executeUpdate() > 0;
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }
        return false;
    }
    public boolean deleteUser(int userId)
    {
        String query = "UPDATE users SET status='inactive' WHERE user_id=?";
        try (PreparedStatement pstmt = DBConnection.getConnection().prepareStatement(query))
        {
            pstmt.setInt(1, userId);
            return pstmt.executeUpdate() > 0;
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }
        return false;
    }
    public List<Membership> getAllMemberships()
    {
        List<Membership> memberships = new ArrayList<>();
        String query = "SELECT * FROM memberships";
        try (Statement stmt = DBConnection.getConnection().createStatement())
        {
            ResultSet rs = stmt.executeQuery(query);
            while (rs.next())
            {
                Membership membership = new Membership();
                membership.setMembershipId(rs.getInt("membership_id"));
                membership.setType(rs.getString("type"));
                membership.setMaxBooks(rs.getInt("max_books"));
                membership.setDurationDays(rs.getInt("duration_days"));
                membership.setFinePerDay(rs.getDouble("fine_per_day"));
                memberships.add(membership);
            }
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }
        return memberships;
    }
}