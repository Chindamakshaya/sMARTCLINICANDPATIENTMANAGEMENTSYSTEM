package com.clinic.model;

import java.sql.Timestamp;

public class Appointment {
    private int appointmentId;
    private int serviceId;
    private String patientName;
    private String patientEmail;
    private String patientPhone;
    private Timestamp appointmentDate;
    private String status;
    private String notes;
    private String bookingReference;
    
    public Appointment() {}
    
    public Appointment(int appointmentId, int serviceId, String patientName, 
                      String patientEmail, String patientPhone, Timestamp appointmentDate, 
                      String status, String notes, String bookingReference) {
        this.appointmentId = appointmentId;
        this.serviceId = serviceId;
        this.patientName = patientName;
        this.patientEmail = patientEmail;
        this.patientPhone = patientPhone;
        this.appointmentDate = appointmentDate;
        this.status = status;
        this.notes = notes;
        this.bookingReference = bookingReference;
    }
    
    // Getters and Setters
    public int getAppointmentId() { return appointmentId; }
    public void setAppointmentId(int appointmentId) { this.appointmentId = appointmentId; }
    
    public int getServiceId() { return serviceId; }
    public void setServiceId(int serviceId) { this.serviceId = serviceId; }
    
    public String getPatientName() { return patientName; }
    public void setPatientName(String patientName) { this.patientName = patientName; }
    
    public String getPatientEmail() { return patientEmail; }
    public void setPatientEmail(String patientEmail) { this.patientEmail = patientEmail; }
    
    public String getPatientPhone() { return patientPhone; }
    public void setPatientPhone(String patientPhone) { this.patientPhone = patientPhone; }
    
    public Timestamp getAppointmentDate() { return appointmentDate; }
    public void setAppointmentDate(Timestamp appointmentDate) { this.appointmentDate = appointmentDate; }
    
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    
    public String getNotes() { return notes; }
    public void setNotes(String notes) { this.notes = notes; }
    
    public String getBookingReference() { return bookingReference; }
    public void setBookingReference(String bookingReference) { this.bookingReference = bookingReference; }
}