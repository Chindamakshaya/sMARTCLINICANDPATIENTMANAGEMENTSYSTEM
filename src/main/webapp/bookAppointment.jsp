<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.clinic.dao.ServiceDAO" %>
<%@ page import="com.clinic.model.Service" %>

<!DOCTYPE html>
<html>
<head>
    <title>Book Appointment - Smart Clinic</title>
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
        .form-card { background: white; border-radius: 8px; padding: 30px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        .form-card h2 { color: #2c3e50; margin-bottom: 20px; }
        .form-group { margin-bottom: 20px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; color: #2c3e50; }
        input, select, textarea { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; font-size: 14px; }
        input:focus, select:focus, textarea:focus { outline: none; border-color: #3498db; background: #ecf0f1; }
        textarea { resize: vertical; min-height: 80px; }
        .submit-btn { background: #27ae60; color: white; padding: 12px; border: none; border-radius: 4px; cursor: pointer; font-weight: bold; width: 100%; font-size: 16px; }
        .submit-btn:hover { background: #229954; }
        .error { color: #e74c3c; margin-top: 10px; padding: 10px; background: #fadbd8; border-radius: 4px; }
        .success { color: #27ae60; margin-top: 10px; padding: 10px; background: #d5f4e6; border-radius: 4px; }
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
        <div class="form-card">
            <h2>Book an Appointment</h2>
            
            <%
                String successMessage = request.getParameter("success");
                String errorMessage = request.getParameter("error");
                
                if (successMessage != null) {
            %>
                <div class="success"><strong>Success!</strong> <%= successMessage %></div>
            <%
                }
                if (errorMessage != null) {
            %>
                <div class="error"><strong>Error!</strong> <%= errorMessage %></div>
            <%
                }
            %>
            
            <form method="POST" action="bookAppointmentProcess.jsp">
                <div class="form-group">
                    <label for="service">Select Service:</label>
                    <select id="service" name="serviceId" required>
                        <option value="">-- Choose a Service --</option>
                        <%
                            ServiceDAO serviceDAO = new ServiceDAO();
                            String serviceIdParam = request.getParameter("serviceId");
                            
                            for (Service service : serviceDAO.getAllServices()) {
                                String selected = (serviceIdParam != null && serviceIdParam.equals(String.valueOf(service.getServiceId()))) ? "selected" : "";
                        %>
                            <option value="<%= service.getServiceId() %>" <%= selected %>>
                                <%= service.getServiceName() %> - <%= service.getDepartment() %> ($<%= String.format("%.2f", service.getPrice()) %>)
                            </option>
                        <%
                            }
                        %>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="patientName">Full Name:</label>
                    <input type="text" id="patientName" name="patientName" required>
                </div>
                
                <div class="form-group">
                    <label for="patientEmail">Email:</label>
                    <input type="email" id="patientEmail" name="patientEmail" required>
                </div>
                
                <div class="form-group">
                    <label for="patientPhone">Phone Number:</label>
                    <input type="tel" id="patientPhone" name="patientPhone" required>
                </div>
                
                <div class="form-group">
                    <label for="appointmentDate">Preferred Date & Time:</label>
                    <input type="datetime-local" id="appointmentDate" name="appointmentDate" required>
                </div>
                
                <div class="form-group">
                    <label for="notes">Additional Notes:</label>
                    <textarea id="notes" name="notes" placeholder="Any special requirements or medical history..."></textarea>
                </div>
                
                <button type="submit" class="submit-btn">Confirm Booking</button>
            </form>
        </div>
    </div>
    
    <footer>
        <p>&copy; 2024 Smart Clinic. All rights reserved.</p>
    </footer>
</body>
</html>
