package com.example.mophaneprimaryschooladministrationsystem.util;

import org.mindrot.jbcrypt.BCrypt;

/**
 * Utility class for password hashing and validation using BCrypt
 */
public class PasswordUtil {

    // Default cost factor for BCrypt (10 is a good balance between security and performance)
    private static final int DEFAULT_COST = 10;

    /**
     * Hash a password using BCrypt
     * @param plainPassword The plain text password
     * @return The hashed password
     */
    public static String hashPassword(String plainPassword) {
        if (plainPassword == null || plainPassword.isEmpty()) {
            throw new IllegalArgumentException("Password cannot be null or empty");
        }
        return BCrypt.hashpw(plainPassword, BCrypt.gensalt(DEFAULT_COST));
    }

    /**
     * Verify a password against a hash
     * @param plainPassword The plain text password
     * @param hashedPassword The hashed password from database
     * @return true if password matches, false otherwise
     */
    public static boolean verifyPassword(String plainPassword, String hashedPassword) {
        if (plainPassword == null || hashedPassword == null) {
            return false;
        }

        // Validate hash format
        if (!isValidBCryptHash(hashedPassword)) {
            System.err.println("Invalid BCrypt hash format: " + hashedPassword);
            return false;
        }

        try {
            return BCrypt.checkpw(plainPassword, hashedPassword);
        } catch (IllegalArgumentException e) {
            System.err.println("BCrypt verification error: " + e.getMessage());
            return false;
        }
    }

    /**
     * Check if a string is a valid BCrypt hash
     * @param hash The hash to validate
     * @return true if valid BCrypt hash format, false otherwise
     */
    public static boolean isValidBCryptHash(String hash) {
        if (hash == null || hash.length() < 60) {
            return false;
        }

        // BCrypt hashes start with $2a$, $2b$, or $2y$ followed by cost and salt
        return hash.matches("^\\$2[aby]\\$\\d{2}\\$.{53}$");
    }

    /**
     * Main method for testing password hashing
     * Run this to generate proper BCrypt hashes for the database
     */
    public static void main(String[] args) {
        // Generate hashes for default users
        String adminPassword = "admin123";
        String teacherPassword = "teacher123";

        System.out.println("=== Password Hashes for Database ===");
        System.out.println("Admin password hash (admin123):");
        System.out.println(hashPassword(adminPassword));
        System.out.println();

        System.out.println("Teacher password hash (teacher123):");
        System.out.println(hashPassword(teacherPassword));
        System.out.println();

        // Test verification
        String adminHash = hashPassword(adminPassword);
        System.out.println("Verification test:");
        System.out.println("Admin password 'admin123' verified: " + verifyPassword("admin123", adminHash));
        System.out.println("Admin password 'wrongpass' verified: " + verifyPassword("wrongpass", adminHash));
    }
}
