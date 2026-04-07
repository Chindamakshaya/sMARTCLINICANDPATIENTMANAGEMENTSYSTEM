<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.clinic.dao.ServiceDAO, com.clinic.dao.AppointmentDAO"%>
<%@ page import="com.clinic.model.Service, com.clinic.model.Appointment"%>
<%@ page import="java.util.List"%>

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
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>

    <style>
        body { font-family: Arial; margin: 0; background: #f5f5f5; }

        header {
            background: #2c3e50;
            color: white;
            padding: 15px;
            display: flex;
            justify-content: space-between;
        }

        nav {
            background: #34495e;
            padding: 10px;
        }

        nav a {
            color: white;
            margin-right: 20px;
            cursor: pointer;
        }

        .container { padding: 20px; }

        .card {
            background: white;
            padding: 20px;
            margin-top: 20px;
            border-radius: 8px;
        }

        table { width: 100%; margin-top: 15px; border-collapse: collapse; }
        th, td { padding: 10px; border-bottom: 1px solid #ddd; }

        .btn {
            padding: 6px 12px;
            background: blue;
            color: white;
            border: none;
            cursor: pointer;
        }

        .btn-danger { background: red; }

        .section { display: none; }
        .section.active { display: block; }
    </style>
</head>

<body>

<header>
    <h2>Admin Dashboard</h2>

    <form action="<%= request.getContextPath() %>/adminAuth" method="POST">
        <input type="hidden" name="action" value="logout">
        <button class="btn">Logout</button>
    </form>
</header>

<nav>
    <a onclick="showSection('services')">Services</a>
    <a onclick="showSection('appointments')">Appointments</a>
    <a onclick="showSection('clinicians')">Clinicians</a>
    <a onclick="showSection('reports')">Reports</a>
    <a onclick="showSection('users')">Admin Users</a>
</nav>

<div class="container">

    <!-- SERVICES -->
    <div id="services" class="section active">
        <div class="card">
            <h3>Services</h3>

            <a href="adminAddService.jsp" class="btn">Add Service</a>

            <table>
                <tr>
                    <th>Name</th>
                    <th>Department</th>
                    <th>Doctor</th>
                    <th>Price</th>
                    <th>Action</th>
                </tr>

                <%
                    ServiceDAO dao = new ServiceDAO();
                    List<Service> list = dao.getAllServices();

                    for(Service s : list){
                %>

                <tr>
                    <td><%= s.getServiceName() %></td>
                    <td><%= s.getDepartment() %></td>
                    <td><%= s.getClinician() %></td>
                    <td><%= s.getPrice() %></td>
                    <td>
                        <form action="adminDeleteService.jsp" method="POST">
                            <input type="hidden" name="serviceId" value="<%= s.getServiceId() %>">
                            <button class="btn btn-danger">Delete</button>
                        </form>
                    </td>
                </tr>

                <% } %>

            </table>
        </div>
    </div>

    <!-- APPOINTMENTS -->
    <div id="appointments" class="section">
        <div class="card">
            <h3>Appointments</h3>

            <table>
                <tr>
                    <th>Ref</th>
                    <th>Patient</th>
                    <th>Date</th>
                    <th>Status</th>
                </tr>

                <%
                    AppointmentDAO adao = new AppointmentDAO();
                    List<Appointment> alist = adao.getAllAppointments();

                    for(Appointment a : alist){
                %>

                <tr>
                    <td><%= a.getBookingReference() %></td>
                    <td><%= a.getPatientName() %></td>
                    <td><%= a.getAppointmentDate() %></td>
                    <td><%= a.getStatus() %></td>
                </tr>

                <% } %>

            </table>
        </div>
    </div>

    <!-- CLINICIANS -->
    <div id="clinicians" class="section">
        <div class="card">
            <h3>Manage Clinicians</h3>
            <a href="manageClinicianSchedule.jsp" class="btn" style="background: #27ae60;">Manage Clinicians & Schedules</a>
        </div>
    </div>

    <!-- REPORT -->
    <div id="reports" class="section">
        <div class="card">
            <h3>Reports</h3>

            <form action="adminGenerateReport.jsp">
                Start: <input type="date" name="startDate" required>
                End: <input type="date" name="endDate" required>
                <button class="btn">Generate</button>
            </form>
        </div>
    </div>

    <!-- ADMIN USERS -->
    <div id="users" class="section">
        <div class="card">
            <h3>Manage Admin Users</h3>
            <a href="manageAdminUsers.jsp" class="btn" style="background: #8e44ad;">Manage Admin Users</a>
        </div>
    </div>

</div>

<script>
    function showSection(id) {
        document.querySelectorAll(".section").forEach(s => s.classList.remove("active"));
        document.getElementById(id).classList.add("active");
    }
</script>

</body>
</html>