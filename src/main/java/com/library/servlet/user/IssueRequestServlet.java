package com.library.servlet.user;

import com.library.dao.BookDAO;
import com.library.dao.TransactionDAO;
import com.library.model.Book;
import com.library.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/user/requestIssue")
public class IssueRequestServlet extends HttpServlet
{
    private TransactionDAO transactionDAO = new TransactionDAO();
    private BookDAO bookDAO = new BookDAO();
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException
    {
        System.out.println("=== IssueRequestServlet.doGet() called ===");
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null)
        {
            System.out.println("User not logged in");
            response.sendRedirect("../login");
            return;
        }
        String bookIdStr = request.getParameter("bookId");
        System.out.println("Book ID from GET: " + bookIdStr);
        if (bookIdStr == null || bookIdStr.trim().isEmpty())
        {
            response.sendRedirect("searchBooks");
            return;
        }
        try
        {
            int bookId = Integer.parseInt(bookIdStr);
            Book book = bookDAO.getBookById(bookId);
            if (book == null)
            {
                request.setAttribute("error", "Book not found.");
                request.getRequestDispatcher("/user/searchBooks").forward(request, response);
                return;
            }
            if (book.getAvailableCount() <= 0)
            {
                request.setAttribute("error", "Sorry, this book is currently not available.");
                request.getRequestDispatcher("/user/searchBooks").forward(request, response);
                return;
            }
            if (transactionDAO.hasUserRequestedBook(user.getUserId(), bookId))
            {
                request.setAttribute("error", "You have already requested this book. Please wait for admin approval.");
                request.getRequestDispatcher("/user/searchBooks").forward(request, response);
                return;
            }
            if (transactionDAO.hasUserIssuedBook(user.getUserId(), bookId))
            {
                request.setAttribute("error", "You already have this book issued. Please return it first.");
                request.getRequestDispatcher("/user/searchBooks").forward(request, response);
                return;
            }
            int issuedCount = transactionDAO.getUserIssuedBooksCount(user.getUserId());
            int maxBooks = user.getMembership() != null ? user.getMembership().getMaxBooks() : 0;
            if (issuedCount >= maxBooks)
            {
                request.setAttribute("error", "You have reached your maximum book limit (" + maxBooks + " books). Please return some books first.");
                request.getRequestDispatcher("/user/searchBooks").forward(request, response);
                return;
            }
            request.setAttribute("book", book);
            request.getRequestDispatcher("/user/requestIssue.jsp").forward(request, response);
        }
        catch (NumberFormatException e)
        {
            response.sendRedirect("searchBooks");
        }
    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException
    {
        System.out.println("=== IssueRequestServlet.doPost() called ===");
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null)
        {
            System.out.println("User not logged in");
            response.sendRedirect("../login");
            return;
        }
        System.out.println("User: " + user.getUsername());
        String bookIdStr = request.getParameter("bookId");
        System.out.println("Book ID from POST: " + bookIdStr);
        if (bookIdStr == null || bookIdStr.trim().isEmpty())
        {
            session.setAttribute("error", "Please select a book to issue.");
            response.sendRedirect("searchBooks");
            return;
        }
        try
        {
            int bookId = Integer.parseInt(bookIdStr);
            Book book = bookDAO.getBookById(bookId);
            if (book == null)
            {
                session.setAttribute("error", "Book not found.");
            }
            else if (book.getAvailableCount() <= 0)
            {
                session.setAttribute("error", "Sorry, this book is currently not available.");
            }
            else
            {
                int issuedCount = transactionDAO.getUserIssuedBooksCount(user.getUserId());
                int maxBooks = user.getMembership() != null ? user.getMembership().getMaxBooks() : 0;
                if (issuedCount >= maxBooks)
                {
                    session.setAttribute("error", "You have reached your maximum book limit (" + maxBooks + " books).");
                }
                else
                {
                    boolean success = transactionDAO.requestIssueBook(user.getUserId(), bookId);
                    if (success)
                    {
                        session.setAttribute("message", "Request submitted successfully! Waiting for admin approval.");
                        System.out.println("Request submitted successfully for book: " + book.getTitle());
                    }
                    else
                    {
                        session.setAttribute("error", "Failed to submit request. You may have already requested this book.");
                        System.out.println("Failed to submit request for book: " + book.getTitle());
                    }
                }
            }
        }
        catch (NumberFormatException e)
        {
            session.setAttribute("error", "Invalid book selection.");
            e.printStackTrace();
        }
        response.sendRedirect("searchBooks");
    }
}