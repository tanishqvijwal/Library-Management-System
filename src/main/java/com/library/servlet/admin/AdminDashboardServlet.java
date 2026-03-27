package com.library.servlet.admin;
import com.library.dao.BookDAO;
import com.library.dao.TransactionDAO;
import com.library.dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet
{
    private BookDAO bookDAO = new BookDAO();
    private UserDAO userDAO = new UserDAO();
    private TransactionDAO transactionDAO = new TransactionDAO();
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException
    {
        request.setAttribute("totalBooks", bookDAO.getAllBooks().size());
        request.setAttribute("totalUsers", userDAO.getAllUsers().size());
        request.setAttribute("pendingRequests", transactionDAO.getPendingRequests().size());
        request.setAttribute("overdueBooks", transactionDAO.getOverdueBooks().size());
        request.getRequestDispatcher("/admin/dashboard.jsp").forward(request, response);
    }
}