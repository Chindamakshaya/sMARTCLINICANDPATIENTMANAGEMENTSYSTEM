package com.clinic.servlet;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * Servlet for handling admin authentication
 */
@WebServlet(urlPatterns = "/adminAuth")
public class AdminAuthServlet extends HttpServlet {

    private static final String ADMIN_PASSWORD = "admin123";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("login".equals(action)) {
            handleLogin(request, response);
        } else if ("logout".equals(action)) {
            handleLogout(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/adminLogin.jsp");
        }
    }

    private void handleLogin(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String password = request.getParameter("password");
        
        if (password != null && password.equals(ADMIN_PASSWORD)) {
            // Password is correct, create session
            HttpSession session = request.getSession(true);
            session.setAttribute("adminAuthenticated", true);
            session.setMaxInactiveInterval(30 * 60); // 30 minutes
            
            response.sendRedirect(request.getContextPath() + "/adminDashboard.jsp");
        } else {
            // Password is incorrect
            response.sendRedirect(request.getContextPath() + "/adminLogin.jsp?error=Invalid password");
        }
    }

    private void handleLogout(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        response.sendRedirect(request.getContextPath() + "/adminLogin.jsp?message=Logged out successfully");
    }

    @Override
    public String getServletInfo() {
        return "Admin Authentication Servlet";
    }
}
