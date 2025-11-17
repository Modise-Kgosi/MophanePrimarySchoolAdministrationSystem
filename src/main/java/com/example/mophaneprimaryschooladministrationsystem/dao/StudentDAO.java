package com.example.mophaneprimaryschooladministrationsystem.dao;

import com.example.mophaneprimaryschooladministrationsystem.model.Student;
import com.example.mophaneprimaryschooladministrationsystem.util.DatabaseUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class StudentDAO {

    public boolean addStudent(Student student) {
        String sql = "INSERT INTO students (first_name, last_name, date_of_birth, gender, address, emergency_contact, emergency_phone, class_id, parent_id) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            pstmt.setString(1, student.getFirstName());
            pstmt.setString(2, student.getLastName());
            pstmt.setDate(3, student.getDateOfBirth());
            pstmt.setString(4, student.getGender());
            pstmt.setString(5, student.getAddress());
            pstmt.setString(6, student.getEmergencyContact());
            pstmt.setString(7, student.getEmergencyPhone());
            pstmt.setInt(8, student.getClassId());
            pstmt.setInt(9, student.getParentId());

            int rowsAffected = pstmt.executeUpdate();

            if (rowsAffected > 0) {
                ResultSet generatedKeys = pstmt.getGeneratedKeys();
                if (generatedKeys.next()) {
                    student.setStudentId(generatedKeys.getInt(1));
                }
                // Update class enrollment count
                updateClassEnrollment(student.getClassId());
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public Student getStudentById(int studentId) {
        String sql = "SELECT * FROM students WHERE student_id = ?";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, studentId);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                return mapResultSetToStudent(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Student> getAllStudents() {
        List<Student> students = new ArrayList<>();
        String sql = "SELECT * FROM students WHERE is_active = true ORDER BY last_name, first_name";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                students.add(mapResultSetToStudent(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return students;
    }

    public List<Student> getStudentsByClass(int classId) {
        List<Student> students = new ArrayList<>();
        String sql = "SELECT * FROM students WHERE class_id = ? AND is_active = true ORDER BY last_name, first_name";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, classId);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                students.add(mapResultSetToStudent(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return students;
    }

    public List<Student> getStudentsByParent(int parentId) {
        List<Student> students = new ArrayList<>();
        String sql = "SELECT * FROM students WHERE parent_id = ? AND is_active = true ORDER BY last_name, first_name";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, parentId);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                students.add(mapResultSetToStudent(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return students;
    }

    public boolean updateStudent(Student student) {
        String sql = "UPDATE students SET first_name = ?, last_name = ?, date_of_birth = ?, gender = ?, address = ?, emergency_contact = ?, emergency_phone = ?, class_id = ?, parent_id = ? WHERE student_id = ?";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            // Get current class_id for enrollment update
            int oldClassId = 0;
            String getOldClassSql = "SELECT class_id FROM students WHERE student_id = ?";
            try (PreparedStatement getOldClassStmt = conn.prepareStatement(getOldClassSql)) {
                getOldClassStmt.setInt(1, student.getStudentId());
                ResultSet rs = getOldClassStmt.executeQuery();
                if (rs.next()) {
                    oldClassId = rs.getInt("class_id");
                }
            }

            pstmt.setString(1, student.getFirstName());
            pstmt.setString(2, student.getLastName());
            pstmt.setDate(3, student.getDateOfBirth());
            pstmt.setString(4, student.getGender());
            pstmt.setString(5, student.getAddress());
            pstmt.setString(6, student.getEmergencyContact());
            pstmt.setString(7, student.getEmergencyPhone());
            pstmt.setInt(8, student.getClassId());
            pstmt.setInt(9, student.getParentId());
            pstmt.setInt(10, student.getStudentId());

            boolean updated = pstmt.executeUpdate() > 0;

            if (updated && oldClassId != student.getClassId()) {
                // Update enrollment for both old and new classes
                updateClassEnrollment(oldClassId);
                updateClassEnrollment(student.getClassId());
            }

            return updated;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean deleteStudent(int studentId) {
        String sql = "UPDATE students SET is_active = false WHERE student_id = ?";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            // Get class_id for enrollment update
            int classId = 0;
            String getClassSql = "SELECT class_id FROM students WHERE student_id = ?";
            try (PreparedStatement getClassStmt = conn.prepareStatement(getClassSql)) {
                getClassStmt.setInt(1, studentId);
                ResultSet rs = getClassStmt.executeQuery();
                if (rs.next()) {
                    classId = rs.getInt("class_id");
                }
            }

            pstmt.setInt(1, studentId);
            boolean deleted = pstmt.executeUpdate() > 0;

            if (deleted && classId > 0) {
                updateClassEnrollment(classId);
            }

            return deleted;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<Student> searchStudents(String searchTerm) {
        List<Student> students = new ArrayList<>();
        String sql = "SELECT s.*, c.class_name " +
                    "FROM students s " +
                    "LEFT JOIN classes c ON s.class_id = c.class_id " +
                    "WHERE (s.first_name LIKE ? OR s.last_name LIKE ? OR " +
                    "CONCAT(s.first_name, ' ', s.last_name) LIKE ? OR " +
                    "s.student_id = ?) AND s.is_active = true " +
                    "ORDER BY s.first_name, s.last_name";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            String searchPattern = "%" + searchTerm + "%";
            pstmt.setString(1, searchPattern);
            pstmt.setString(2, searchPattern);
            pstmt.setString(3, searchPattern);

            // Try to parse as student ID
            try {
                int studentId = Integer.parseInt(searchTerm);
                pstmt.setInt(4, studentId);
            } catch (NumberFormatException e) {
                pstmt.setInt(4, -1); // Invalid ID that won't match
            }

            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                Student student = mapResultSetToStudent(rs);

                // Add class name
                try {
                    student.setClassName(rs.getString("class_name"));
                } catch (SQLException e) {
                    // Column might not exist
                }

                students.add(student);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return students;
    }

    private void updateClassEnrollment(int classId) {
        if (classId <= 0) return;

        String sql = "UPDATE classes SET current_enrollment = (SELECT COUNT(*) FROM students WHERE class_id = ? AND is_active = true) WHERE class_id = ?";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, classId);
            pstmt.setInt(2, classId);
            pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    private Student mapResultSetToStudent(ResultSet rs) throws SQLException {
        Student student = new Student();
        student.setStudentId(rs.getInt("student_id"));
        student.setFirstName(rs.getString("first_name"));
        student.setLastName(rs.getString("last_name"));
        student.setDateOfBirth(rs.getDate("date_of_birth"));
        student.setGender(rs.getString("gender"));
        student.setAddress(rs.getString("address"));
        student.setEmergencyContact(rs.getString("emergency_contact"));
        student.setEmergencyPhone(rs.getString("emergency_phone"));
        student.setClassId(rs.getInt("class_id"));
        student.setParentId(rs.getInt("parent_id"));
        student.setEnrollmentDate(rs.getDate("enrollment_date"));
        student.setActive(rs.getBoolean("is_active"));
        student.setCreatedAt(rs.getTimestamp("created_at"));
        return student;
    }

    /**
     * Get students who are not enrolled in any class
     */
    public List<Student> getStudentsNotInClass() {
        List<Student> students = new ArrayList<>();
        String sql = "SELECT * FROM students WHERE class_id IS NULL OR class_id = 0 ORDER BY first_name, last_name";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                students.add(mapResultSetToStudent(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return students;
    }

    /**
     * Enroll a student in a specific class
     */
    public boolean enrollStudentInClass(int studentId, int classId) {
        String sql = "UPDATE students SET class_id = ?, enrollment_date = CURRENT_DATE WHERE student_id = ?";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, classId);
            pstmt.setInt(2, studentId);

            boolean success = pstmt.executeUpdate() > 0;

            if (success) {
                // Update class enrollment count
                updateClassEnrollment(classId);
            }

            return success;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    /**
     * Remove a student from their current class
     */
    public boolean removeStudentFromClass(int studentId) {
        // First get the current class to update enrollment count
        Student student = getStudentById(studentId);
        if (student == null) return false;

        int oldClassId = student.getClassId();

        String sql = "UPDATE students SET class_id = NULL WHERE student_id = ?";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, studentId);

            boolean success = pstmt.executeUpdate() > 0;

            if (success && oldClassId > 0) {
                // Update old class enrollment count
                updateClassEnrollment(oldClassId);
            }

            return success;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    /**
     * Get students by class with additional details for teacher views
     */
    public List<Student> getStudentsByClassWithDetails(int classId) {
        List<Student> students = new ArrayList<>();
        String sql = "SELECT s.*, c.class_name, p.first_name as parent_first_name, p.last_name as parent_last_name " +
                    "FROM students s " +
                    "LEFT JOIN classes c ON s.class_id = c.class_id " +
                    "LEFT JOIN parents p ON s.parent_id = p.parent_id " +
                    "WHERE s.class_id = ? AND s.is_active = true " +
                    "ORDER BY s.first_name, s.last_name";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, classId);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                Student student = mapResultSetToStudent(rs);

                // Add additional details
                try {
                    student.setClassName(rs.getString("class_name"));
                } catch (SQLException e) {
                    // Column might not exist
                }

                // Set parent name if available
                String parentFirstName = rs.getString("parent_first_name");
                String parentLastName = rs.getString("parent_last_name");
                if (parentFirstName != null && parentLastName != null) {
                    student.setParentName(parentFirstName + " " + parentLastName);
                }


                students.add(student);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return students;
    }
}
