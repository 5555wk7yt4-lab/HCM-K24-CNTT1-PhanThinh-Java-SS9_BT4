package com.example.btvvss9bt4.controller;

import com.example.btvvss9bt4.model.RegistrationData;
import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.bind.support.SessionStatus;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.UUID;

/**
 * Controller handling 3-step registration process for RikkeiMall shops
 * Uses @SessionAttributes to maintain data across steps
 * Implements proper cleanup to prevent memory leaks
 */
@Controller
@RequestMapping("/registration")
@SessionAttributes("registrationData")
public class RegistrationController {
    
    private static final Logger logger = LoggerFactory.getLogger(RegistrationController.class);
    
    /**
     * Initialize registration data in session
     */
    @ModelAttribute("registrationData")
    public RegistrationData createRegistrationData() {
        logger.info("Creating new RegistrationData for session");
        return new RegistrationData();
    }
    
    /**
     * Step 1: Personal Information
     */
    @GetMapping("/step1")
    public String showStep1(@ModelAttribute RegistrationData registrationData) {
        logger.info("Showing registration step 1");
        return "step1";
    }
    
    @PostMapping("/step1")
    public String processStep1(@Valid @ModelAttribute RegistrationData registrationData,
                              BindingResult result,
                              RedirectAttributes redirectAttributes) {
        logger.info("Processing registration step 1");
        
        if (result.hasErrors()) {
            logger.warn("Validation errors in step 1: {}", result.getAllErrors());
            return "step1";
        }
        
        // Additional business validation
        if (!registrationData.isStep1Complete()) {
            redirectAttributes.addFlashAttribute("error", "Vui lòng điền đầy đủ thông tin bắt buộc");
            return "redirect:/registration/step1";
        }
        
        logger.info("Step 1 completed successfully for: {}", registrationData.getEmail());
        return "redirect:/registration/step2";
    }
    
    /**
     * Step 2: Shop Information
     */
    @GetMapping("/step2")
    public String showStep2(@ModelAttribute RegistrationData registrationData) {
        logger.info("Showing registration step 2");
        
        // Check if step 1 data exists
        if (!registrationData.isStep1Complete()) {
            logger.warn("Step 1 data incomplete, redirecting to step 1");
            return "redirect:/registration/step1";
        }
        
        return "step2";
    }
    
    @PostMapping("/step2")
    public String processStep2(@Valid @ModelAttribute RegistrationData registrationData,
                              BindingResult result,
                              RedirectAttributes redirectAttributes) {
        logger.info("Processing registration step 2");
        
        if (result.hasErrors()) {
            logger.warn("Validation errors in step 2: {}", result.getAllErrors());
            return "step2";
        }
        
        // Additional business validation
        if (!registrationData.isStep2Complete()) {
            redirectAttributes.addFlashAttribute("error", "Vui lòng điền đầy đủ thông tin bắt buộc");
            return "redirect:/registration/step2";
        }
        
        logger.info("Step 2 completed successfully for shop: {}", registrationData.getTenGianHang());
        return "redirect:/registration/step3";
    }
    
    /**
     * Step 3: Confirmation and Final Submission
     */
    @GetMapping("/step3")
    public String showStep3(@ModelAttribute RegistrationData registrationData, Model model) {
        logger.info("Showing registration step 3");
        
        // Check if previous steps are complete
        if (!registrationData.isComplete()) {
            if (!registrationData.isStep1Complete()) {
                logger.warn("Step 1 data incomplete, redirecting to step 1");
                return "redirect:/registration/step1";
            } else {
                logger.warn("Step 2 data incomplete, redirecting to step 2");
                return "redirect:/registration/step2";
            }
        }
        
        return "step3";
    }
    
    @PostMapping("/step3")
    public String processStep3(@Valid @ModelAttribute RegistrationData registrationData,
                              BindingResult result,
                              SessionStatus sessionStatus,
                              HttpSession httpSession,
                              RedirectAttributes redirectAttributes,
                              Model model) {
        logger.info("Processing final registration submission");
        
        if (result.hasErrors()) {
            logger.warn("Validation errors in step 3: {}", result.getAllErrors());
            return "step3";
        }
        
        // Check confirmation checkbox
        if (!Boolean.TRUE.equals(registrationData.getXacNhanThongTin())) {
            redirectAttributes.addFlashAttribute("error", "Vui lòng xác nhận thông tin trước khi hoàn tất");
            return "redirect:/registration/step3";
        }
        
        try {
            // Generate registration ID
            String registrationId = generateRegistrationId();
            
            // Save to database (simulated)
            saveRegistrationToDatabase(registrationData, registrationId);
            
            // Add success data to model
            model.addAttribute("registrationId", registrationId);
            model.addAttribute("registrationData", registrationData);
            model.addAttribute("registrationTime", LocalDateTime.now().format(DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm:ss")));
            
            logger.info("Registration completed successfully for shop: {} with ID: {}", 
                       registrationData.getTenGianHang(), registrationId);
            
            // CRITICAL: Clean up session to prevent memory leaks
            cleanupSession(sessionStatus, httpSession, registrationData);
            
            return "success";
            
        } catch (Exception e) {
            logger.error("Error saving registration data", e);
            redirectAttributes.addFlashAttribute("error", "Có lỗi xảy ra khi lưu thông tin. Vui lòng thử lại.");
            return "redirect:/registration/step3";
        }
    }
    
    /**
     * Navigation between steps
     */
    @PostMapping("/back-to-step1")
    public String backToStep1() {
        return "redirect:/registration/step1";
    }
    
    @PostMapping("/back-to-step2")
    public String backToStep2(@ModelAttribute RegistrationData registrationData) {
        return "redirect:/registration/step2";
    }
    
    @GetMapping("/edit-step1")
    public String editStep1() {
        return "redirect:/registration/step1";
    }
    
    @GetMapping("/edit-step2")
    public String editStep2(@ModelAttribute RegistrationData registrationData) {
        return "redirect:/registration/step2";
    }
    
    /**
     * Cancel registration and cleanup
     */
    @PostMapping("/cancel")
    public String cancelRegistration(SessionStatus sessionStatus, 
                                   HttpSession httpSession,
                                   @ModelAttribute RegistrationData registrationData) {
        logger.info("Cancelling registration for: {}", registrationData.getEmail());
        
        // Clean up session
        cleanupSession(sessionStatus, httpSession, registrationData);
        
        return "redirect:/";
    }
    
    /**
     * Start new registration
     */
    @GetMapping("/new")
    public String newRegistration(SessionStatus sessionStatus, HttpSession httpSession) {
        logger.info("Starting new registration");
        
        // Clean up any existing session data
        sessionStatus.setComplete();
        httpSession.invalidate();
        
        return "redirect:/registration/step1";
    }
    
    /**
     * CRITICAL: Session cleanup method to prevent memory leaks
     * This is called after successful registration or cancellation
     */
    private void cleanupSession(SessionStatus sessionStatus, 
                               HttpSession httpSession, 
                               RegistrationData registrationData) {
        try {
            logger.info("Starting session cleanup for: {}", registrationData.getEmail());
            
            // Mark session as complete to remove @SessionAttributes
            sessionStatus.setComplete();
            
            // Remove specific attributes from session
            httpSession.removeAttribute("registrationData");
            
            // Optionally invalidate entire session if it's only used for registration
            // httpSession.invalidate();
            
            // Force garbage collection hint (not guaranteed but helpful)
            registrationData = null;
            
            logger.info("Session cleanup completed successfully");
            
        } catch (Exception e) {
            logger.error("Error during session cleanup", e);
        }
    }
    
    /**
     * Generate unique registration ID
     */
    private String generateRegistrationId() {
        return "REG" + System.currentTimeMillis() + UUID.randomUUID().toString().substring(0, 8).toUpperCase();
    }
    
    /**
     * Simulate database save operation
     * In real implementation, this would save to actual database
     */
    private void saveRegistrationToDatabase(RegistrationData data, String registrationId) {
        logger.info("Saving registration to database:");
        logger.info("  ID: {}", registrationId);
        logger.info("  Shop: {}", data.getTenGianHang());
        logger.info("  Owner: {}", data.getHoTen());
        logger.info("  Email: {}", data.getEmail());
        logger.info("  Phone: {}", data.getSoDienThoai());
        logger.info("  Address: {}", data.getDiaChiGianHang());
        logger.info("  Business Type: {}", data.getLoaiHinhKinhDoanh());
        logger.info("  Tax Code: {}", data.getMaSoThue());
        
        // Simulate database operation delay
        try {
            Thread.sleep(100); // Simulate DB write time
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
        
        // In real implementation:
        // ShopRegistration shop = new ShopRegistration();
        // shop.setId(registrationId);
        // shop.setShopName(data.getTenGianHang());
        // shop.setOwnerName(data.getHoTen());
        // ... set other fields
        // shopRepository.save(shop);
        
        logger.info("Registration data saved successfully to database");
    }
    
    /**
     * Global exception handler for registration controller
     */
    @ExceptionHandler(Exception.class)
    public String handleException(Exception e, RedirectAttributes redirectAttributes) {
        logger.error("Unexpected error in registration process", e);
        redirectAttributes.addFlashAttribute("error", "Có lỗi hệ thống xảy ra. Vui lòng thử lại sau.");
        return "redirect:/registration/step1";
    }
}
