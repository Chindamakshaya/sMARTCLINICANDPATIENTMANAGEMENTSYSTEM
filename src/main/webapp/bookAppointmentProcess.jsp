<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.clinic.dao.AppointmentDAO" %>
<%@ page import="com.clinic.model.Appointment" %>
<%@ page import="java.sql.Timestamp" %>
<%@ page import="java.time.LocalDateTime" %>
<%@ page import="java.time.format.DateTimeFormatter" %>

<!DOCTYPE html>
<html>
<head>
    <title>Booking Confirmation - Smart Clinic</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f5f5f5; color: #333; }
        header { background: #2c3e50; color: white; padding: 20px 0; }
        nav { background: #34495e; padding: 10px 20px; }
        nav a { color: white; margin-right: 20px; text-decoration: none; }
        nav a:hover { color: #3498db; }
        .container { max-width: 600px; margin: 30px auto; padding: 0 20px; }
        .confirmation-card { background: white; border-radius: 8px; padding: 30px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); text-align: center; }
        .success-icon { font-size: 48px; margin-bottom: 20px; }
        .confirmation-card h2 { color: #27ae60; margin-bottom: 20px; }
        .booking-ref { background: #ecf0f1; padding: 15px; border-radius: 4px; margin: 20px 0; font-family: monospace; font-size: 18px; }
        .details { text-align: left; margin-top: 20px; padding: 15px; background: #f9f9f9; border-radius: 4px; }
        .details p { margin: 8px 0; }
        .details strong { color: #2c3e50; }
        .action-buttons { margin-top: 20px; }
        .action-buttons a, .action-buttons button { display: inline-block; margin: 5px; padding: 10px 20px; background: #3498db; color: white; text-decoration: none; border: none; border-radius: 4px; cursor: pointer; font-weight: bold; }
        .action-buttons a:hover, .action-buttons button:hover { background: #2980b9; }
        .error-card { background: white; border-radius: 8px; padding: 30px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        .error-card h2 { color: #e74c3c; }
        .error-card p { color: #c0392b; margin-top: 10px; }
        footer { background: #2c3e50; color: white; text-align: center; padding: 15px; margin-top: 40px; }
    </style>
</head>
<body>
    <header>
        <h1>🏥 Smart Clinic Management System</h1>
    </header>
    
    <nav>
        <a href="patientHome.jsp">Home</a>
        <a href="bookingHistory.jsp">My Appointments</a>
    </nav>
    
    <div class="container">
        <%
            String serviceId = request.getParameter("serviceId");
            String patientName = request.getParameter("patientName");
            String patientEmail = request.getParameter("patientEmail");
            String patientPhone = request.getParameter("patientPhone");
            String appointmentDateStr = request.getParameter("appointmentDate");
            String notes = request.getParameter("notes");
            
            if (serviceId == null || serviceId.isEmpty() || appointmentDateStr == null || appointmentDateStr.isEmpty()) {
        %>
            <div class="error-card">
                <h2>❌ Error</h2>
                <p>Please provide all required information.</p>
                <a href="bookAppointment.jsp">Go Back</a>
            </div>
        <%
            } else {
                try {
                    Appointment appointment = new Appointment();
                    appointment.setServiceId(Integer.parseInt(serviceId));
                    appointment.setPatientName(patientName);
                    appointment.setPatientEmail(patientEmail);
                    appointment.setPatientPhone(patientPhone);
                    appointment.setNotes(notes != null ? notes : "");
                    
                    // Convert datetime-local to Timestamp
                    LocalDateTime localDateTime = LocalDateTime.parse(appointmentDateStr);
                    appointment.setAppointmentDate(Timestamp.valueOf(localDateTime));
                    
                    AppointmentDAO appointmentDAO = new AppointmentDAO();
                    String bookingRef = appointmentDAO.bookAppointment(appointment);
                    
                    if (bookingRef != null) {
        %>
            <div class="confirmation-card">
                <div class="success-icon">✅</div>
                <h2>Appointment Booked Successfully!</h2>
                <p>Your appointment has been confirmed. Please save your booking reference for future reference.</p>
                
                <div class="booking-ref"><%= bookingRef %></div>
                
                <div class="details">
                    <p><strong>Patient Name:</strong> <%= patientName %></p>
                    <p><strong>Email:</strong> <%= patientEmail %></p>
                    <p><strong>Phone:</strong> <%= patientPhone %></p>
                    <p><strong>Appointment Date:</strong> <%= localDateTime.format(DateTimeFormatter.ofPattern("dd-MMM-yyyy HH:mm")) %></p>
                    <p><strong>Status:</strong> CONFIRMED</p>
                </div>
                
                <div class="action-buttons">
                    <a href="bookingHistory.jsp">View My Appointments</a>
                    <a href="patientHome.jsp">Browse More Services</a>
                </div>
            </div>
        <%
                    } else {
        %>
            <div class="error-card">
                <h2>❌ Booking Failed</h2>
                <p>Failed to book appointment. Please try again later.</p>
                <a href="bookAppointment.jsp">Go Back</a>
            </div>
        <%
                    }
                } catch (Exception e) {
        %>
            <div class="error-card">
                <h2>❌ Error</h2>
                <p><%= e.getMessage() %></p>
                <a href="bookAppointment.jsp">Go Back</a>
            </div>
        <%
                }
            }
        %>
    </div>
    
    <footer>
        <p>&copy; 2024 Smart Clinic. All rights reserved.</p>
    </footer>
</body>
</html>
