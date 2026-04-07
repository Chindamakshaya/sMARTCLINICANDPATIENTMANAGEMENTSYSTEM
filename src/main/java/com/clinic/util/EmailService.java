package com.clinic.util;

import java.util.Properties;
import javax.mail.*;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;

/**
 * Email Service for sending appointment notifications
 * Configure with your SMTP settings
 */
public class EmailService {
    
    // Gmail SMTP Configuration (replace with your settings)
    private static final String SMTP_HOST = "smtp.gmail.com";
    private static final String SMTP_PORT = "587";
    private static final String SENDER_EMAIL = "your-email@gmail.com";
    private static final String SENDER_PASSWORD = "your-app-password";
    
    /**
     * Send appointment confirmation email
     */
    public static boolean sendAppointmentConfirmation(String recipientEmail, String patientName, 
                                                       String serviceName, String appointmentDate, String bookingRef) {
        try {
            Properties props = new Properties();
            props.put("mail.smtp.host", SMTP_HOST);
            props.put("mail.smtp.port", SMTP_PORT);
            props.put("mail.smtp.auth", "true");
            props.put("mail.smtp.starttls.enable", "true");
            
            Session session = Session.getInstance(props, new Authenticator() {
                @Override
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication(SENDER_EMAIL, SENDER_PASSWORD);
                }
            });
            
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(SENDER_EMAIL));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(recipientEmail));
            message.setSubject("Appointment Confirmation - Smart Clinic");
            
            String content = "<html><body>" +
                    "<h2>Appointment Confirmed!</h2>" +
                    "<p>Dear " + patientName + ",</p>" +
                    "<p>Your appointment has been successfully booked.</p>" +
                    "<table border='1' cellpadding='10'>" +
                    "<tr><td><strong>Service:</strong></td><td>" + serviceName + "</td></tr>" +
                    "<tr><td><strong>Date & Time:</strong></td><td>" + appointmentDate + "</td></tr>" +
                    "<tr><td><strong>Booking Reference:</strong></td><td>" + bookingRef + "</td></tr>" +
                    "</table>" +
                    "<p>Please arrive 10 minutes early. If you need to cancel, please contact us at least 24 hours before your appointment.</p>" +
                    "<p>Thank you!</p>" +
                    "<p>Smart Clinic Team</p>" +
                    "</body></html>";
            
            message.setContent(content, "text/html; charset=utf-8");
            Transport.send(message);
            return true;
        } catch (MessagingException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Send appointment cancellation email
     */
    public static boolean sendAppointmentCancellation(String recipientEmail, String patientName, 
                                                       String serviceName, String appointmentDate) {
        try {
            Properties props = new Properties();
            props.put("mail.smtp.host", SMTP_HOST);
            props.put("mail.smtp.port", SMTP_PORT);
            props.put("mail.smtp.auth", "true");
            props.put("mail.smtp.starttls.enable", "true");
            
            Session session = Session.getInstance(props, new Authenticator() {
                @Override
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication(SENDER_EMAIL, SENDER_PASSWORD);
                }
            });
            
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(SENDER_EMAIL));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(recipientEmail));
            message.setSubject("Appointment Cancelled - Smart Clinic");
            
            String content = "<html><body>" +
                    "<h2>Appointment Cancelled</h2>" +
                    "<p>Dear " + patientName + ",</p>" +
                    "<p>Your appointment has been cancelled.</p>" +
                    "<table border='1' cellpadding='10'>" +
                    "<tr><td><strong>Service:</strong></td><td>" + serviceName + "</td></tr>" +
                    "<tr><td><strong>Date & Time:</strong></td><td>" + appointmentDate + "</td></tr>" +
                    "</table>" +
                    "<p>Feel free to book another appointment at your convenience.</p>" +
                    "<p>Thank you!</p>" +
                    "<p>Smart Clinic Team</p>" +
                    "</body></html>";
            
            message.setContent(content, "text/html; charset=utf-8");
            Transport.send(message);
            return true;
        } catch (MessagingException e) {
            e.printStackTrace();
            return false;
        }
    }
}
