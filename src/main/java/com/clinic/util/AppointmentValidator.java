package com.clinic.util;

import com.clinic.dao.AppointmentDAO;
import com.clinic.model.Appointment;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

/**
 * Utility class for appointment validation and conflict detection
 */
public class AppointmentValidator {
    
    private AppointmentDAO appointmentDAO = new AppointmentDAO();
    
    /**
     * Check if appointment duration is valid based on service duration
     */
    public boolean validateAppointmentDuration(int serviceId, Timestamp appointmentTime, int serviceDuration) {
        // Get appointment end time
        LocalDateTime startTime = appointmentTime.toLocalDateTime();
        LocalDateTime endTime = startTime.plusMinutes(serviceDuration);
        
        // Check if any appointments conflict with this time slot
        return !hasConflict(serviceId, appointmentTime, new Timestamp(endTime.atZone(java.time.ZoneId.systemDefault()).toInstant().toEpochMilli()));
    }
    
    /**
     * Check for appointment conflicts
     */
    public boolean hasConflict(int serviceId, Timestamp startTime, Timestamp endTime) {
        java.util.List<Appointment> allAppointments = appointmentDAO.getAllAppointments();
        
        for (Appointment apt : allAppointments) {
            if (apt.getServiceId() == serviceId && "CONFIRMED".equals(apt.getStatus())) {
                Timestamp aptStart = apt.getAppointmentDate();
                // Assuming standard appointment duration of 30 minutes for conflict check
                LocalDateTime aptEnd = aptStart.toLocalDateTime().plusMinutes(30);
                Timestamp aptEndTimestamp = Timestamp.valueOf(aptEnd);
                
                // Check if times overlap
                if (!(endTime.before(aptStart) || startTime.after(aptEndTimestamp))) {
                    return true; // Conflict found
                }
            }
        }
        return false; // No conflict
    }
    
    /**
     * Get available time slots for a service on a given date
     */
    public java.util.List<String> getAvailableTimeSlots(int serviceId, String dateStr) {
        java.util.List<String> availableSlots = new java.util.ArrayList<>();
        
        // Generate 30-minute slots from 9 AM to 5 PM
        for (int hour = 9; hour < 17; hour++) {
            for (int minute = 0; minute < 60; minute += 30) {
                String timeSlot = String.format("%02d:%02d", hour, minute);
                String dateTime = dateStr + "T" + timeSlot;
                
                try {
                    LocalDateTime slotTime = LocalDateTime.parse(dateTime, DateTimeFormatter.ISO_LOCAL_DATE_TIME);
                    Timestamp slotTimestamp = Timestamp.valueOf(slotTime);
                    Timestamp slotEndTime = Timestamp.valueOf(slotTime.plusMinutes(30));
                    
                    if (!hasConflict(serviceId, slotTimestamp, slotEndTime)) {
                        availableSlots.add(timeSlot);
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        }
        
        return availableSlots;
    }
}
