package com.clinic.dao;

import com.clinic.model.Service;
import com.clinic.util.DBConnection;
import java.sql.*;
import java.util.*;

public class ServiceDAO {
    
    // Add new service
    public boolean addService(Service service) {
        String query = "INSERT INTO services (service_name, department, description, price, duration, clinician) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setString(1, service.getServiceName());
            stmt.setString(2, service.getDepartment());
            stmt.setString(3, service.getDescription());
            stmt.setDouble(4, service.getPrice());
            stmt.setInt(5, service.getDuration());
            stmt.setString(6, service.getClinician());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Get all services
    public List<Service> getAllServices() {
        List<Service> services = new ArrayList<>();
        String query = "SELECT * FROM services";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            while (rs.next()) {
                services.add(new Service(
                    rs.getInt("service_id"),
                    rs.getString("service_name"),
                    rs.getString("department"),
                    rs.getString("description"),
                    rs.getDouble("price"),
                    rs.getInt("duration"),
                    rs.getString("clinician")
                ));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return services;
    }
    
    // Get service by ID
    public Service getServiceById(int serviceId) {
        String query = "SELECT * FROM services WHERE service_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setInt(1, serviceId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return new Service(
                        rs.getInt("service_id"),
                        rs.getString("service_name"),
                        rs.getString("department"),
                        rs.getString("description"),
                        rs.getDouble("price"),
                        rs.getInt("duration"),
                        rs.getString("clinician")
                    );
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    // Get services by department
    public List<Service> getServicesByDepartment(String department) {
        List<Service> services = new ArrayList<>();
        String query = "SELECT * FROM services WHERE department = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setString(1, department);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    services.add(new Service(
                        rs.getInt("service_id"),
                        rs.getString("service_name"),
                        rs.getString("department"),
                        rs.getString("description"),
                        rs.getDouble("price"),
                        rs.getInt("duration"),
                        rs.getString("clinician")
                    ));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return services;
    }
    
    // Update service
    public boolean updateService(Service service) {
        String query = "UPDATE services SET service_name = ?, department = ?, description = ?, price = ?, duration = ?, clinician = ? WHERE service_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setString(1, service.getServiceName());
            stmt.setString(2, service.getDepartment());
            stmt.setString(3, service.getDescription());
            stmt.setDouble(4, service.getPrice());
            stmt.setInt(5, service.getDuration());
            stmt.setString(6, service.getClinician());
            stmt.setInt(7, service.getServiceId());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Delete service
    public boolean deleteService(int serviceId) {
        String query = "DELETE FROM services WHERE service_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setInt(1, serviceId);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}