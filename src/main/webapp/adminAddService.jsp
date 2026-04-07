<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.clinic.dao.ServiceDAO"%>
<%@ page import="com.clinic.model.Service"%>

<%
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
    
    // Handle form submission (POST request)
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String serviceName = request.getParameter("serviceName");
        String department = request.getParameter("department");
        String description = request.getParameter("description");
        String clinician = request.getParameter("clinician");
        String priceStr = request.getParameter("price");
        String durationStr = request.getParameter("duration");
        
        try {
            if (serviceName != null && !serviceName.isEmpty()) {
                Service service = new Service();
                service.setServiceName(serviceName);
                service.setDepartment(department);
                service.setDescription(description);
                service.setClinician(clinician);
                service.setPrice(Double.parseDouble(priceStr));
                service.setDuration(Integer.parseInt(durationStr));
                
                ServiceDAO serviceDAO = new ServiceDAO();
                if (serviceDAO.addService(service)) {
                    response.sendRedirect("adminDashboard.jsp?success=Service added successfully");
                } else {
                    response.sendRedirect("adminDashboard.jsp?error=Failed to add service");
                }
            }
        } catch (Exception e) {
            response.sendRedirect("adminDashboard.jsp?error=" + e.getMessage());
        }
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Service</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: #f4f6f9;
        }
        .card {
            border-radius: 12px;
        }
    </style>
</head>

<body>

<div class="container mt-5">
    <div class="card shadow p-4 col-md-6 mx-auto">

        <h3 class="text-center mb-4">➕ Add New Service</h3>

        <form action="adminAddService.jsp" method="post">

            <div class="mb-3">
                <label class="form-label">Service Name</label>
                <input type="text" name="serviceName" class="form-control" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Department</label>
                <select name="department" class="form-select">
                    <option>GP</option>
                    <option>Dental</option>
                    <option>Physio</option>
                    <option>Cardiology</option>
                </select>
            </div>

            <div class="mb-3">
                <label class="form-label">Description</label>
                <textarea name="description" class="form-control"></textarea>
            </div>

            <div class="mb-3">
                <label class="form-label">Clinician</label>
                <input type="text" name="clinician" class="form-control">
            </div>

            <div class="mb-3">
                <label class="form-label">Price ($)</label>
                <input type="number" step="0.01" name="price" class="form-control" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Duration (minutes)</label>
                <input type="number" name="duration" class="form-control" required>
            </div>

            <button type="submit" class="btn btn-success w-100">Add Service</button>
        </form>

        <div class="text-center mt-3">
            <a href="adminDashboard.jsp" class="btn btn-secondary">⬅ Back to Dashboard</a>
        </div>

    </div>
</div>

</body>
</html>