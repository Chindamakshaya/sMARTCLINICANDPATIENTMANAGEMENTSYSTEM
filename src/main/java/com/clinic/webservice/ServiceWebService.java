package com.clinic.webservice;

import com.clinic.dao.ServiceDAO;
import com.clinic.model.Service;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.*;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

@WebServlet(urlPatterns = {"/api/services/*"})
public class ServiceWebService extends HttpServlet {
    private ServiceDAO serviceDAO = new ServiceDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.setContentType("application/json;charset=UTF-8");
        
        String pathInfo = request.getPathInfo();
        
        try {
            if (pathInfo == null || pathInfo.equals("/")) {
                // Get all services
                List<Service> services = serviceDAO.getAllServices();
                JSONArray jsonArray = new JSONArray();
                for (Service service : services) {
                    jsonArray.put(serviceToJSON(service));
                }
                response.getWriter().write(jsonArray.toString());
            } else if (pathInfo.equals("/department")) {
                // Get services by department
                String department = request.getParameter("dept");
                List<Service> services = serviceDAO.getServicesByDepartment(department);
                JSONArray jsonArray = new JSONArray();
                for (Service service : services) {
                    jsonArray.put(serviceToJSON(service));
                }
                response.getWriter().write(jsonArray.toString());
            } else {
                // Get service by ID
                int serviceId = Integer.parseInt(pathInfo.substring(1));
                Service service = serviceDAO.getServiceById(serviceId);
                if (service != null) {
                    response.getWriter().write(serviceToJSON(service).toString());
                } else {
                    response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                    response.getWriter().write("{\"error\":\"Service not found\"}");
                }
            }
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().write("{\"error\":\"" + e.getMessage() + "\"}");
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.setContentType("application/json;charset=UTF-8");
        
        try {
            StringBuilder sb = new StringBuilder();
            String line;
            BufferedReader reader = request.getReader();
            while ((line = reader.readLine()) != null) {
                sb.append(line);
            }
            
            JSONObject jsonRequest = new JSONObject(sb.toString());
            Service service = new Service();
            service.setServiceName(jsonRequest.getString("serviceName"));
            service.setDepartment(jsonRequest.getString("department"));
            service.setDescription(jsonRequest.getString("description"));
            service.setPrice(jsonRequest.getDouble("price"));
            service.setDuration(jsonRequest.getInt("duration"));
            service.setClinician(jsonRequest.getString("clinician"));
            
            if (serviceDAO.addService(service)) {
                response.setStatus(HttpServletResponse.SC_CREATED);
                response.getWriter().write("{\"message\":\"Service added successfully\"}");
            } else {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                response.getWriter().write("{\"error\":\"Failed to add service\"}");
            }
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().write("{\"error\":\"" + e.getMessage() + "\"}");
        }
    }
    
    @Override
    protected void doPut(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.setContentType("application/json;charset=UTF-8");
        
        try {
            StringBuilder sb = new StringBuilder();
            String line;
            BufferedReader reader = request.getReader();
            while ((line = reader.readLine()) != null) {
                sb.append(line);
            }
            
            JSONObject jsonRequest = new JSONObject(sb.toString());
            Service service = new Service();
            service.setServiceId(jsonRequest.getInt("serviceId"));
            service.setServiceName(jsonRequest.getString("serviceName"));
            service.setDepartment(jsonRequest.getString("department"));
            service.setDescription(jsonRequest.getString("description"));
            service.setPrice(jsonRequest.getDouble("price"));
            service.setDuration(jsonRequest.getInt("duration"));
            service.setClinician(jsonRequest.getString("clinician"));
            
            if (serviceDAO.updateService(service)) {
                response.getWriter().write("{\"message\":\"Service updated successfully\"}");
            } else {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                response.getWriter().write("{\"error\":\"Failed to update service\"}");
            }
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().write("{\"error\":\"" + e.getMessage() + "\"}");
        }
    }
    
    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.setContentType("application/json;charset=UTF-8");
        
        try {
            String pathInfo = request.getPathInfo();
            int serviceId = Integer.parseInt(pathInfo.substring(1));
            
            if (serviceDAO.deleteService(serviceId)) {
                response.getWriter().write("{\"message\":\"Service deleted successfully\"}");
            } else {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                response.getWriter().write("{\"error\":\"Failed to delete service\"}");
            }
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().write("{\"error\":\"" + e.getMessage() + "\"}");
        }
    }
    
    private JSONObject serviceToJSON(Service service) {
        JSONObject json = new JSONObject();
        json.put("serviceId", service.getServiceId());
        json.put("serviceName", service.getServiceName());
        json.put("department", service.getDepartment());
        json.put("description", service.getDescription());
        json.put("price", service.getPrice());
        json.put("duration", service.getDuration());
        json.put("clinician", service.getClinician());
        return json;
    }
}