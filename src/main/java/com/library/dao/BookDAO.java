package com.library.dao;

import com.library.model.Book;
import com.library.utils.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
public class BookDAO
{
    public List<Book> getAllBooks()
    {
        List<Book> books = new ArrayList<>();
        String query = "SELECT * FROM books WHERE status != 'lost'";
        try (Statement stmt = DBConnection.getConnection().createStatement())
        {
            ResultSet rs = stmt.executeQuery(query);
            while (rs.next())
            {
                Book book = new Book();
                book.setBookId(rs.getInt("book_id"));
                book.setTitle(rs.getString("title"));
                book.setAuthor(rs.getString("author"));
                book.setIsbn(rs.getString("isbn"));
                book.setCategory(rs.getString("category"));
                book.setPublisher(rs.getString("publisher"));
                book.setPublicationYear(rs.getInt("publication_year"));
                book.setQuantity(rs.getInt("quantity"));
                book.setAvailableCount(rs.getInt("available_count"));
                book.setStatus(rs.getString("status"));
                books.add(book);
            }
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }
        return books;
    }
    public List<Book> searchBooks(String searchTerm)
    {
        List<Book> books = new ArrayList<>();
        String query = "SELECT * FROM books WHERE title LIKE ? OR author LIKE ? OR category LIKE ?";
        try (PreparedStatement pstmt = DBConnection.getConnection().prepareStatement(query))
        {
            String searchPattern = "%" + searchTerm + "%";
            pstmt.setString(1, searchPattern);
            pstmt.setString(2, searchPattern);
            pstmt.setString(3, searchPattern);
            ResultSet rs = pstmt.executeQuery();
            while (rs.next())
            {
                Book book = new Book();
                book.setBookId(rs.getInt("book_id"));
                book.setTitle(rs.getString("title"));
                book.setAuthor(rs.getString("author"));
                book.setIsbn(rs.getString("isbn"));
                book.setCategory(rs.getString("category"));
                book.setPublisher(rs.getString("publisher"));
                book.setPublicationYear(rs.getInt("publication_year"));
                book.setQuantity(rs.getInt("quantity"));
                book.setAvailableCount(rs.getInt("available_count"));
                book.setStatus(rs.getString("status"));
                books.add(book);
            }
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }
        return books;
    }
    public Book getBookById(int bookId)
    {
        String query = "SELECT * FROM books WHERE book_id = ?";
        try (PreparedStatement pstmt = DBConnection.getConnection().prepareStatement(query))
        {
            pstmt.setInt(1, bookId);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next())
            {
                Book book = new Book();
                book.setBookId(rs.getInt("book_id"));
                book.setTitle(rs.getString("title"));
                book.setAuthor(rs.getString("author"));
                book.setIsbn(rs.getString("isbn"));
                book.setCategory(rs.getString("category"));
                book.setPublisher(rs.getString("publisher"));
                book.setPublicationYear(rs.getInt("publication_year"));
                book.setQuantity(rs.getInt("quantity"));
                book.setAvailableCount(rs.getInt("available_count"));
                book.setStatus(rs.getString("status"));
                return book;
            }
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }
        return null;
    }
    public boolean addBook(Book book)
    {
        String query = "INSERT INTO books (title, author, isbn, category, publisher, publication_year, quantity, available_count) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement pstmt = DBConnection.getConnection().prepareStatement(query))
        {
            pstmt.setString(1, book.getTitle());
            pstmt.setString(2, book.getAuthor());
            pstmt.setString(3, book.getIsbn());
            pstmt.setString(4, book.getCategory());
            pstmt.setString(5, book.getPublisher());
            pstmt.setInt(6, book.getPublicationYear());
            pstmt.setInt(7, book.getQuantity());
            pstmt.setInt(8, book.getQuantity());
            return pstmt.executeUpdate() > 0;
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }
        return false;
    }
    public boolean updateBook(Book book)
    {
        String query = "UPDATE books SET title=?, author=?, isbn=?, category=?, publisher=?, publication_year=?, quantity=?, available_count=? WHERE book_id=?";
        try (PreparedStatement pstmt = DBConnection.getConnection().prepareStatement(query))
        {
            pstmt.setString(1, book.getTitle());
            pstmt.setString(2, book.getAuthor());
            pstmt.setString(3, book.getIsbn());
            pstmt.setString(4, book.getCategory());
            pstmt.setString(5, book.getPublisher());
            pstmt.setInt(6, book.getPublicationYear());
            pstmt.setInt(7, book.getQuantity());
            pstmt.setInt(8, book.getAvailableCount());
            pstmt.setInt(9, book.getBookId());
            return pstmt.executeUpdate() > 0;
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }
        return false;
    }
    public boolean deleteBook(int bookId)
    {
        String query = "UPDATE books SET status='lost' WHERE book_id=?";
        try (PreparedStatement pstmt = DBConnection.getConnection().prepareStatement(query))
        {
            pstmt.setInt(1, bookId);
            return pstmt.executeUpdate() > 0;
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }
        return false;
    }
    public boolean updateBookAvailability(int bookId, int change)
    {
        String query = "UPDATE books SET available_count = available_count + ? WHERE book_id = ? AND available_count + ? >= 0";
        try (PreparedStatement pstmt = DBConnection.getConnection().prepareStatement(query))
        {
            pstmt.setInt(1, change);
            pstmt.setInt(2, bookId);
            pstmt.setInt(3, change);
            return pstmt.executeUpdate() > 0;
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }
        return false;
    }
}