package com.example.mophaneprimaryschooladministrationsystem.model;

public class SchoolClass {
    private int classId;
    private String className;
    private String grade;
    private int teacherId;
    private int capacity;
    private int currentEnrollment;
    private String description;
    private boolean isActive;

    // Constructors
    public SchoolClass() {}

    public SchoolClass(String className, String grade, int teacherId, int capacity, String description) {
        this.className = className;
        this.grade = grade;
        this.teacherId = teacherId;
        this.capacity = capacity;
        this.description = description;
        this.currentEnrollment = 0;
        this.isActive = true;
    }

    // Getters and Setters
    public int getClassId() { return classId; }
    public void setClassId(int classId) { this.classId = classId; }

    public String getClassName() { return className; }
    public void setClassName(String className) { this.className = className; }

    public String getGrade() { return grade; }
    public void setGrade(String grade) { this.grade = grade; }

    public int getTeacherId() { return teacherId; }
    public void setTeacherId(int teacherId) { this.teacherId = teacherId; }

    public int getCapacity() { return capacity; }
    public void setCapacity(int capacity) { this.capacity = capacity; }

    public int getCurrentEnrollment() { return currentEnrollment; }
    public void setCurrentEnrollment(int currentEnrollment) { this.currentEnrollment = currentEnrollment; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public boolean isActive() { return isActive; }
    public void setActive(boolean active) { isActive = active; }

    // Business logic methods
    public boolean isFull() {
        return currentEnrollment >= capacity;
    }

    public int getAvailableSlots() {
        return capacity - currentEnrollment;
    }

    public double getEnrollmentPercentage() {
        if (capacity == 0) return 0;
        return (double) currentEnrollment / capacity * 100;
    }

    public String getDisplayName() {
        return className + " (Grade " + grade + ")";
    }

    @Override
    public String toString() {
        return "SchoolClass{" +
                "classId=" + classId +
                ", className='" + className + '\'' +
                ", grade='" + grade + '\'' +
                ", teacherId=" + teacherId +
                ", capacity=" + capacity +
                ", currentEnrollment=" + currentEnrollment +
                ", description='" + description + '\'' +
                ", isActive=" + isActive +
                '}';
    }
}
