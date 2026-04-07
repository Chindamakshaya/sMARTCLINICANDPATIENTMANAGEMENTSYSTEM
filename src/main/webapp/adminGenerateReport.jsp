<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.clinic.dao.AppointmentDAO" %>
<%@ page import="com.clinic.model.Appointment" %>
<%@ page import="java.util.List" %>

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

<!DOCTYPE html>
<html>
<head>
    <title>Reports - Smart Clinic</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f5f5f5; color: #333; }
        header { background: #2c3e50; color: white; padding: 20px 0; }
        nav { background: #34495e; padding: 10px 20px; }
        nav a { color: white; margin-right: 20px; text-decoration: none; }
        nav a:hover { color: #3498db; }
        .container { max-width: 1000px; margin: 20px auto; padding: 0 20px; }
        .report-card { background: white; border-radius: 8px; padding: 30px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        .report-card h2 { color: #2c3e50; margin-bottom: 20px; }
        .report-content { background: #f9f9f9; padding: 20px; border-radius: 4px; white-space: pre-wrap; font-family: monospace; line-height: 1.6; }
        .report-meta { display: grid; grid-template-columns: repeat(3, 1fr); gap: 15px; margin-bottom: 20px; }
        .stat { background: #ecf0f1; padding: 15px; border-radius: 4px; text-align: center; }
        .stat-value { font-size: 24px; font-weight: bold; color: #2c3e50; }
        .stat-label { color: #7f8c8d; font-size: 12px; margin-top: 5px; }
        .btn { padding: 10px 20px; background: #3498db; color: white; border: none; border-radius: 4px; cursor: pointer; font-weight: bold; }
        .btn:hover { background: #2980b9; }
        .print-btn { background: #27ae60; }
        .print-btn:hover { background: #229954; }
        footer { background: #2c3e50; color: white; text-align: center; padding: 15px; margin-top: 40px; }
    </style>
</head>
<body>
    <header>
        <h1>🏥 Smart Clinic - Reports</h1>
    </header>
    
    <nav>
        <a href="adminDashboard.jsp">Back to Dashboard</a>
    </nav>
    
    <div class="container">
        <div class="report-card">
            <h2>Appointment Report</h2>
            
            <%
                String startDate = request.getParameter("startDate");
                String endDate = request.getParameter("endDate");
                
                if (startDate != null && endDate != null) {
                    AppointmentDAO appointmentDAO = new AppointmentDAO();
                    List<Appointment> appointments = appointmentDAO.getAllAppointments();
                    
                    int totalAppointments = 0;
                    int confirmedAppointments = 0;
                    int cancelledAppointments = 0;
                    
                    for (Appointment apt : appointments) {
                        String aptDate = apt.getAppointmentDate().toString().split(" ")[0];
                        if (aptDate.compareTo(startDate) >= 0 && aptDate.compareTo(endDate) <= 0) {
                            totalAppointments++;
                            if ("CONFIRMED".equals(apt.getStatus())) {
                                confirmedAppointments++;
                            } else if ("CANCELLED".equals(apt.getStatus())) {
                                cancelledAppointments++;
                            }
                        }
                    }
            %>
            
            <div class="report-meta">
                <div class="stat">
                    <div class="stat-value"><%= totalAppointments %></div>
                    <div class="stat-label">Total Appointments</div>
                </div>
                <div class="stat">
                    <div class="stat-value"><%= confirmedAppointments %></div>
                    <div class="stat-label">Confirmed</div>
                </div>
                <div class="stat">
                    <div class="stat-value"><%= cancelledAppointments %></div>
                    <div class="stat-label">Cancelled</div>
                </div>
            </div>
            
            <h3>Appointment Details</h3>
            <div class="report-content">
Report Period: <%= startDate %> to <%= endDate %>
Generated: <%= new java.util.Date() %>

APPOINTMENT LIST:
<% for (Appointment apt : appointments) {
    String aptDate = apt.getAppointmentDate().toString().split(" ")[0];
    if (aptDate.compareTo(startDate) >= 0 && aptDate.compareTo(endDate) <= 0) {
%>
Booking Reference: <%= apt.getBookingReference() %>
Patient: <%= apt.getPatientName() %>
Email: <%= apt.getPatientEmail() %>
Phone: <%= apt.getPatientPhone() %>
Date/Time: <%= apt.getAppointmentDate() %>
Status: <%= apt.getStatus() %>
---

<% }} %>
            </div>
            
            <div style="margin-top: 20px;">
                <button class="btn" onclick="window.print()">📄 Print Report</button>
                <a href="adminDashboard.jsp" class="btn">Back to Dashboard</a>
            </div>
            
            <% } else { %>
                <p>No date range specified. Please use the Reports section in the dashboard.</p>
                <a href="adminDashboard.jsp" class="btn">Back to Dashboard</a>
            <% } %>
        </div>
    </div>
    
    <footer>
        <p>&copy; 2024 Smart Clinic. All rights reserved.</p>
    </footer>
</body>
</html>
