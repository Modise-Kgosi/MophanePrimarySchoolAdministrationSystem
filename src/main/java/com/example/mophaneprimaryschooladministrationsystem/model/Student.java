package com.example.mophaneprimaryschooladministrationsystem.model;

import java.sql.Date;
import java.sql.Timestamp;

public class Student {
    private int studentId;
    private String firstName;
    private String lastName;
    private Date dateOfBirth;
    private String gender;
    private String address;
    private String emergencyContact;
    private String emergencyPhone;
    private int classId;
    private int parentId;
    private Date enrollmentDate;
    private boolean isActive;
    private Timestamp createdAt;

    // Constructors
    public Student() {}

    public Student(String firstName, String lastName, Date dateOfBirth, String gender,
                   String address, String emergencyContact, String emergencyPhone,
                   int classId, int parentId) {
        this.firstName = firstName;
        this.lastName = lastName;
        this.dateOfBirth = dateOfBirth;
        this.gender = gender;
        this.address = address;
        this.emergencyContact = emergencyContact;
        this.emergencyPhone = emergencyPhone;
        this.classId = classId;
        this.parentId = parentId;
        this.enrollmentDate = new Date(System.currentTimeMillis());
        this.isActive = true;
    }

    // Getters and Setters
    public int getStudentId() { return studentId; }
    public void setStudentId(int studentId) { this.studentId = studentId; }

    public String getFirstName() { return firstName; }
    public void setFirstName(String firstName) { this.firstName = firstName; }

    public String getLastName() { return lastName; }
    public void setLastName(String lastName) { this.lastName = lastName; }

    public Date getDateOfBirth() { return dateOfBirth; }
    public void setDateOfBirth(Date dateOfBirth) { this.dateOfBirth = dateOfBirth; }

    public String getGender() { return gender; }
    public void setGender(String gender) { this.gender = gender; }

    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }

    public String getEmergencyContact() { return emergencyContact; }
    public void setEmergencyContact(String emergencyContact) { this.emergencyContact = emergencyContact; }

    public String getEmergencyPhone() { return emergencyPhone; }
    public void setEmergencyPhone(String emergencyPhone) { this.emergencyPhone = emergencyPhone; }

    public int getClassId() { return classId; }
    public void setClassId(int classId) { this.classId = classId; }

    public int getParentId() { return parentId; }
    public void setParentId(int parentId) { this.parentId = parentId; }

    public Date getEnrollmentDate() { return enrollmentDate; }
    public void setEnrollmentDate(Date enrollmentDate) { this.enrollmentDate = enrollmentDate; }

    public boolean isActive() { return isActive; }
    public void setActive(boolean active) { isActive = active; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }

    // Business logic methods
    public String getFullName() {
        return firstName + " " + lastName;
    }

    public int getAge() {
        if (dateOfBirth == null) return 0;
        long diff = System.currentTimeMillis() - dateOfBirth.getTime();
        return (int) (diff / (365.25 * 24 * 60 * 60 * 1000));
    }

    // Display properties for views
    private String className;
    private String parentName;
    private String email; // For display purposes, might come from user table

    public String getClassName() { return className; }
    public void setClassName(String className) { this.className = className; }

    public String getParentName() { return parentName; }
    public void setParentName(String parentName) { this.parentName = parentName; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    // Utility methods
    public String getPhone() {
        return emergencyPhone; // Return emergency phone as primary phone
    }

    @Override
    public String toString() {
        return "Student{" +
                "studentId=" + studentId +
                ", firstName='" + firstName + '\'' +
                ", lastName='" + lastName + '\'' +
                ", dateOfBirth=" + dateOfBirth +
                ", gender='" + gender + '\'' +
                ", address='" + address + '\'' +
                ", emergencyContact='" + emergencyContact + '\'' +
                ", emergencyPhone='" + emergencyPhone + '\'' +
                ", classId=" + classId +
                ", parentId=" + parentId +
                ", enrollmentDate=" + enrollmentDate +
                ", isActive=" + isActive +
                ", createdAt=" + createdAt +
                '}';
    }
}
