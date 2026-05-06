package com.example.btvvss9bt4.listener;

import jakarta.servlet.http.HttpSessionEvent;
import jakarta.servlet.http.HttpSessionListener;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/**
 * Session listener to monitor and clean up registration sessions
 * Prevents memory leaks by tracking session lifecycle
 */
public class RegistrationSessionListener implements HttpSessionListener {
    
    private static final Logger logger = LoggerFactory.getLogger(RegistrationSessionListener.class);
    
    private static int activeSessions = 0;
    private static int totalSessionsCreated = 0;
    private static int totalSessionsDestroyed = 0;
    
    @Override
    public void sessionCreated(HttpSessionEvent se) {
        synchronized (RegistrationSessionListener.class) {
            activeSessions++;
            totalSessionsCreated++;
        }
        
        // Set session timeout to 30 minutes (1800 seconds)
        se.getSession().setMaxInactiveInterval(1800);
        
        logger.info("Session created: {} | Active sessions: {} | Total created: {}", 
                   se.getSession().getId(), activeSessions, totalSessionsCreated);
        
        // Log memory usage
        logMemoryUsage("Session Created");
    }
    
    @Override
    public void sessionDestroyed(HttpSessionEvent se) {
        synchronized (RegistrationSessionListener.class) {
            activeSessions--;
            totalSessionsDestroyed++;
        }
        
        // Check if this was a registration session
        Object registrationData = se.getSession().getAttribute("registrationData");
        boolean wasRegistrationSession = (registrationData != null);
        
        logger.info("Session destroyed: {} | Active sessions: {} | Total destroyed: {} | Registration: {}", 
                   se.getSession().getId(), activeSessions, totalSessionsDestroyed, wasRegistrationSession);
        
        if (wasRegistrationSession) {
            logger.warn("Registration session expired - potential incomplete registration");
        }
        
        // Log memory usage
        logMemoryUsage("Session Destroyed");
        
        // Alert if memory usage is high
        checkMemoryUsage();
    }
    
    /**
     * Log current memory usage
     */
    private void logMemoryUsage(String event) {
        Runtime runtime = Runtime.getRuntime();
        long totalMemory = runtime.totalMemory();
        long freeMemory = runtime.freeMemory();
        long usedMemory = totalMemory - freeMemory;
        long maxMemory = runtime.maxMemory();
        
        double memoryUsagePercent = (double) usedMemory / maxMemory * 100;
        
        logger.debug("Memory Usage [{}]: Used: {} MB | Free: {} MB | Total: {} MB | Max: {} MB | Usage: {:.2f}%",
                     event,
                     bytesToMB(usedMemory),
                     bytesToMB(freeMemory),
                     bytesToMB(totalMemory),
                     bytesToMB(maxMemory),
                     memoryUsagePercent);
    }
    
    /**
     * Check memory usage and alert if critical
     */
    private void checkMemoryUsage() {
        Runtime runtime = Runtime.getRuntime();
        long usedMemory = runtime.totalMemory() - runtime.freeMemory();
        long maxMemory = runtime.maxMemory();
        double memoryUsagePercent = (double) usedMemory / maxMemory * 100;
        
        if (memoryUsagePercent > 80) {
            logger.error("CRITICAL: Memory usage is {:.2f}% - Consider immediate action!", memoryUsagePercent);
        } else if (memoryUsagePercent > 70) {
            logger.warn("WARNING: Memory usage is {:.2f}% - Monitor closely", memoryUsagePercent);
        }
    }
    
    /**
     * Convert bytes to megabytes
     */
    private long bytesToMB(long bytes) {
        return bytes / (1024 * 1024);
    }
    
    /**
     * Get current active session count
     */
    public static int getActiveSessions() {
        return activeSessions;
    }
    
    /**
     * Get total sessions created
     */
    public static int getTotalSessionsCreated() {
        return totalSessionsCreated;
    }
    
    /**
     * Get total sessions destroyed
     */
    public static int getTotalSessionsDestroyed() {
        return totalSessionsDestroyed;
    }
    
    /**
     * Get session statistics
     */
    public static String getSessionStats() {
        return String.format("Active: %d | Created: %d | Destroyed: %d", 
                           activeSessions, totalSessionsCreated, totalSessionsDestroyed);
    }
}
