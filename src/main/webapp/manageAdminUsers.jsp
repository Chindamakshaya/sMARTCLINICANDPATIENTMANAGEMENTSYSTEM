<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.clinic.dao.AdminUserDAO" %>
<%@ page import="com.clinic.model.AdminUser" %>
<%@ page import="java.util.List" %>
<%@ page import="java.security.MessageDigest" %>
<%@ page import="java.util.Base64" %>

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
            String username = request.getParameter("username");
            String password = request.getParameter("password");
            String email = request.getParameter("email");
            String role = request.getParameter("role");
            
            // Hash password
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] messageDigest = md.digest(password.getBytes());
            String passwordHash = Base64.getEncoder().encodeToString(messageDigest);
            
            AdminUser user = new AdminUser();
            user.setUsername(username);
            user.setPasswordHash(passwordHash);
            user.setEmail(email);
            user.setRole(role);
            user.setActive(true);
            user.setCreatedDate(System.currentTimeMillis());
            user.setLastLoginDate(0);
            
            AdminUserDAO dao = new AdminUserDAO();
            if (dao.addAdminUser(user)) {
                response.sendRedirect("manageAdminUsers.jsp?success=Admin user added successfully");
                return;
            }
        } else if ("deactivate".equals(action)) {
            int userId = Integer.parseInt(request.getParameter("userId"));
            AdminUserDAO dao = new AdminUserDAO();
            if (dao.deactivateAdminUser(userId)) {
                response.sendRedirect("manageAdminUsers.jsp?success=Admin user deactivated");
                return;
            }
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Admin Users - Smart Clinic</title>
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
        <h2 class="mb-4">Manage Admin Users</h2>
        
        <%
            String success = request.getParameter("success");
            if (success != null) {
        %>
        <div class="alert alert-success"><%= success %></div>
        <% } %>
        
        <button class="btn btn-success mb-3" data-bs-toggle="modal" data-bs-target="#addUserModal">+ Add New Admin User</button>
        
        <table class="table table-striped">
            <thead class="table-dark">
                <tr>
                    <th>Username</th>
                    <th>Email</th>
                    <th>Role</th>
                    <th>Created Date</th>
                    <th>Last Login</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <%
                    AdminUserDAO dao = new AdminUserDAO();
                    List<AdminUser> users = dao.getAllAdminUsers();
                    for (AdminUser u : users) {
                %>
                <tr>
                    <td><%= u.getUsername() %></td>
                    <td><%= u.getEmail() %></td>
                    <td>
                        <span class="badge bg-<%= "SUPER_ADMIN".equals(u.getRole()) ? "danger" : "primary" %>">
                            <%= u.getRole() %>
                        </span>
                    </td>
                    <td><%= new java.util.Date(u.getCreatedDate()) %></td>
                    <td><%= u.getLastLoginDate() > 0 ? new java.util.Date(u.getLastLoginDate()) : "Never" %></td>
                    <td>
                        <% if (!"SUPER_ADMIN".equals(u.getRole())) { %>
                        <form action="manageAdminUsers.jsp" method="POST" style="display:inline;">
                            <input type="hidden" name="action" value="deactivate">
                            <input type="hidden" name="userId" value="<%= u.getUserId() %>">
                            <button type="submit" class="btn btn-sm btn-danger">Deactivate</button>
                        </form>
                        <% } %>
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
        
        <a href="adminDashboard.jsp" class="btn btn-secondary mt-3">← Back to Dashboard</a>
    </div>
</div>

<!-- Add Admin User Modal -->
<div class="modal fade" id="addUserModal">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Add New Admin User</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form method="POST" action="manageAdminUsers.jsp">
                <div class="modal-body">
                    <input type="hidden" name="action" value="add">
                    
                    <div class="mb-3">
                        <label class="form-label">Username</label>
                        <input type="text" name="username" class="form-control" required>
                    </div>
                    
                    <div class="mb-3">
                        <label class="form-label">Password</label>
                        <input type="password" name="password" class="form-control" required>
                    </div>
                    
                    <div class="mb-3">
                        <label class="form-label">Email</label>
                        <input type="email" name="email" class="form-control" required>
                    </div>
                    
                    <div class="mb-3">
                        <label class="form-label">Role</label>
                        <select name="role" class="form-select" required>
                            <option value="ADMIN">Admin</option>
                            <option value="SCHEDULER">Scheduler</option>
                        </select>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-success">Add User</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
