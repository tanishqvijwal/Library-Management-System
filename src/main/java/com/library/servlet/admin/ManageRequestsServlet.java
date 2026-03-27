package com.library.servlet.admin;
import com.library.dao.TransactionDAO;
import com.library.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/admin/manageRequests")
public class ManageRequestsServlet extends HttpServlet
{
    private TransactionDAO transactionDAO = new TransactionDAO();
    @Override
    protected void service(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException
    {
        String method = request.getMethod();
        System.out.println("Request method: " + method);
        if ("POST".equalsIgnoreCase(method))
        {
            doPost(request, response);
        }
        else
        {
            doGet(request, response);
        }
    }
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException
    {
        processRequest(request, response);
    }
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException
    {
        processRequest(request, response);
    }
    private void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException
    {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null)
        {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        User user = (User) session.getAttribute("user");
        if (!"admin".equals(user.getRole()))
        {
            response.sendRedirect(request.getContextPath() + "/user/dashboard");
            return;
        }
        String action = request.getParameter("action");
        if ("approve".equals(action))
        {
            int requestId = Integer.parseInt(request.getParameter("id"));
            transactionDAO.approveIssueRequest(requestId);
            response.sendRedirect("manageRequests");
            return;
        }
        else if ("reject".equals(action))
        {
            int requestId = Integer.parseInt(request.getParameter("id"));
            transactionDAO.rejectIssueRequest(requestId);
            response.sendRedirect("manageRequests");
            return;
        }
        request.setAttribute("pendingRequests", transactionDAO.getPendingRequests());
        request.getRequestDispatcher("/admin/manageRequests.jsp").forward(request, response);
    }
}