package com.library.filter;

import com.library.model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter("/*")
public class AuthenticationFilter implements Filter
{
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException
    {
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);
        String uri = httpRequest.getRequestURI();
        String contextPath = httpRequest.getContextPath();
        String path = uri.substring(contextPath.length());
        if (path.equals("/") || path.equals("/login") || path.equals("/register") ||
                path.startsWith("/css/") || path.startsWith("/js/") || path.startsWith("/images/"))
        {
            chain.doFilter(request, response);
            return;
        }
        if (session == null || session.getAttribute("user") == null)
        {
            httpResponse.sendRedirect(contextPath + "/login");
            return;
        }
        User user = (User) session.getAttribute("user");
        if (path.startsWith("/admin/") && !"admin".equals(user.getRole()))
        {
            httpResponse.sendRedirect(contextPath + "/user/dashboard");
            return;
        }
        if (path.startsWith("/user/") && !"user".equals(user.getRole()))
        {
            httpResponse.sendRedirect(contextPath + "/admin/dashboard");
            return;
        }
        chain.doFilter(request, response);
    }
    @Override
    public void destroy() {}
}