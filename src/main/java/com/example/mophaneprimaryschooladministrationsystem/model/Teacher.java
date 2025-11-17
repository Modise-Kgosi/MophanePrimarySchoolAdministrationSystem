package com.example.mophaneprimaryschooladministrationsystem.model;

import java.time.LocalDate;
import java.sql.Timestamp;

/**
 * Teacher model class representing a teacher in the school system
 */
public class Teacher {
    private int teacherId;
    private int userId;
    private String fullName;
    private String firstName;
    private String lastName;
    private String email;
    private String phone;
    private String department;
    private String qualification;
    private String specialization;
    private LocalDate dateHired;
    private String employeeId;
    private double salary;
    private Timestamp hireDate;
    private boolean isActive;

    // Default constructor
    public Teacher() {}

    // Constructor with essential fields
    public Teacher(String fullName, String email, String department) {
        this.fullName = fullName;
        this.email = email;
        this.department = department;
        this.isActive = true;
    }

    // Constructor for AdminServlet teacher creation
    public Teacher(int userId, String firstName, String lastName, String phone, String email,
                   String qualification, String department, double salary) {
        this.userId = userId;
        this.firstName = firstName;
        this.lastName = lastName;
        this.phone = phone;
        this.email = email;
        this.qualification = qualification;
        this.department = department;
        this.salary = salary;
        this.isActive = true;
    }

    // Full constructor
    public Teacher(int teacherId, int userId, String fullName, String firstName, String lastName,
                   String email, String phone, String department, String qualification,
                   String specialization, LocalDate dateHired, String employeeId,
                   double salary, Timestamp hireDate, boolean isActive) {
        this.teacherId = teacherId;
        this.userId = userId;
        this.fullName = fullName;
        this.firstName = firstName;
        this.lastName = lastName;
        this.email = email;
        this.phone = phone;
        this.department = department;
        this.qualification = qualification;
        this.specialization = specialization;
        this.dateHired = dateHired;
        this.employeeId = employeeId;
        this.salary = salary;
        this.hireDate = hireDate;
        this.isActive = isActive;
    }

    // Getters and Setters
    public int getTeacherId() {
        return teacherId;
    }

    public void setTeacherId(int teacherId) {
        this.teacherId = teacherId;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public String getFullName() {
        // If fullName is not set, construct it from firstName and lastName
        if (fullName == null && firstName != null && lastName != null) {
            return firstName + " " + lastName;
        }
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getFirstName() {
        return firstName;
    }

    public void setFirstName(String firstName) {
        this.firstName = firstName;
    }

    public String getLastName() {
        return lastName;
    }

    public void setLastName(String lastName) {
        this.lastName = lastName;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getDepartment() {
        return department;
    }

    public void setDepartment(String department) {
        this.department = department;
    }

    public String getQualification() {
        return qualification;
    }

    public void setQualification(String qualification) {
        this.qualification = qualification;
    }

    public String getSpecialization() {
        return specialization;
    }

    public void setSpecialization(String specialization) {
        this.specialization = specialization;
    }

    public LocalDate getDateHired() {
        return dateHired;
    }

    public void setDateHired(LocalDate dateHired) {
        this.dateHired = dateHired;
    }

    public String getEmployeeId() {
        return employeeId;
    }

    public void setEmployeeId(String employeeId) {
        this.employeeId = employeeId;
    }

    public double getSalary() {
        return salary;
    }

    public void setSalary(double salary) {
        this.salary = salary;
    }

    public Timestamp getHireDate() {
        return hireDate;
    }

    public void setHireDate(Timestamp hireDate) {
        this.hireDate = hireDate;
    }

    public boolean isActive() {
        return isActive;
    }

    public void setActive(boolean active) {
        isActive = active;
    }

    @Override
    public String toString() {
        return "Teacher{" +
                "teacherId=" + teacherId +
                ", userId=" + userId +
                ", fullName='" + fullName + '\'' +
                ", firstName='" + firstName + '\'' +
                ", lastName='" + lastName + '\'' +
                ", email='" + email + '\'' +
                ", phone='" + phone + '\'' +
                ", department='" + department + '\'' +
                ", qualification='" + qualification + '\'' +
                ", specialization='" + specialization + '\'' +
                ", dateHired=" + dateHired +
                ", employeeId='" + employeeId + '\'' +
                ", salary=" + salary +
                ", hireDate=" + hireDate +
                ", isActive=" + isActive +
                '}';
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;

        Teacher teacher = (Teacher) o;

        return teacherId == teacher.teacherId;
    }

    @Override
    public int hashCode() {
        return teacherId;
    }
}
