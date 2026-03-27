package com.library.servlet;
import com.library.dao.UserDAO;
import com.library.model.User;
import com.library.utils.ValidationUtils;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet
{
    private UserDAO userDAO = new UserDAO();
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException
    {
        request.getRequestDispatcher("/register.jsp").forward(request, response);
    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException
    {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        int membershipId = Integer.parseInt(request.getParameter("membershipId"));
        if (!password.equals(confirmPassword))
        {
            request.setAttribute("error", "Passwords do not match!");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }
        if (!ValidationUtils.isValidUsername(username))
        {
            request.setAttribute("error", "Username must be 3-20 characters!");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }
        if (!ValidationUtils.isValidPassword(password))
        {
            request.setAttribute("error", "Password must be at least 6 characters!");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }
        if (!ValidationUtils.isValidEmail(email))
        {
            request.setAttribute("error", "Invalid email address!");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }
        if (!ValidationUtils.isValidPhone(phone))
        {
            request.setAttribute("error", "Invalid phone number! Must be 10 digits.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }
        User user = new User();
        user.setUsername(username);
        user.setPassword(password);
        user.setName(name);
        user.setEmail(email);
        user.setPhone(phone);
        user.setRole("user");
        user.setMembershipId(membershipId);
        if (userDAO.addUser(user))
        {
            request.setAttribute("message", "Registration successful! Please login.");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
        }
        else
        {
            request.setAttribute("error", "Registration failed! Username or email may already exist.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
        }
    }
}