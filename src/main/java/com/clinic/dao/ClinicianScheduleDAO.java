package com.clinic.dao;

import com.clinic.model.ClinicianSchedule;
import com.clinic.util.DBConnection;
import java.sql.*;
import java.util.*;

/**
 * DAO for Clinician Schedule management
 */
public class ClinicianScheduleDAO {
    
    // Add schedule entry
    public boolean addSchedule(ClinicianSchedule schedule) {
        String query = "INSERT INTO clinician_schedules (clinician_id, day_of_week, start_time, end_time, is_working) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setInt(1, schedule.getClinicianId());
            stmt.setString(2, schedule.getDayOfWeek());
            stmt.setString(3, schedule.getStartTime());
            stmt.setString(4, schedule.getEndTime());
            stmt.setBoolean(5, schedule.isWorking());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Get schedule by clinician and day
    public ClinicianSchedule getScheduleByClinicianAndDay(int clinicianId, String dayOfWeek) {
        String query = "SELECT * FROM clinician_schedules WHERE clinician_id = ? AND day_of_week = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setInt(1, clinicianId);
            stmt.setString(2, dayOfWeek);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToSchedule(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    // Get all schedules for a clinician
    public List<ClinicianSchedule> getSchedulesByClinicianId(int clinicianId) {
        List<ClinicianSchedule> schedules = new ArrayList<>();
        String query = "SELECT * FROM clinician_schedules WHERE clinician_id = ? ORDER BY FIELD(day_of_week, 'MONDAY', 'TUESDAY', 'WEDNESDAY', 'THURSDAY', 'FRIDAY', 'SATURDAY', 'SUNDAY')";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setInt(1, clinicianId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    schedules.add(mapResultSetToSchedule(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return schedules;
    }
    
    // Update schedule
    public boolean updateSchedule(ClinicianSchedule schedule) {
        String query = "UPDATE clinician_schedules SET start_time = ?, end_time = ?, is_working = ? WHERE schedule_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setString(1, schedule.getStartTime());
            stmt.setString(2, schedule.getEndTime());
            stmt.setBoolean(3, schedule.isWorking());
            stmt.setInt(4, schedule.getScheduleId());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Check if clinician is available on specific day and time
    public boolean isClinicianAvailable(int clinicianId, String dayOfWeek, String checkTime) {
        String query = "SELECT * FROM clinician_schedules WHERE clinician_id = ? AND day_of_week = ? AND is_working = true";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setInt(1, clinicianId);
            stmt.setString(2, dayOfWeek);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    String startTime = rs.getString("start_time");
                    String endTime = rs.getString("end_time");
                    return checkTime.compareTo(startTime) >= 0 && checkTime.compareTo(endTime) < 0;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    private ClinicianSchedule mapResultSetToSchedule(ResultSet rs) throws SQLException {
        return new ClinicianSchedule(
            rs.getInt("schedule_id"),
            rs.getInt("clinician_id"),
            rs.getString("day_of_week"),
            rs.getString("start_time"),
            rs.getString("end_time"),
            rs.getBoolean("is_working")
        );
    }
}
