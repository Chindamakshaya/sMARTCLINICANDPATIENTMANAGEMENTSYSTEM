<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.clinic.dao.ServiceDAO" %>
<%@ page import="com.clinic.model.Service" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html>
<head>
    <title>Smart Clinic - Services</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f5f5f5; color: #333; }
        header { background: #2c3e50; color: white; padding: 20px 0; box-shadow: 0 2px 4px rgba(0,0,0,0.1); }
        header h1 { margin: 0; padding: 0 20px; }
        nav { background: #34495e; padding: 10px 20px; }
        nav a { color: white; margin-right: 20px; text-decoration: none; font-weight: 500; }
        nav a:hover { color: #3498db; }
        .container { max-width: 1200px; margin: 20px auto; padding: 0 20px; }
        .search-bar { background: white; padding: 20px; border-radius: 8px; margin-bottom: 20px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); }
        .search-bar input, .search-bar select, .search-bar button { padding: 10px; margin-right: 10px; border: 1px solid #ddd; border-radius: 4px; font-size: 14px; }
        .search-bar button { background: #3498db; color: white; cursor: pointer; border: none; font-weight: bold; }
        .search-bar button:hover { background: #2980b9; }
        .services-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(300px, 1fr)); gap: 20px; }
        .service-card { background: white; border-radius: 8px; padding: 20px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); transition: transform 0.3s; }
        .service-card:hover { transform: translateY(-5px); box-shadow: 0 4px 12px rgba(0,0,0,0.15); }
        .service-card h3 { color: #2c3e50; margin-bottom: 8px; }
        .service-card .dept { background: #3498db; color: white; display: inline-block; padding: 4px 8px; border-radius: 4px; font-size: 12px; margin-bottom: 8px; }
        .service-card .price { font-size: 18px; font-weight: bold; color: #27ae60; margin: 10px 0; }
        .service-card .details { font-size: 14px; color: #666; margin: 10px 0; }
        .service-card button { background: #27ae60; color: white; padding: 10px 15px; border: none; border-radius: 4px; cursor: pointer; font-weight: bold; width: 100%; }
        .service-card button:hover { background: #229954; }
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
        <a href="bookAppointment.jsp">Book New</a>
        <a href="cancelAppointment.jsp">Cancel Appointment</a>
    </nav>
    
    <div class="container">
        <div class="search-bar">
            <h2>Search Services</h2>
            <form method="GET" action="patientHome.jsp">
                <input type="text" name="search" placeholder="Service name...">
                <select name="department">
                    <option value="">All Departments</option>
                    <option value="GP">GP</option>
                    <option value="Dental">Dental</option>
                    <option value="Physio">Physio</option>
                    <option value="Cardiology">Cardiology</option>
                </select>
                <button type="submit">Search</button>
            </form>
        </div>
        
        <div class="services-grid">
            <%
                ServiceDAO serviceDAO = new ServiceDAO();
                List<Service> services;
                String searchTerm = request.getParameter("search");
                String department = request.getParameter("department");
                
                if (department != null && !department.isEmpty()) {
                    services = serviceDAO.getServicesByDepartment(department);
                } else {
                    services = serviceDAO.getAllServices();
                }
                
                // Filter by search term if provided
                if (searchTerm != null && !searchTerm.isEmpty()) {
                    String lowerSearch = searchTerm.toLowerCase();
                    services.removeIf(s -> !s.getServiceName().toLowerCase().contains(lowerSearch));
                }
                
                for (Service service : services) {
            %>
                <div class="service-card">
                    <h3><%= service.getServiceName() %></h3>
                    <span class="dept"><%= service.getDepartment() %></span>
                    <p class="details"><strong>Clinician:</strong> <%= service.getClinician() %></p>
                    <p class="details"><strong>Duration:</strong> <%= service.getDuration() %> minutes</p>
                    <p><%= service.getDescription() %></p>
                    <p class="price">$<%= String.format("%.2f", service.getPrice()) %></p>
                    <form action="bookAppointment.jsp" method="GET">
                        <input type="hidden" name="serviceId" value="<%= service.getServiceId() %>">
                        <button type="submit">Book Appointment</button>
                    </form>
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
