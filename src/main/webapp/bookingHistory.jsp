<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.clinic.dao.AppointmentDAO" %>
<%@ page import="com.clinic.model.Appointment" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html>
<head>
    <title>My Appointments - Smart Clinic</title>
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
        .table-card { background: white; border-radius: 8px; padding: 20px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        .table-card h2 { color: #2c3e50; margin-bottom: 20px; }
        table { width: 100%; border-collapse: collapse; }
        th { background: #34495e; color: white; padding: 12px; text-align: left; font-weight: bold; }
        td { padding: 12px; border-bottom: 1px solid #ddd; }
        tr:hover { background: #f9f9f9; }
        .badge { display: inline-block; padding: 5px 10px; border-radius: 20px; font-size: 12px; font-weight: bold; }
        .badge-confirmed { background: #d5f4e6; color: #27ae60; }
        .badge-cancelled { background: #fadbd8; color: #e74c3c; }
        .no-data { text-align: center; padding: 40px; color: #7f8c8d; }
        .email-filter { margin-bottom: 20px; }
        .email-filter input { padding: 10px; border: 1px solid #ddd; border-radius: 4px; width: 300px; }
        .email-filter button { padding: 10px 20px; background: #3498db; color: white; border: none; border-radius: 4px; cursor: pointer; font-weight: bold; margin-left: 10px; }
        .email-filter button:hover { background: #2980b9; }
        footer { background: #2c3e50; color: white; text-align: center; padding: 15px; margin-top: 40px; }
    </style>
</head>
<body>
    <header>
        <h1>🏥 Smart Clinic Management System</h1>
    </header>
    
    <nav>
        <a href="patientHome.jsp">Home</a>
        <a href="bookAppointment.jsp">Book New</a>
    </nav>
    
    <div class="container">
        <div class="table-card">
            <h2>My Appointments</h2>
            
            <div class="email-filter">
                <form method="GET" action="bookingHistory.jsp" style="display: inline-flex;">
                    <input type="email" name="email" placeholder="Enter your email to view appointments" required>
                    <button type="submit">Search</button>
                </form>
            </div>
            
            <%
                String patientEmail = request.getParameter("email");
                
                if (patientEmail != null && !patientEmail.isEmpty()) {
                    AppointmentDAO appointmentDAO = new AppointmentDAO();
                    List<Appointment> appointments = appointmentDAO.getAppointmentsByPatientEmail(patientEmail);
                    
                    if (appointments != null && !appointments.isEmpty()) {
            %>
                <table>
                    <thead>
                        <tr>
                            <th>Booking Reference</th>
                            <th>Patient Name</th>
                            <th>Appointment Date</th>
                            <th>Status</th>
                            <th>Notes</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            for (Appointment apt : appointments) {
                        %>
                        <tr>
                            <td><strong><%= apt.getBookingReference() %></strong></td>
                            <td><%= apt.getPatientName() %></td>
                            <td><%= apt.getAppointmentDate() %></td>
                            <td>
                                <span class="badge <%= "CONFIRMED".equals(apt.getStatus()) ? "badge-confirmed" : "badge-cancelled" %>">
                                    <%= apt.getStatus() %>
                                </span>
                            </td>
                            <td><%= apt.getNotes() != null ? apt.getNotes() : "No notes" %></td>
                        </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
            <%
                    } else {
            %>
                <div class="no-data">
                    <p>No appointments found for this email address.</p>
                </div>
            <%
                    }
                } else {
            %>
                <div class="no-data">
                    <p>Enter your email address to view your appointments.</p>
                </div>
            <%
                }
            %>
        </div>
    </div>
    
    <footer>
        <p>&copy; 2024 Smart Clinic. All rights reserved.</p>
    </footer>
</body>
</html>
