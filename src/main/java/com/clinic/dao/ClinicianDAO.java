package com.clinic.dao;

import com.clinic.model.Clinician;
import com.clinic.util.DBConnection;
import java.sql.*;
import java.util.*;

/**
 * DAO for Clinician management
 */
public class ClinicianDAO {
    
    // Add new clinician
    public boolean addClinician(Clinician clinician) {
        String query = "INSERT INTO clinicians (name, specialization, email, phone, qualifications, is_active) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setString(1, clinician.getName());
            stmt.setString(2, clinician.getSpecialization());
            stmt.setString(3, clinician.getEmail());
            stmt.setString(4, clinician.getPhone());
            stmt.setString(5, clinician.getQualifications());
            stmt.setBoolean(6, clinician.isActive());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Get all clinicians
    public List<Clinician> getAllClinicians() {
        List<Clinician> clinicians = new ArrayList<>();
        String query = "SELECT * FROM clinicians WHERE is_active = true";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            while (rs.next()) {
                clinicians.add(mapResultSetToClinician(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return clinicians;
    }
    
    // Get clinician by ID
    public Clinician getClinicianById(int clinicianId) {
        String query = "SELECT * FROM clinicians WHERE clinician_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setInt(1, clinicianId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToClinician(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    // Get clinicians by specialization
    public List<Clinician> getCliniciansBySpecialization(String specialization) {
        List<Clinician> clinicians = new ArrayList<>();
        String query = "SELECT * FROM clinicians WHERE specialization = ? AND is_active = true";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setString(1, specialization);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    clinicians.add(mapResultSetToClinician(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return clinicians;
    }
    
    // Update clinician
    public boolean updateClinician(Clinician clinician) {
        String query = "UPDATE clinicians SET name = ?, specialization = ?, email = ?, phone = ?, qualifications = ?, is_active = ? WHERE clinician_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setString(1, clinician.getName());
            stmt.setString(2, clinician.getSpecialization());
            stmt.setString(3, clinician.getEmail());
            stmt.setString(4, clinician.getPhone());
            stmt.setString(5, clinician.getQualifications());
            stmt.setBoolean(6, clinician.isActive());
            stmt.setInt(7, clinician.getClinicianId());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Delete/deactivate clinician
    public boolean deactivateClinician(int clinicianId) {
        String query = "UPDATE clinicians SET is_active = false WHERE clinician_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setInt(1, clinicianId);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    private Clinician mapResultSetToClinician(ResultSet rs) throws SQLException {
        return new Clinician(
            rs.getInt("clinician_id"),
            rs.getString("name"),
            rs.getString("specialization"),
            rs.getString("email"),
            rs.getString("phone"),
            rs.getString("qualifications"),
            rs.getBoolean("is_active")
        );
    }
}
