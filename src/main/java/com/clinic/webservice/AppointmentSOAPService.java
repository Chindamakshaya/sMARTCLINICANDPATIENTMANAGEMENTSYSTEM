package com.clinic.webservice;

import com.clinic.dao.AppointmentDAO;
import com.clinic.dao.ServiceDAO;
import com.clinic.model.Appointment;
import com.clinic.model.Service;
import jakarta.jws.WebMethod;
import jakarta.jws.WebParam;
import jakarta.jws.WebService;
import java.sql.Timestamp;
import java.util.List;

/**
 * SOAP Web Service for Clinic Appointments and Services
 * WSDL: http://localhost:8080/SmartClini/ws/AppointmentSOAPService?wsdl
 */
@WebService(name = "AppointmentSOAPService", 
            serviceName = "AppointmentSOAPService",
            targetNamespace = "http://webservice.clinic.com/")
public class AppointmentSOAPService {
    
    private AppointmentDAO appointmentDAO = new AppointmentDAO();
    private ServiceDAO serviceDAO = new ServiceDAO();
    
    // ============== APPOINTMENT OPERATIONS ==============
    
    /**
     * Book a new appointment via SOAP
     */
    @WebMethod(operationName = "bookAppointment")
    public String bookAppointment(
            @WebParam(name = "serviceId") int serviceId,
            @WebParam(name = "patientName") String patientName,
            @WebParam(name = "patientEmail") String patientEmail,
            @WebParam(name = "patientPhone") String patientPhone,
            @WebParam(name = "appointmentDate") String appointmentDateStr,
            @WebParam(name = "notes") String notes) {
        
        try {
            Appointment appointment = new Appointment();
            appointment.setServiceId(serviceId);
            appointment.setPatientName(patientName);
            appointment.setPatientEmail(patientEmail);
            appointment.setPatientPhone(patientPhone);
            appointment.setNotes(notes != null ? notes : "");
            
            // Parse appointment date (ISO 8601 format)
            java.time.LocalDateTime localDateTime = java.time.LocalDateTime.parse(appointmentDateStr);
            appointment.setAppointmentDate(Timestamp.valueOf(localDateTime));
            
            String bookingRef = appointmentDAO.bookAppointment(appointment);
            return bookingRef != null ? bookingRef : "BOOKING_FAILED";
        } catch (Exception e) {
            return "ERROR: " + e.getMessage();
        }
    }
    
    /**
     * Cancel appointment via SOAP
     */
    @WebMethod(operationName = "cancelAppointment")
    public boolean cancelAppointment(@WebParam(name = "appointmentId") int appointmentId) {
        return appointmentDAO.cancelAppointment(appointmentId);
    }
    
    /**
     * Get appointment details by booking reference
     */
    @WebMethod(operationName = "getAppointmentDetails")
    public AppointmentResponse getAppointmentDetails(@WebParam(name = "bookingReference") String bookingReference) {
        Appointment appointment = appointmentDAO.getAppointmentByReference(bookingReference);
        
        if (appointment != null) {
            AppointmentResponse response = new AppointmentResponse();
            response.setAppointmentId(appointment.getAppointmentId());
            response.setPatientName(appointment.getPatientName());
            response.setPatientEmail(appointment.getPatientEmail());
            response.setPatientPhone(appointment.getPatientPhone());
            response.setAppointmentDate(appointment.getAppointmentDate().toString());
            response.setStatus(appointment.getStatus());
            response.setNotes(appointment.getNotes());
            response.setBookingReference(appointment.getBookingReference());
            return response;
        }
        return null;
    }
    
    /**
     * Get all appointments for a patient by email
     */
    @WebMethod(operationName = "getPatientAppointments")
    public List<Appointment> getPatientAppointments(@WebParam(name = "patientEmail") String patientEmail) {
        return appointmentDAO.getAppointmentsByPatientEmail(patientEmail);
    }
    
    // ============== SERVICE OPERATIONS ==============
    
    /**
     * Get all available services
     */
    @WebMethod(operationName = "getAllServices")
    public List<Service> getAllServices() {
        return serviceDAO.getAllServices();
    }
    
    /**
     * Get service details by ID
     */
    @WebMethod(operationName = "getServiceById")
    public Service getServiceById(@WebParam(name = "serviceId") int serviceId) {
        return serviceDAO.getServiceById(serviceId);
    }
    
    /**
     * Get services by department
     */
    @WebMethod(operationName = "getServicesByDepartment")
    public List<Service> getServicesByDepartment(@WebParam(name = "department") String department) {
        return serviceDAO.getServicesByDepartment(department);
    }
    
    /**
     * Add a new service via SOAP
     */
    @WebMethod(operationName = "addService")
    public boolean addService(
            @WebParam(name = "serviceName") String serviceName,
            @WebParam(name = "department") String department,
            @WebParam(name = "description") String description,
            @WebParam(name = "price") double price,
            @WebParam(name = "duration") int duration,
            @WebParam(name = "clinician") String clinician) {
        
        Service service = new Service();
        service.setServiceName(serviceName);
        service.setDepartment(department);
        service.setDescription(description);
        service.setPrice(price);
        service.setDuration(duration);
        service.setClinician(clinician);
        
        return serviceDAO.addService(service);
    }
    
    /**
     * Update service via SOAP
     */
    @WebMethod(operationName = "updateService")
    public boolean updateService(
            @WebParam(name = "serviceId") int serviceId,
            @WebParam(name = "serviceName") String serviceName,
            @WebParam(name = "department") String department,
            @WebParam(name = "description") String description,
            @WebParam(name = "price") double price,
            @WebParam(name = "duration") int duration,
            @WebParam(name = "clinician") String clinician) {
        
        Service service = new Service();
        service.setServiceId(serviceId);
        service.setServiceName(serviceName);
        service.setDepartment(department);
        service.setDescription(description);
        service.setPrice(price);
        service.setDuration(duration);
        service.setClinician(clinician);
        
        return serviceDAO.updateService(service);
    }
    
    /**
     * Delete service via SOAP
     */
    @WebMethod(operationName = "deleteService")
    public boolean deleteService(@WebParam(name = "serviceId") int serviceId) {
        return serviceDAO.deleteService(serviceId);
    }
    
    // ============== HEALTH CHECK ==============
    
    /**
     * Health check endpoint
     */
    @WebMethod(operationName = "healthCheck")
    public String healthCheck() {
        return "SOAP Service is running! Version 1.0";
    }
}

/**
 * Helper class for appointment response DTO
 */
class AppointmentResponse {
    private int appointmentId;
    private String patientName;
    private String patientEmail;
    private String patientPhone;
    private String appointmentDate;
    private String status;
    private String notes;
    private String bookingReference;
    
    // Getters and Setters
    public int getAppointmentId() { return appointmentId; }
    public void setAppointmentId(int appointmentId) { this.appointmentId = appointmentId; }
    
    public String getPatientName() { return patientName; }
    public void setPatientName(String patientName) { this.patientName = patientName; }
    
    public String getPatientEmail() { return patientEmail; }
    public void setPatientEmail(String patientEmail) { this.patientEmail = patientEmail; }
    
    public String getPatientPhone() { return patientPhone; }
    public void setPatientPhone(String patientPhone) { this.patientPhone = patientPhone; }
    
    public String getAppointmentDate() { return appointmentDate; }
    public void setAppointmentDate(String appointmentDate) { this.appointmentDate = appointmentDate; }
    
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    
    public String getNotes() { return notes; }
    public void setNotes(String notes) { this.notes = notes; }
    
    public String getBookingReference() { return bookingReference; }
    public void setBookingReference(String bookingReference) { this.bookingReference = bookingReference; }
}
