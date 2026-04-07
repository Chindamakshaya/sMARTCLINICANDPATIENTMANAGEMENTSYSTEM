package com.clinic.dao;

import com.clinic.model.Appointment;
import com.clinic.util.DBConnection;
import java.sql.*;
import java.util.*;

public class AppointmentDAO {
    
    // Generate unique booking reference
    private String generateBookingReference() {
        return "BK" + System.currentTimeMillis();
    }
    
    // Book appointment
    public String bookAppointment(Appointment appointment) {
        String bookingRef = generateBookingReference();
        String query = "INSERT INTO appointments (service_id, patient_name, patient_email, patient_phone, appointment_date, status, notes, booking_reference) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setInt(1, appointment.getServiceId());
            stmt.setString(2, appointment.getPatientName());
            stmt.setString(3, appointment.getPatientEmail());
            stmt.setString(4, appointment.getPatientPhone());
            stmt.setTimestamp(5, appointment.getAppointmentDate());
            stmt.setString(6, "CONFIRMED");
            stmt.setString(7, appointment.getNotes());
            stmt.setString(8, bookingRef);
            stmt.executeUpdate();
            return bookingRef;
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }
    
    // Get appointment by booking reference
    public Appointment getAppointmentByReference(String bookingReference) {
        String query = "SELECT * FROM appointments WHERE booking_reference = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setString(1, bookingReference);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToAppointment(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    // Get all appointments for a patient email
    public List<Appointment> getAppointmentsByPatientEmail(String email) {
        List<Appointment> appointments = new ArrayList<>();
        String query = "SELECT * FROM appointments WHERE patient_email = ? ORDER BY appointment_date DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setString(1, email);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    appointments.add(mapResultSetToAppointment(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return appointments;
    }
    
    // Get all appointments
    public List<Appointment> getAllAppointments() {
        List<Appointment> appointments = new ArrayList<>();
        String query = "SELECT * FROM appointments ORDER BY appointment_date DESC";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            while (rs.next()) {
                appointments.add(mapResultSetToAppointment(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return appointments;
    }
    
    // Cancel appointment
    public boolean cancelAppointment(int appointmentId) {
        String query = "UPDATE appointments SET status = ? WHERE appointment_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setString(1, "CANCELLED");
            stmt.setInt(2, appointmentId);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Check slot availability
    public boolean isSlotAvailable(int serviceId, Timestamp appointmentDate) {
        String query = "SELECT COUNT(*) as count FROM appointments WHERE service_id = ? AND appointment_date = ? AND status != 'CANCELLED'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setInt(1, serviceId);
            stmt.setTimestamp(2, appointmentDate);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("count") == 0;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    private Appointment mapResultSetToAppointment(ResultSet rs) throws SQLException {
        return new Appointment(
            rs.getInt("appointment_id"),
            rs.getInt("service_id"),
            rs.getString("patient_name"),
            rs.getString("patient_email"),
            rs.getString("patient_phone"),
            rs.getTimestamp("appointment_date"),
            rs.getString("status"),
            rs.getString("notes"),
            rs.getString("booking_reference")
        );
    }
}