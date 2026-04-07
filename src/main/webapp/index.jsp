<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>SmartClini System</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background-color: #f4f6f9;
        }
        .hero {
            background: linear-gradient(to right, #007bff, #00c6ff);
            color: white;
            padding: 50px;
            text-align: center;
        }
        .card {
            border-radius: 12px;
            transition: 0.3s;
        }
        .card:hover {
            transform: scale(1.05);
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-dark bg-dark">
    <div class="container-fluid">
        <span class="navbar-brand mb-0 h1">SmartClini</span>
    </div>
</nav>

<!-- Hero -->
<div class="hero">
    <h1>Smart Clinic Appointment System</h1>
    <p>Manage Patients, Services & Appointments Easily</p>
</div>

<!-- Main Options -->
<div class="container mt-5">
    <div class="row text-center g-4">

        <!-- Patient Section -->
        <div class="col-md-4">
            <div class="card p-4 shadow">
                <h4>Book Appointment</h4>
                <p>Schedule a new appointment</p>
                <a href="bookAppointment.jsp" class="btn btn-primary">Go</a>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card p-4 shadow">
                <h4>Booking History</h4>
                <p>View your past appointments</p>
                <a href="bookingHistory.jsp" class="btn btn-success">View</a>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card p-4 shadow">
                <h4>Patient Dashboard</h4>
                <p>Go to patient home page</p>
                <a href="patientHome.jsp" class="btn btn-info">Open</a>
            </div>
        </div>

        <!-- Admin Section -->
        <div class="col-md-3">
            <div class="card p-3 shadow">
                <h5>Admin Dashboard</h5>
                <a href="adminDashboard.jsp" class="btn btn-dark">Open</a>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card p-3 shadow">
                <h5>Add Service</h5>
                <a href="adminAddService.jsp" class="btn btn-primary">Add</a>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card p-3 shadow">
                <h5>Delete Service</h5>
                <a href="adminDeleteService.jsp" class="btn btn-danger">Delete</a>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card p-3 shadow">
                <h5>Generate Report</h5>
                <a href="adminGenerateReport.jsp" class="btn btn-warning">Report</a>
            </div>
        </div>

    </div>
</div>

<!-- Footer -->
<footer class="bg-dark text-white text-center mt-5 p-3">
    <p>&copy; 2026 SmartClini | All Rights Reserved</p>
</footer>

</body>
</html>