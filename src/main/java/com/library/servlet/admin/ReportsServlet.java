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

@WebServlet("/admin/reports")
public class ReportsServlet extends HttpServlet
{
    private TransactionDAO transactionDAO = new TransactionDAO();
    private BookDAO bookDAO = new BookDAO();
    private UserDAO userDAO = new UserDAO();
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException
    {
        String reportType = request.getParameter("type");
        if ("overdue".equals(reportType))
        {
            request.setAttribute("overdueBooks", transactionDAO.getOverdueBooks());
            request.setAttribute("reportTitle", "Overdue Books Report");
        }
        else if ("available".equals(reportType))
        {
            request.setAttribute("books", bookDAO.getAllBooks());
            request.setAttribute("reportTitle", "Book Availability Report");
        }
        else if ("users".equals(reportType))
        {
            request.setAttribute("users", userDAO.getAllUsers());
            request.setAttribute("reportTitle", "Users Report");
        }
        else
        {
            request.setAttribute("transactions", transactionDAO.getPendingRequests());
            request.setAttribute("reportTitle", "Transaction Report");
        }
        request.getRequestDispatcher("/admin/reports.jsp").forward(request, response);
    }
}