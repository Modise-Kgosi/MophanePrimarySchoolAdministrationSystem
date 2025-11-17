package com.example.mophaneprimaryschooladministrationsystem.model;

public class Subject {
    private int subjectId;
    private String subjectName;
    private String subjectCode;
    private String description;
    private int credits;
    private String grade;
    private boolean isActive;

    // Constructors
    public Subject() {}

    public Subject(String subjectName, String subjectCode, String description, int credits, String grade) {
        this.subjectName = subjectName;
        this.subjectCode = subjectCode;
        this.description = description;
        this.credits = credits;
        this.grade = grade;
        this.isActive = true;
    }

    // Getters and Setters
    public int getSubjectId() { return subjectId; }
    public void setSubjectId(int subjectId) { this.subjectId = subjectId; }

    public String getSubjectName() { return subjectName; }
    public void setSubjectName(String subjectName) { this.subjectName = subjectName; }

    public String getSubjectCode() { return subjectCode; }
    public void setSubjectCode(String subjectCode) { this.subjectCode = subjectCode; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public int getCredits() { return credits; }
    public void setCredits(int credits) { this.credits = credits; }

    public String getGrade() { return grade; }
    public void setGrade(String grade) { this.grade = grade; }

    public boolean isActive() { return isActive; }
    public void setActive(boolean active) { isActive = active; }

    // Business logic methods
    public String getDisplayName() {
        return subjectName + " (" + subjectCode + ")";
    }

    @Override
    public String toString() {
        return "Subject{" +
                "subjectId=" + subjectId +
                ", subjectName='" + subjectName + '\'' +
                ", subjectCode='" + subjectCode + '\'' +
                ", description='" + description + '\'' +
                ", credits=" + credits +
                ", grade='" + grade + '\'' +
                ", isActive=" + isActive +
                '}';
    }
}
