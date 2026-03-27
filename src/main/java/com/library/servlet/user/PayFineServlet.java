package com.library.servlet.user;
import com.library.dao.FineDAO;
import com.library.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/user/payFine")
public class PayFineServlet extends HttpServlet
{
    private FineDAO fineDAO = new FineDAO();
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException
    {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        request.setAttribute("fines", fineDAO.getUserFines(user.getUserId()));
        request.setAttribute("totalFines", fineDAO.getTotalUnpaidFines(user.getUserId()));
        request.getRequestDispatcher("/user/payFine.jsp").forward(request, response);
    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException
    {
        int fineId = Integer.parseInt(request.getParameter("fineId"));
        if (fineDAO.payFine(fineId))
        {
            request.setAttribute("message", "Fine paid successfully!");
        }
        else
        {
            request.setAttribute("error", "Failed to pay fine. Please try again.");
        }
        doGet(request, response);
    }
}