package com.library.servlet.admin;
import com.library.dao.UserDAO;
import com.library.dao.MembershipDAO;
import com.library.model.User;
import com.library.model.Membership;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/manageUsers")
public class ManageUsersServlet extends HttpServlet
{
    private UserDAO userDAO = new UserDAO();
    private MembershipDAO membershipDAO = new MembershipDAO();
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException
    {
        String action = request.getParameter("action");
        if ("delete".equals(action))
        {
            int userId = Integer.parseInt(request.getParameter("id"));
            userDAO.deleteUser(userId);
            response.sendRedirect("manageUsers");
            return;
        }
        else if ("edit".equals(action))
        {
            int userId = Integer.parseInt(request.getParameter("id"));
            List<User> users = userDAO.getAllUsers();
            User editUser = null;
            for (User u : users)
            {
                if (u.getUserId() == userId)
                {
                    editUser = u;
                    break;
                }
            }
            request.setAttribute("editUser", editUser);
        }
        else if ("add".equals(action))
        {
            List<Membership> memberships = membershipDAO.getAllMemberships();
            request.setAttribute("memberships", memberships);
            request.getRequestDispatcher("/admin/addUser.jsp").forward(request, response);
            return;
        }
        List<User> users = userDAO.getAllUsers();
        List<Membership> memberships = membershipDAO.getAllMemberships();
        request.setAttribute("users", users);
        request.setAttribute("memberships", memberships);
        request.getRequestDispatcher("/admin/manageUsers.jsp").forward(request, response);
    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException
    {
        String action = request.getParameter("action");
        if ("add".equals(action))
        {
            User user = new User();
            user.setUsername(request.getParameter("username"));
            user.setPassword(request.getParameter("password"));
            user.setName(request.getParameter("name"));
            user.setEmail(request.getParameter("email"));
            user.setPhone(request.getParameter("phone"));
            user.setRole("user");
            user.setMembershipId(Integer.parseInt(request.getParameter("membershipId")));
            userDAO.addUser(user);
        }
        else if ("update".equals(action))
        {
            User user = new User();
            user.setUserId(Integer.parseInt(request.getParameter("userId")));
            user.setName(request.getParameter("name"));
            user.setEmail(request.getParameter("email"));
            user.setPhone(request.getParameter("phone"));
            user.setMembershipId(Integer.parseInt(request.getParameter("membershipId")));
            userDAO.updateUser(user);
        }
        response.sendRedirect("manageUsers");
    }
}