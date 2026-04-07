package com.clinic.model;

public class Service {
    private int serviceId;
    private String serviceName;
    private String department;
    private String description;
    private double price;
    private int duration;
    private String clinician;
    
    public Service() {}
    
    public Service(int serviceId, String serviceName, String department, 
                   String description, double price, int duration, String clinician) {
        this.serviceId = serviceId;
        this.serviceName = serviceName;
        this.department = department;
        this.description = description;
        this.price = price;
        this.duration = duration;
        this.clinician = clinician;
    }
    
    // Getters and Setters
    public int getServiceId() { return serviceId; }
    public void setServiceId(int serviceId) { this.serviceId = serviceId; }
    
    public String getServiceName() { return serviceName; }
    public void setServiceName(String serviceName) { this.serviceName = serviceName; }
    
    public String getDepartment() { return department; }
    public void setDepartment(String department) { this.department = department; }
    
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    
    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }
    
    public int getDuration() { return duration; }
    public void setDuration(int duration) { this.duration = duration; }
    
    public String getClinician() { return clinician; }
    public void setClinician(String clinician) { this.clinician = clinician; }
}