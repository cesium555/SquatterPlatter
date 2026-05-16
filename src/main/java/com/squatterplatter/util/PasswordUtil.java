package com.squatterplatter.util;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.util.Base64;
import java.util.UUID;

public class PasswordUtil {
    
    private static final int SALT_LENGTH = 32;
    private static final int MAX_LOGIN_ATTEMPTS = 5;
    private static final long LOCK_DURATION_MINUTES = 30;
    
    public static String generateSalt() {
        SecureRandom random = new SecureRandom();
        byte[] salt = new byte[SALT_LENGTH];
        random.nextBytes(salt);
        return Base64.getEncoder().encodeToString(salt);
    }
    
    public static String hashPassword(String password, String salt) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            String saltedPassword = salt + password;
            byte[] hashedBytes = md.digest(saltedPassword.getBytes());
            return salt + ":" + Base64.getEncoder().encodeToString(hashedBytes);
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException("SHA-256 not available", e);
        }
    }
    
    public static String hashPassword(String password) {
        String salt = generateSalt();
        return hashPassword(password, salt);
    }
    
    public static boolean verifyPassword(String password, String storedHash) {
        if (storedHash == null || !storedHash.contains(":")) {
            return false;
        }
        try {
            String[] parts = storedHash.split(":", 2);
            String salt = parts[0];
            String expectedHash = hashPassword(password, salt);
            return storedHash.equals(expectedHash);
        } catch (Exception e) {
            return false;
        }
    }
    
    public static String generateResetToken() {
        String token = UUID.randomUUID().toString() + "-" + UUID.randomUUID().toString();
        return Base64.getUrlEncoder().withoutPadding().encodeToString(token.getBytes());
    }
    
    public static String validatePasswordStrength(String password) {
        if (password == null || password.length() < 8) {
            return "Password must be at least 8 characters long";
        }
        return null; // Valid
    }
    
    public static boolean shouldLockAccount(int failedAttempts) {
        return failedAttempts >= MAX_LOGIN_ATTEMPTS;
    }
    
    public static long getLockDurationMinutes() {
        return LOCK_DURATION_MINUTES;
    }
    
    public static int getMaxLoginAttempts() {
        return MAX_LOGIN_ATTEMPTS;
    }
}