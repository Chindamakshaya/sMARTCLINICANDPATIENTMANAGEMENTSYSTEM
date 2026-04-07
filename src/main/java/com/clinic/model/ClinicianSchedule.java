package com.clinic.model;

/**
 * ClinicianSchedule Model - Represents working hours and availability
 */
public class ClinicianSchedule {
    private int scheduleId;
    private int clinicianId;
    private String dayOfWeek; // MONDAY, TUESDAY, etc.
    private String startTime; // HH:mm format
    private String endTime;   // HH:mm format
    private boolean isWorking;
    
    public ClinicianSchedule() {}
    
    public ClinicianSchedule(int scheduleId, int clinicianId, String dayOfWeek, 
                            String startTime, String endTime, boolean isWorking) {
        this.scheduleId = scheduleId;
        this.clinicianId = clinicianId;
        this.dayOfWeek = dayOfWeek;
        this.startTime = startTime;
        this.endTime = endTime;
        this.isWorking = isWorking;
    }
    
    // Getters and Setters
    public int getScheduleId() { return scheduleId; }
    public void setScheduleId(int scheduleId) { this.scheduleId = scheduleId; }
    
    public int getClinicianId() { return clinicianId; }
    public void setClinicianId(int clinicianId) { this.clinicianId = clinicianId; }
    
    public String getDayOfWeek() { return dayOfWeek; }
    public void setDayOfWeek(String dayOfWeek) { this.dayOfWeek = dayOfWeek; }
    
    public String getStartTime() { return startTime; }
    public void setStartTime(String startTime) { this.startTime = startTime; }
    
    public String getEndTime() { return endTime; }
    public void setEndTime(String endTime) { this.endTime = endTime; }
    
    public boolean isWorking() { return isWorking; }
    public void setWorking(boolean working) { isWorking = working; }
}
