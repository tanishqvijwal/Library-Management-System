package com.library.dao;

import com.library.model.Membership;
import com.library.utils.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MembershipDAO
{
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
    public Membership getMembershipById(int membershipId)
    {
        String query = "SELECT * FROM memberships WHERE membership_id = ?";
        try (PreparedStatement pstmt = DBConnection.getConnection().prepareStatement(query))
        {
            pstmt.setInt(1, membershipId);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next())
            {
                Membership membership = new Membership();
                membership.setMembershipId(rs.getInt("membership_id"));
                membership.setType(rs.getString("type"));
                membership.setMaxBooks(rs.getInt("max_books"));
                membership.setDurationDays(rs.getInt("duration_days"));
                membership.setFinePerDay(rs.getDouble("fine_per_day"));
                return membership;
            }
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }
        return null;
    }
    public boolean addMembership(Membership membership)
    {
        String query = "INSERT INTO memberships (type, max_books, duration_days, fine_per_day) VALUES (?, ?, ?, ?)";
        try (PreparedStatement pstmt = DBConnection.getConnection().prepareStatement(query))
        {
            pstmt.setString(1, membership.getType());
            pstmt.setInt(2, membership.getMaxBooks());
            pstmt.setInt(3, membership.getDurationDays());
            pstmt.setDouble(4, membership.getFinePerDay());
            return pstmt.executeUpdate() > 0;
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }
        return false;
    }
    public boolean updateMembership(Membership membership)
    {
        String query = "UPDATE memberships SET type=?, max_books=?, duration_days=?, fine_per_day=? WHERE membership_id=?";
        try (PreparedStatement pstmt = DBConnection.getConnection().prepareStatement(query))
        {
            pstmt.setString(1, membership.getType());
            pstmt.setInt(2, membership.getMaxBooks());
            pstmt.setInt(3, membership.getDurationDays());
            pstmt.setDouble(4, membership.getFinePerDay());
            pstmt.setInt(5, membership.getMembershipId());
            return pstmt.executeUpdate() > 0;
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }
        return false;
    }
    public boolean deleteMembership(int membershipId)
    {
        String query = "DELETE FROM memberships WHERE membership_id=?";
        try (PreparedStatement pstmt = DBConnection.getConnection().prepareStatement(query))
        {
            pstmt.setInt(1, membershipId);
            return pstmt.executeUpdate() > 0;
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }
        return false;
    }
}