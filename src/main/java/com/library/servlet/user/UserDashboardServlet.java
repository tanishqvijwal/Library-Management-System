package com.library.servlet.user;
import com.library.dao.BookDAO;
import com.library.dao.TransactionDAO;
import com.library.model.User;
import com.library.model.Book;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/user/dashboard")
public class UserDashboardServlet extends HttpServlet
{
    private BookDAO bookDAO = new BookDAO();
    private TransactionDAO transactionDAO = new TransactionDAO();
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException
    {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user != null)
        {
            List<Book> recentBooks = bookDAO.getAllBooks();
            if (recentBooks.size() > 5)
            {
                recentBooks = recentBooks.subList(0, 5);
            }
            request.setAttribute("recentBooks", recentBooks);
            request.setAttribute("issuedCount", transactionDAO.getUserIssuedBooks(user.getUserId()).size());
        }
        request.getRequestDispatcher("/user/dashboard.jsp").forward(request, response);
    }
}