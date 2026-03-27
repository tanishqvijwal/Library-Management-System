package com.library.servlet.user;
import com.library.dao.BookDAO;
import com.library.model.Book;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/user/searchBooks")
public class SearchBooksServlet extends HttpServlet
{
    private BookDAO bookDAO = new BookDAO();
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException
    {
        String searchTerm = request.getParameter("search");
        if (searchTerm != null && !searchTerm.trim().isEmpty())
        {
            List<Book> books = bookDAO.searchBooks(searchTerm);
            request.setAttribute("books", books);
            request.setAttribute("searchTerm", searchTerm);
        }
        else
        {
            List<Book> books = bookDAO.getAllBooks();
            request.setAttribute("books", books);
        }
        request.getRequestDispatcher("/user/searchBooks.jsp").forward(request, response);
    }
}