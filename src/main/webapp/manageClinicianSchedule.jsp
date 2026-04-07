<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.clinic.dao.ClinicianDAO" %>
<%@ page import="com.clinic.model.Clinician" %>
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
    
    // Handle form submission
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String action = request.getParameter("action");
        
        if ("add".equals(action)) {
            String name = request.getParameter("name");
            String specialization = request.getParameter("specialization");
            String email = request.getParameter("email");
            String phone = request.getParameter("phone");
            String qualifications = request.getParameter("qualifications");
            
            Clinician clinician = new Clinician();
            clinician.setName(name);
            clinician.setSpecialization(specialization);
            clinician.setEmail(email);
            clinician.setPhone(phone);
            clinician.setQualifications(qualifications);
            clinician.setActive(true);
            
            ClinicianDAO dao = new ClinicianDAO();
            if (dao.addClinician(clinician)) {
                response.sendRedirect("manageClinicianSchedule.jsp?success=Clinician added successfully");
                return;
            }
        } else if ("deactivate".equals(action)) {
            int clinicianId = Integer.parseInt(request.getParameter("clinicianId"));
            ClinicianDAO dao = new ClinicianDAO();
            if (dao.deactivateClinician(clinicianId)) {
                response.sendRedirect("manageClinicianSchedule.jsp?success=Clinician deactivated");
                return;
            }
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Clinicians - Smart Clinic</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background: #f4f6f9; }
        .container { margin-top: 20px; }
        .card { border-radius: 12px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        .table-card { padding: 30px; }
        .btn-add { background: #27ae60; color: white; margin-bottom: 20px; }
        .btn-deactivate { background: #e74c3c; }
    </style>
</head>
<body>
<div class="container">
    <div class="card table-card">
        <h2 class="mb-4">Manage Clinicians</h2>
        
        <%
            String success = request.getParameter("success");
            if (success != null) {
        %>
        <div class="alert alert-success"><%= success %></div>
        <% } %>
        
        <button class="btn btn-add" data-bs-toggle="modal" data-bs-target="#addClinicianModal">+ Add New Clinician</button>
        
        <table class="table table-striped">
            <thead class="table-dark">
                <tr>
                    <th>Name</th>
                    <th>Specialization</th>
                    <th>Email</th>
                    <th>Phone</th>
                    <th>Qualifications</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <%
                    ClinicianDAO dao = new ClinicianDAO();
                    List<Clinician> clinicians = dao.getAllClinicians();
                    for (Clinician c : clinicians) {
                %>
                <tr>
                    <td><%= c.getName() %></td>
                    <td><%= c.getSpecialization() %></td>
                    <td><%= c.getEmail() %></td>
                    <td><%= c.getPhone() %></td>
                    <td><%= c.getQualifications() %></td>
                    <td>
                        <a href="clinicianScheduleDetail.jsp?id=<%= c.getClinicianId() %>" class="btn btn-sm btn-primary">Manage Schedule</a>
                        <form action="manageClinicianSchedule.jsp" method="POST" style="display:inline;">
                            <input type="hidden" name="action" value="deactivate">
                            <input type="hidden" name="clinicianId" value="<%= c.getClinicianId() %>">
                            <button type="submit" class="btn btn-sm btn-deactivate">Deactivate</button>
                        </form>
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
        
        <a href="adminDashboard.jsp" class="btn btn-secondary mt-3">← Back to Dashboard</a>
    </div>
</div>

<!-- Add Clinician Modal -->
<div class="modal fade" id="addClinicianModal">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Add New Clinician</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form method="POST" action="manageClinicianSchedule.jsp">
                <div class="modal-body">
                    <input type="hidden" name="action" value="add">
                    
                    <div class="mb-3">
                        <label class="form-label">Name</label>
                        <input type="text" name="name" class="form-control" required>
                    </div>
                    
                    <div class="mb-3">
                        <label class="form-label">Specialization</label>
                        <select name="specialization" class="form-select" required>
                            <option>GP</option>
                            <option>Dental</option>
                            <option>Physio</option>
                            <option>Cardiology</option>
                        </select>
                    </div>
                    
                    <div class="mb-3">
                        <label class="form-label">Email</label>
                        <input type="email" name="email" class="form-control" required>
                    </div>
                    
                    <div class="mb-3">
                        <label class="form-label">Phone</label>
                        <input type="tel" name="phone" class="form-control" required>
                    </div>
                    
                    <div class="mb-3">
                        <label class="form-label">Qualifications</label>
                        <textarea name="qualifications" class="form-control" required></textarea>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-success">Add Clinician</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
