package com.library.servlet.user;
import com.library.dao.TransactionDAO;
import com.library.dao.FineDAO;
import com.library.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/user/returnBook")
public class ReturnBookServlet extends HttpServlet
{
    private TransactionDAO transactionDAO = new TransactionDAO();
    private FineDAO fineDAO = new FineDAO();
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException
    {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        int transactionId = Integer.parseInt(request.getParameter("transactionId"));
        if (transactionDAO.returnBook(transactionId))
        {
            request.setAttribute("message", "Book returned successfully!");
        }
        else
        {
            request.setAttribute("error", "Failed to return book. Please try again.");
        }
        request.setAttribute("issuedBooks", transactionDAO.getUserIssuedBooks(user.getUserId()));
        request.setAttribute("fines", fineDAO.getUserFines(user.getUserId()));
        request.setAttribute("totalFines", fineDAO.getTotalUnpaidFines(user.getUserId()));
        request.getRequestDispatcher("/user/myBooks.jsp").forward(request, response);
    }
}