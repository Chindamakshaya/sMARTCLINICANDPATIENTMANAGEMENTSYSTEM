<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.clinic.dao.AppointmentDAO" %>
<%@ page import="com.clinic.model.Appointment" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Cancel Appointment - Smart Clinic</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background: #f4f6f9; }
        .container { margin-top: 30px; max-width: 600px; }
    </style>
</head>
<body>
<div class="container">
    <div class="card p-4">
        <h2>Cancel Appointment</h2>
        
        <%
            String action = request.getParameter("action");
            String bookingRef = request.getParameter("bookingRef");
            
            if ("confirm".equals(action) && bookingRef != null) {
                AppointmentDAO dao = new AppointmentDAO();
                Appointment apt = dao.getAppointmentByReference(bookingRef);
                
                if (apt != null && apt.getAppointmentId() > 0) {
                    if (dao.cancelAppointment(apt.getAppointmentId())) {
        %>
        <div class="alert alert-success">
            <h4>✓ Appointment Cancelled Successfully</h4>
            <p>Your appointment with reference <strong><%= bookingRef %></strong> has been cancelled.</p>
            <p>You will receive a cancellation confirmation email at <%= apt.getPatientEmail() %></p>
        </div>
        <%
                    }
                }
            }
        %>
        
        <form method="GET" action="cancelAppointment.jsp">
            <input type="hidden" name="action" value="confirm">
            
            <div class="mb-3">
                <label class="form-label">Enter Your Booking Reference</label>
                <input type="text" name="bookingRef" class="form-control" placeholder="e.g., BK1234567890" required>
            </div>
            
            <div class="alert alert-info">
                <strong>Note:</strong> You can find your booking reference in the confirmation email sent to you after booking.
            </div>
            
            <button type="submit" class="btn btn-danger w-100">Cancel Appointment</button>
        </form>
        
        <hr>
        
        <h5>Or Search by Email:</h5>
        <form method="GET" action="cancelAppointment.jsp">
            <div class="mb-3">
                <label class="form-label">Enter Your Email Address</label>
                <input type="email" name="email" class="form-control" placeholder="your-email@example.com" required>
            </div>
            <button type="submit" class="btn btn-primary w-100">View My Appointments</button>
        </form>
        
        <%
            String email = request.getParameter("email");
            if (email != null && !email.isEmpty()) {
                AppointmentDAO dao = new AppointmentDAO();
                List<Appointment> aptList = dao.getAppointmentsByPatientEmail(email);
                
                if (aptList != null && !aptList.isEmpty()) {
        %>
        <hr>
        <h5>Your Appointments:</h5>
        <table class="table table-sm">
            <thead>
                <tr>
                    <th>Reference</th>
                    <th>Service</th>
                    <th>Date/Time</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <%
                    for (Appointment apt : aptList) {
                        if ("CONFIRMED".equals(apt.getStatus())) {
                %>
                <tr>
                    <td><%= apt.getBookingReference() %></td>
                    <td>Service ID: <%= apt.getServiceId() %></td>
                    <td><%= apt.getAppointmentDate() %></td>
                    <td>
                        <span class="badge bg-<%= "CONFIRMED".equals(apt.getStatus()) ? "success" : "danger" %>">
                            <%= apt.getStatus() %>
                        </span>
                    </td>
                    <td>
                        <a href="cancelAppointment.jsp?action=confirm&bookingRef=<%= apt.getBookingReference() %>" 
                           class="btn btn-sm btn-danger"
                           onclick="return confirm('Are you sure?')">Cancel</a>
                    </td>
                </tr>
                <% }} %>
            </tbody>
        </table>
        <% } } %>
        
        <a href="patientHome.jsp" class="btn btn-secondary mt-3">← Back to Home</a>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
