package com.clinic.model;

/**
 * Clinician Model - Represents clinic staff members
 */
public class Clinician {
    private int clinicianId;
    private String name;
    private String specialization;
    private String email;
    private String phone;
    private String qualifications;
    private boolean isActive;
    
    public Clinician() {}
    
    public Clinician(int clinicianId, String name, String specialization, String email, 
                     String phone, String qualifications, boolean isActive) {
        this.clinicianId = clinicianId;
        this.name = name;
        this.specialization = specialization;
        this.email = email;
        this.phone = phone;
        this.qualifications = qualifications;
        this.isActive = isActive;
    }
    
    // Getters and Setters
    public int getClinicianId() { return clinicianId; }
    public void setClinicianId(int clinicianId) { this.clinicianId = clinicianId; }
    
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    
    public String getSpecialization() { return specialization; }
    public void setSpecialization(String specialization) { this.specialization = specialization; }
    
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
    
    public String getQualifications() { return qualifications; }
    public void setQualifications(String qualifications) { this.qualifications = qualifications; }
    
    public boolean isActive() { return isActive; }
    public void setActive(boolean active) { isActive = active; }
}
