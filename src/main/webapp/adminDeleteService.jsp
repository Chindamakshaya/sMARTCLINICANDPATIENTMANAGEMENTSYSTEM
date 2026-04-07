<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.clinic.dao.ServiceDAO" %>

<%
    // Check admin authentication
    HttpSession adminSession = request.getSession(false);
    boolean isAuthenticated = false;
    if (adminSession != null) {
        Object authAttr = adminSession.getAttribute("adminAuthenticated");
        isAuthenticated = authAttr != null && (Boolean) authAttr;
    }
    
    if (!isAuthenticated) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }
%>

<%
    String serviceIdStr = request.getParameter("serviceId");
    
    try {
        if (serviceIdStr != null && !serviceIdStr.isEmpty()) {
            int serviceId = Integer.parseInt(serviceIdStr);
            ServiceDAO serviceDAO = new ServiceDAO();
            
            if (serviceDAO.deleteService(serviceId)) {
                response.sendRedirect("adminDashboard.jsp?success=Service deleted successfully");
            } else {
                response.sendRedirect("adminDashboard.jsp?error=Failed to delete service");
            }
        }
    } catch (Exception e) {
        response.sendRedirect("adminDashboard.jsp?error=" + e.getMessage());
    }
%>
