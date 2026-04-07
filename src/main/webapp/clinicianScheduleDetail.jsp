<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.clinic.dao.ClinicianScheduleDAO, com.clinic.dao.ClinicianDAO" %>
<%@ page import="com.clinic.model.ClinicianSchedule, com.clinic.model.Clinician" %>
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
    
    int clinicianId = Integer.parseInt(request.getParameter("id") != null ? request.getParameter("id") : "0");
    
    // Handle form submission
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String dayOfWeek = request.getParameter("dayOfWeek");
        String startTime = request.getParameter("startTime");
        String endTime = request.getParameter("endTime");
        String isWorking = request.getParameter("isWorking");
        
        ClinicianSchedule schedule = new ClinicianSchedule();
        schedule.setClinicianId(clinicianId);
        schedule.setDayOfWeek(dayOfWeek);
        schedule.setStartTime(startTime);
        schedule.setEndTime(endTime);
        schedule.setWorking("on".equals(isWorking));
        
        ClinicianScheduleDAO dao = new ClinicianScheduleDAO();
        ClinicianSchedule existing = dao.getScheduleByClinicianAndDay(clinicianId, dayOfWeek);
        
        boolean success = false;
        if (existing != null) {
            schedule.setScheduleId(existing.getScheduleId());
            success = dao.updateSchedule(schedule);
        } else {
            success = dao.addSchedule(schedule);
        }
        
        if (success) {
            response.sendRedirect("clinicianScheduleDetail.jsp?id=" + clinicianId + "&success=Schedule updated");
            return;
        }
    }
    
    ClinicianDAO clinicianDAO = new ClinicianDAO();
    Clinician clinician = clinicianDAO.getClinicianById(clinicianId);
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Schedule - <%= clinician != null ? clinician.getName() : "" %></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background: #f4f6f9; }
        .container { margin-top: 20px; }
        .card { border-radius: 12px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
    </style>
</head>
<body>
<div class="container">
    <div class="card p-4">
        <h2>Schedule for <%= clinician != null ? clinician.getName() : "" %></h2>
        
        <%
            String success = request.getParameter("success");
            if (success != null) {
        %>
        <div class="alert alert-success"><%= success %></div>
        <% } %>
        
        <%
            ClinicianScheduleDAO scheduleDAO = new ClinicianScheduleDAO();
            List<ClinicianSchedule> schedules = scheduleDAO.getSchedulesByClinicianId(clinicianId);
            String[] days = {"MONDAY", "TUESDAY", "WEDNESDAY", "THURSDAY", "FRIDAY", "SATURDAY", "SUNDAY"};
        %>
        
        <div class="row">
            <%
                for (String day : days) {
                    ClinicianSchedule schedule = null;
                    for (ClinicianSchedule s : schedules) {
                        if (s.getDayOfWeek().equals(day)) {
                            schedule = s;
                            break;
                        }
                    }
            %>
            <div class="col-md-6 mb-4">
                <form method="POST" action="clinicianScheduleDetail.jsp?id=<%= clinicianId %>">
                    <div class="card p-3">
                        <h5><%= day %></h5>
                        <div class="mb-3 form-check">
                            <input type="checkbox" name="isWorking" class="form-check-input" value="on" 
                                   <%= schedule != null && schedule.isWorking() ? "checked" : "" %>>
                            <label class="form-check-label">Working</label>
                        </div>
                        
                        <input type="hidden" name="dayOfWeek" value="<%= day %>">
                        
                        <div class="mb-3">
                            <label class="form-label">Start Time</label>
                            <input type="time" name="startTime" class="form-control" 
                                   value="<%= schedule != null ? schedule.getStartTime() : "09:00" %>" required>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label">End Time</label>
                            <input type="time" name="endTime" class="form-control" 
                                   value="<%= schedule != null ? schedule.getEndTime() : "17:00" %>" required>
                        </div>
                        
                        <button type="submit" class="btn btn-primary w-100">Save</button>
                    </div>
                </form>
            </div>
            <% } %>
        </div>
        
        <a href="manageClinicianSchedule.jsp" class="btn btn-secondary mt-3">← Back</a>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
