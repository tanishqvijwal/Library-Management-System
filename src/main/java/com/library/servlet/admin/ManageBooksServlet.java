package com.library.servlet.admin;
import com.library.dao.BookDAO;
import com.library.model.Book;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/manageBooks")
public class ManageBooksServlet extends HttpServlet
{
    private BookDAO bookDAO = new BookDAO();
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException
    {
        String action = request.getParameter("action");
        if ("delete".equals(action))
        {
            int bookId = Integer.parseInt(request.getParameter("id"));
            bookDAO.deleteBook(bookId);
            response.sendRedirect("manageBooks");
            return;
        }
        else if ("edit".equals(action))
        {
            int bookId = Integer.parseInt(request.getParameter("id"));
            Book book = bookDAO.getBookById(bookId);
            request.setAttribute("book", book);
            request.getRequestDispatcher("/admin/editBook.jsp").forward(request, response);
            return;
        }
        List<Book> books = bookDAO.getAllBooks();
        request.setAttribute("books", books);
        request.getRequestDispatcher("/admin/manageBooks.jsp").forward(request, response);
    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException
    {
        String action = request.getParameter("action");
        if ("add".equals(action))
        {
            Book book = new Book();
            book.setTitle(request.getParameter("title"));
            book.setAuthor(request.getParameter("author"));
            book.setIsbn(request.getParameter("isbn"));
            book.setCategory(request.getParameter("category"));
            book.setPublisher(request.getParameter("publisher"));
            book.setPublicationYear(Integer.parseInt(request.getParameter("publicationYear")));
            book.setQuantity(Integer.parseInt(request.getParameter("quantity")));
            bookDAO.addBook(book);
        }
        else if ("update".equals(action))
        {
            Book book = new Book();
            book.setBookId(Integer.parseInt(request.getParameter("bookId")));
            book.setTitle(request.getParameter("title"));
            book.setAuthor(request.getParameter("author"));
            book.setIsbn(request.getParameter("isbn"));
            book.setCategory(request.getParameter("category"));
            book.setPublisher(request.getParameter("publisher"));
            book.setPublicationYear(Integer.parseInt(request.getParameter("publicationYear")));
            book.setQuantity(Integer.parseInt(request.getParameter("quantity")));
            book.setAvailableCount(Integer.parseInt(request.getParameter("availableCount")));
            bookDAO.updateBook(book);
        }
        response.sendRedirect("manageBooks");
    }
}