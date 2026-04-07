package com.clinic.filter;

import java.io.IOException;
import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * Filter to authenticate admin access
 */
@WebFilter(urlPatterns = {"/adminDashboard.jsp", "/adminAddService.jsp", "/adminDeleteService.jsp", "/adminGenerateReport.jsp"})
public class AdminAuthFilter implements Filter {

    private FilterConfig filterConfig;

    @Override
    public void init(FilterConfig fConfig) throws ServletException {
        this.filterConfig = fConfig;
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        
        // Get session
        HttpSession session = httpRequest.getSession(false);
        
        // Check if user is authenticated
        boolean isAuthenticated = false;
        if (session != null) {
            Object authAttr = session.getAttribute("adminAuthenticated");
            isAuthenticated = authAttr != null && (Boolean) authAttr;
        }
        
        if (isAuthenticated) {
            // User is authenticated, proceed with request
            chain.doFilter(request, response);
        } else {
            // User is not authenticated, redirect to login
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/adminLogin.jsp");
        }
    }

    @Override
    public void destroy() {
        // Cleanup if needed
    }
}
