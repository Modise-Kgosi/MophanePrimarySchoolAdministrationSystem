package com.example.mophaneprimaryschooladministrationsystem.model;

import java.sql.Timestamp;

public class Grade {
    private int gradeId;
    private int studentId;
    private int subjectId;
    private int classId;
    private double marks;
    private double totalMarks;
    private String examType; // ASSIGNMENT, TEST, EXAM, etc.
    private String term;
    private Timestamp dateRecorded;
    private String comments;

    // Display properties (joined from other tables)
    private String studentName;
    private String subjectName;
    private String grade; // Letter grade

    // Constructors
    public Grade() {
        // Default no-argument constructor
        this.dateRecorded = new Timestamp(System.currentTimeMillis());
    }

    public Grade(int studentId, int subjectId, int classId, double marks,
                 double totalMarks, String examType, String term, String comments) {
        this.studentId = studentId;
        this.subjectId = subjectId;
        this.classId = classId;
        this.marks = marks;
        this.totalMarks = totalMarks;
        this.examType = examType;
        this.term = term;
        this.comments = comments;
        this.dateRecorded = new Timestamp(System.currentTimeMillis());
    }

    // Getters and Setters
    public int getGradeId() { return gradeId; }
    public void setGradeId(int gradeId) { this.gradeId = gradeId; }

    public int getStudentId() { return studentId; }
    public void setStudentId(int studentId) { this.studentId = studentId; }

    public int getSubjectId() { return subjectId; }
    public void setSubjectId(int subjectId) { this.subjectId = subjectId; }

    public int getClassId() { return classId; }
    public void setClassId(int classId) { this.classId = classId; }

    public double getMarks() { return marks; }
    public void setMarks(double marks) { this.marks = marks; }

    public double getTotalMarks() { return totalMarks; }
    public void setTotalMarks(double totalMarks) { this.totalMarks = totalMarks; }

    public String getExamType() { return examType; }
    public void setExamType(String examType) { this.examType = examType; }

    public String getTerm() { return term; }
    public void setTerm(String term) { this.term = term; }

    public Timestamp getDateRecorded() { return dateRecorded; }
    public void setDateRecorded(Timestamp dateRecorded) { this.dateRecorded = dateRecorded; }

    public String getComments() { return comments; }
    public void setComments(String comments) { this.comments = comments; }

    public String getStudentName() { return studentName; }
    public void setStudentName(String studentName) { this.studentName = studentName; }

    public String getSubjectName() { return subjectName; }
    public void setSubjectName(String subjectName) { this.subjectName = subjectName; }

    public String getGrade() { return grade; }
    public void setGrade(String grade) { this.grade = grade; }

    // Convenience method for JSP
    public Timestamp getRecordedDate() { return dateRecorded; }

    // Convenience method for getting mark as percentage
    public double getMark() { return getPercentage(); }

    // Business logic methods
    public double getPercentage() {
        if (totalMarks == 0) return 0;
        return (marks / totalMarks) * 100;
    }

    public String getLetterGrade() {
        double percentage = getPercentage();
        if (percentage >= 90) return "A+";
        else if (percentage >= 80) return "A";
        else if (percentage >= 70) return "B";
        else if (percentage >= 60) return "C";
        else if (percentage >= 50) return "D";
        else return "F";
    }

    public boolean isPassing() {
        return getPercentage() >= 50;
    }

    @Override
    public String toString() {
        // Return empty string to prevent accidental display in UI
        // Use for logging/debugging only: return actual object details
        return ""; // Suppress UI output
    }

    // Method for debugging/logging purposes only
    public String toDebugString() {
        return "Grade{" +
                "gradeId=" + gradeId +
                ", studentId=" + studentId +
                ", subjectId=" + subjectId +
                ", classId=" + classId +
                ", marks=" + marks +
                ", totalMarks=" + totalMarks +
                ", examType='" + examType + '\'' +
                ", term='" + term + '\'' +
                ", dateRecorded=" + dateRecorded +
                ", comments='" + comments + '\'' +
                '}';
    }
}
