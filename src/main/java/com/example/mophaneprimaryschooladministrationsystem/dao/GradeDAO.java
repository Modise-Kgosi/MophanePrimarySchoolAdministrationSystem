package com.example.mophaneprimaryschooladministrationsystem.dao;

import com.example.mophaneprimaryschooladministrationsystem.model.Grade;
import com.example.mophaneprimaryschooladministrationsystem.util.DatabaseUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class GradeDAO {

    public boolean addGrade(Grade grade) throws SQLException {
        System.out.println("========== GradeDAO.addGrade() ==========");
        System.out.println("Attempting to insert grade:");
        System.out.println("  student_id: " + grade.getStudentId());
        System.out.println("  subject_id: " + grade.getSubjectId());
        System.out.println("  class_id: " + grade.getClassId());
        System.out.println("  marks: " + grade.getMarks());
        System.out.println("  total_marks: " + grade.getTotalMarks());
        System.out.println("  exam_type: " + grade.getExamType());
        System.out.println("  term: " + grade.getTerm());
        System.out.println("  comments: " + grade.getComments());

        String sql = "INSERT INTO grades (student_id, subject_id, class_id, marks, total_marks, exam_type, term, comments) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            System.out.println("Database connection obtained successfully");
            System.out.println("Executing SQL: " + sql);

            pstmt.setInt(1, grade.getStudentId());
            pstmt.setInt(2, grade.getSubjectId());
            pstmt.setInt(3, grade.getClassId());
            pstmt.setDouble(4, grade.getMarks());
            pstmt.setDouble(5, grade.getTotalMarks());
            pstmt.setString(6, grade.getExamType());
            pstmt.setString(7, grade.getTerm());
            pstmt.setString(8, grade.getComments());

            System.out.println("Parameters set, executing update...");
            int rowsAffected = pstmt.executeUpdate();
            System.out.println("Rows affected: " + rowsAffected);

            if (rowsAffected > 0) {
                ResultSet generatedKeys = pstmt.getGeneratedKeys();
                if (generatedKeys.next()) {
                    int generatedId = generatedKeys.getInt(1);
                    grade.setGradeId(generatedId);
                    System.out.println("SUCCESS: Grade inserted with ID: " + generatedId);
                }
                System.out.println("========== END GradeDAO.addGrade() - SUCCESS ==========");
                return true;
            } else {
                System.err.println("ERROR: No rows affected - grade was not inserted");
                System.out.println("========== END GradeDAO.addGrade() - FAILURE ==========");
                return false;
            }

        } catch (SQLException e) {
            System.err.println("========== DATABASE ERROR in GradeDAO.addGrade() ==========");
            System.err.println("SQL Exception: " + e.getMessage());
            System.err.println("SQL State: " + e.getSQLState());
            System.err.println("Error Code: " + e.getErrorCode());

            // Provide user-friendly error messages based on error code
            String userMessage;
            if (e.getErrorCode() == 1062) { // Duplicate entry
                userMessage = "DUPLICATE: This student already has a grade for this subject in this term. Error: " + e.getMessage();
            } else if (e.getErrorCode() == 1452) { // Foreign key constraint
                userMessage = "INVALID REFERENCE: Student, subject, or class ID doesn't exist. Error: " + e.getMessage();
            } else if (e.getErrorCode() == 1048) { // Column cannot be null
                userMessage = "MISSING DATA: Required field is missing. Error: " + e.getMessage();
            } else {
                userMessage = "DATABASE ERROR (Code " + e.getErrorCode() + "): " + e.getMessage();
            }

            e.printStackTrace();
            System.err.println("========== END GradeDAO.addGrade() - EXCEPTION ==========");

            // Re-throw with user-friendly message
            throw new SQLException(userMessage, e.getSQLState(), e.getErrorCode());

        } catch (Exception e) {
            System.err.println("========== UNEXPECTED ERROR in GradeDAO.addGrade() ==========");
            System.err.println("Exception: " + e.getClass().getName());
            System.err.println("Message: " + e.getMessage());
            e.printStackTrace();
            System.err.println("========== END GradeDAO.addGrade() - EXCEPTION ==========");
            throw new SQLException("Unexpected error: " + e.getMessage(), e);
        }
    }

    public Grade getGradeById(int gradeId) {
        String sql = "SELECT * FROM grades WHERE grade_id = ?";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, gradeId);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                return mapResultSetToGrade(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Grade> getGradesByStudent(int studentId) {
        List<Grade> grades = new ArrayList<>();
        String sql = "SELECT g.*, s.subject_name, s.subject_code " +
                     "FROM grades g " +
                     "LEFT JOIN subjects s ON g.subject_id = s.subject_id " +
                     "WHERE g.student_id = ? " +
                     "ORDER BY g.term, s.subject_name, g.date_recorded DESC";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, studentId);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                Grade grade = mapResultSetToGrade(rs);

                // Add subject name
                try {
                    grade.setSubjectName(rs.getString("subject_name"));
                } catch (SQLException e) {
                    grade.setSubjectName("Unknown Subject");
                }

                // Calculate and set grade percentage
                if (grade.getTotalMarks() > 0) {
                    double percentage = (grade.getMarks() / grade.getTotalMarks()) * 100;
                    grade.setGrade(String.valueOf(Math.round(percentage)));
                }

                grades.add(grade);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return grades;
    }

    public List<Grade> getGradesByStudentAndTerm(int studentId, String term) {
        List<Grade> grades = new ArrayList<>();
        String sql = "SELECT * FROM grades WHERE student_id = ? AND term = ? ORDER BY subject_id, date_recorded DESC";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, studentId);
            pstmt.setString(2, term);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                grades.add(mapResultSetToGrade(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return grades;
    }

    public List<Grade> getGradesByClass(int classId) {
        List<Grade> grades = new ArrayList<>();
        String sql = "SELECT g.*, " +
                    "CONCAT(s.first_name, ' ', s.last_name) as student_name, " +
                    "sub.subject_name " +
                    "FROM grades g " +
                    "INNER JOIN students s ON g.student_id = s.student_id " +
                    "INNER JOIN subjects sub ON g.subject_id = sub.subject_id " +
                    "WHERE g.class_id = ? " +
                    "ORDER BY s.first_name, s.last_name, sub.subject_name, g.date_recorded DESC";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, classId);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                grades.add(mapResultSetToGradeWithDetails(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return grades;
    }

    public List<Grade> getGradesByClassAndSubject(int classId, int subjectId) {
        List<Grade> grades = new ArrayList<>();
        String sql = "SELECT * FROM grades WHERE class_id = ? AND subject_id = ? ORDER BY student_id, date_recorded DESC";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, classId);
            pstmt.setInt(2, subjectId);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                grades.add(mapResultSetToGrade(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return grades;
    }

    public boolean updateGrade(Grade grade) {
        String sql = "UPDATE grades SET marks = ?, total_marks = ?, exam_type = ?, term = ?, comments = ? WHERE grade_id = ?";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setDouble(1, grade.getMarks());
            pstmt.setDouble(2, grade.getTotalMarks());
            pstmt.setString(3, grade.getExamType());
            pstmt.setString(4, grade.getTerm());
            pstmt.setString(5, grade.getComments());
            pstmt.setInt(6, grade.getGradeId());

            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean deleteGrade(int gradeId) {
        String sql = "DELETE FROM grades WHERE grade_id = ?";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, gradeId);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public double getStudentAverageBySubject(int studentId, int subjectId, String term) {
        String sql = "SELECT AVG((marks/total_marks)*100) as average FROM grades WHERE student_id = ? AND subject_id = ? AND term = ?";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, studentId);
            pstmt.setInt(2, subjectId);
            pstmt.setString(3, term);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                return rs.getDouble("average");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0.0;
    }

    public double getStudentOverallAverage(int studentId, String term) {
        String sql = "SELECT AVG((marks/total_marks)*100) as average FROM grades WHERE student_id = ? AND term = ?";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, studentId);
            pstmt.setString(2, term);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                return rs.getDouble("average");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0.0;
    }

    public List<Map<String, Object>> getTop5StudentsByClass(int classId, String term) {
        List<Map<String, Object>> topStudents = new ArrayList<>();
        String sql = "SELECT s.student_id, s.first_name, s.last_name, " +
                    "CONCAT(s.first_name, ' ', s.last_name) as student_name, " +
                    "AVG((g.marks/g.total_marks)*100) as average_mark " +
                    "FROM students s " +
                    "INNER JOIN grades g ON s.student_id = g.student_id " +
                    "WHERE g.class_id = ? AND g.term = ? " +
                    "GROUP BY s.student_id, s.first_name, s.last_name " +
                    "ORDER BY average_mark DESC " +
                    "LIMIT 5";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, classId);
            pstmt.setString(2, term);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                Map<String, Object> student = new HashMap<>();
                student.put("studentId", rs.getInt("student_id"));
                student.put("firstName", rs.getString("first_name"));
                student.put("lastName", rs.getString("last_name"));
                student.put("studentName", rs.getString("student_name"));
                double avgMark = rs.getDouble("average_mark");
                student.put("averageMark", avgMark);
                student.put("grade", calculateLetterGrade(avgMark));
                topStudents.add(student);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return topStudents;
    }

    public List<String> getAvailableTerms() {
        List<String> terms = new ArrayList<>();
        String sql = "SELECT DISTINCT term FROM grades WHERE term IS NOT NULL ORDER BY term";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                terms.add(rs.getString("term"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return terms;
    }

    public Map<String, Double> getClassAveragesBySubject(int classId, String term) {
        Map<String, Double> averages = new HashMap<>();
        String sql = "SELECT s.subject_name, AVG((g.marks/g.total_marks)*100) as average " +
                    "FROM grades g " +
                    "INNER JOIN subjects s ON g.subject_id = s.subject_id " +
                    "WHERE g.class_id = ? AND g.term = ? " +
                    "GROUP BY s.subject_id, s.subject_name " +
                    "ORDER BY s.subject_name";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, classId);
            pstmt.setString(2, term);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                averages.put(rs.getString("subject_name"), rs.getDouble("average"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return averages;
    }

    /**
     * Get average grade for a specific subject taught by a teacher
     * @param teacherId The ID of the teacher
     * @param subjectId The ID of the subject
     * @return Average grade percentage for the teacher's subject
     */
    public double getTeacherSubjectAverage(int teacherId, int subjectId) {
        String sql = "SELECT AVG((g.marks/g.total_marks)*100) as average " +
                    "FROM grades g " +
                    "INNER JOIN classes c ON g.class_id = c.class_id " +
                    "WHERE c.teacher_id = ? AND g.subject_id = ?";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, teacherId);
            pstmt.setInt(2, subjectId);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                return rs.getDouble("average");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0.0;
    }

    /**
     * Get overall average grade for all subjects taught by a teacher
     * @param teacherId The ID of the teacher
     * @return Overall average grade percentage for the teacher
     */
    public double getTeacherOverallAverage(int teacherId) {
        String sql = "SELECT AVG((g.marks/g.total_marks)*100) as average " +
                    "FROM grades g " +
                    "INNER JOIN classes c ON g.class_id = c.class_id " +
                    "WHERE c.teacher_id = ?";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, teacherId);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                return rs.getDouble("average");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0.0;
    }

    /**
     * Get average grade for a teacher's subject in a specific term
     * @param teacherId The ID of the teacher
     * @param subjectId The ID of the subject
     * @param term The academic term
     * @return Average grade percentage for the teacher's subject in the term
     */
    public double getTeacherSubjectAverageByTerm(int teacherId, int subjectId, String term) {
        String sql = "SELECT AVG((g.marks/g.total_marks)*100) as average " +
                    "FROM grades g " +
                    "INNER JOIN classes c ON g.class_id = c.class_id " +
                    "WHERE c.teacher_id = ? AND g.subject_id = ? AND g.term = ?";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, teacherId);
            pstmt.setInt(2, subjectId);
            pstmt.setString(3, term);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                return rs.getDouble("average");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0.0;
    }

    private Grade mapResultSetToGrade(ResultSet rs) throws SQLException {
        Grade grade = new Grade();
        grade.setGradeId(rs.getInt("grade_id"));
        grade.setStudentId(rs.getInt("student_id"));
        grade.setSubjectId(rs.getInt("subject_id"));
        grade.setClassId(rs.getInt("class_id"));
        grade.setMarks(rs.getDouble("marks"));
        grade.setTotalMarks(rs.getDouble("total_marks"));
        grade.setExamType(rs.getString("exam_type"));
        grade.setTerm(rs.getString("term"));
        grade.setDateRecorded(rs.getTimestamp("date_recorded"));
        grade.setComments(rs.getString("comments"));
        return grade;
    }

    private Grade mapResultSetToGradeWithDetails(ResultSet rs) throws SQLException {
        Grade grade = mapResultSetToGrade(rs);

        // Add display properties
        try {
            grade.setStudentName(rs.getString("student_name"));
        } catch (SQLException e) {
            // Column might not exist in this query
        }

        try {
            grade.setSubjectName(rs.getString("subject_name"));
        } catch (SQLException e) {
            // Column might not exist in this query
        }

        // Calculate and set letter grade
        grade.setGrade(grade.getLetterGrade());

        return grade;
    }

    private String calculateLetterGrade(double percentage) {
        if (percentage >= 90) return "A";
        else if (percentage >= 80) return "B";
        else if (percentage >= 70) return "C";
        else if (percentage >= 60) return "D";
        else return "E";
    }
}
