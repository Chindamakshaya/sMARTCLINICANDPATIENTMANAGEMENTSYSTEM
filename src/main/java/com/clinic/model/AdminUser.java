package com.clinic.model;

/**
 * AdminUser Model - Represents admin users with role-based access
 */
public class AdminUser {
    private int userId;
    private String username;
    private String passwordHash;
    private String email;
    private String role; // SUPER_ADMIN, ADMIN, SCHEDULER
    private boolean isActive;
    private long createdDate;
    private long lastLoginDate;
    
    public AdminUser() {}
    
    public AdminUser(int userId, String username, String passwordHash, String email, 
                     String role, boolean isActive, long createdDate, long lastLoginDate) {
        this.userId = userId;
        this.username = username;
        this.passwordHash = passwordHash;
        this.email = email;
        this.role = role;
        this.isActive = isActive;
        this.createdDate = createdDate;
        this.lastLoginDate = lastLoginDate;
    }
    
    // Getters and Setters
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
    
    public String getPasswordHash() { return passwordHash; }
    public void setPasswordHash(String passwordHash) { this.passwordHash = passwordHash; }
    
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    
    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }
    
    public boolean isActive() { return isActive; }
    public void setActive(boolean active) { isActive = active; }
    
    public long getCreatedDate() { return createdDate; }
    public void setCreatedDate(long createdDate) { this.createdDate = createdDate; }
    
    public long getLastLoginDate() { return lastLoginDate; }
    public void setLastLoginDate(long lastLoginDate) { this.lastLoginDate = lastLoginDate; }
}
