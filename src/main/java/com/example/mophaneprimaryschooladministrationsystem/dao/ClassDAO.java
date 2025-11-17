package com.example.mophaneprimaryschooladministrationsystem.dao;

import com.example.mophaneprimaryschooladministrationsystem.model.SchoolClass;
import com.example.mophaneprimaryschooladministrationsystem.util.DatabaseUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ClassDAO {

    public boolean addClass(SchoolClass schoolClass) {
        String sql = "INSERT INTO classes (class_name, grade, teacher_id, capacity, description) VALUES (?, ?, ?, ?, ?)";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            pstmt.setString(1, schoolClass.getClassName());
            pstmt.setString(2, schoolClass.getGrade());
            pstmt.setInt(3, schoolClass.getTeacherId());
            pstmt.setInt(4, schoolClass.getCapacity());
            pstmt.setString(5, schoolClass.getDescription());

            int rowsAffected = pstmt.executeUpdate();

            if (rowsAffected > 0) {
                ResultSet generatedKeys = pstmt.getGeneratedKeys();
                if (generatedKeys.next()) {
                    schoolClass.setClassId(generatedKeys.getInt(1));
                }
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public SchoolClass getClassById(int classId) {
        String sql = "SELECT * FROM classes WHERE class_id = ?";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, classId);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                return mapResultSetToClass(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<SchoolClass> getAllClasses() {
        List<SchoolClass> classes = new ArrayList<>();
        String sql = "SELECT * FROM classes WHERE is_active = true ORDER BY grade, class_name";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                classes.add(mapResultSetToClass(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return classes;
    }

    public List<SchoolClass> getClassesByGrade(String grade) {
        List<SchoolClass> classes = new ArrayList<>();
        String sql = "SELECT * FROM classes WHERE grade = ? AND is_active = true ORDER BY class_name";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, grade);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                classes.add(mapResultSetToClass(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return classes;
    }

    public List<SchoolClass> getClassesByTeacher(int teacherId) {
        List<SchoolClass> classes = new ArrayList<>();
        String sql = "SELECT * FROM classes WHERE teacher_id = ? AND is_active = true ORDER BY grade, class_name";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, teacherId);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                classes.add(mapResultSetToClass(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return classes;
    }

    public boolean updateClass(SchoolClass schoolClass) {
        String sql = "UPDATE classes SET class_name = ?, grade = ?, teacher_id = ?, capacity = ?, description = ? WHERE class_id = ?";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, schoolClass.getClassName());
            pstmt.setString(2, schoolClass.getGrade());
            pstmt.setInt(3, schoolClass.getTeacherId());
            pstmt.setInt(4, schoolClass.getCapacity());
            pstmt.setString(5, schoolClass.getDescription());
            pstmt.setInt(6, schoolClass.getClassId());

            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean deleteClass(int classId) {
        String sql = "UPDATE classes SET is_active = false WHERE class_id = ?";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, classId);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<SchoolClass> searchClasses(String searchTerm) {
        List<SchoolClass> classes = new ArrayList<>();
        String sql = "SELECT * FROM classes WHERE (class_name LIKE ? OR grade LIKE ?) AND is_active = true ORDER BY grade, class_name";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            String searchPattern = "%" + searchTerm + "%";
            pstmt.setString(1, searchPattern);
            pstmt.setString(2, searchPattern);

            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                classes.add(mapResultSetToClass(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return classes;
    }

    public boolean assignSubjectToClass(int classId, int subjectId, int teacherId) {
        String sql = "INSERT INTO class_subjects (class_id, subject_id, teacher_id) VALUES (?, ?, ?) ON DUPLICATE KEY UPDATE teacher_id = ?";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, classId);
            pstmt.setInt(2, subjectId);
            pstmt.setInt(3, teacherId);
            pstmt.setInt(4, teacherId);

            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean removeSubjectFromClass(int classId, int subjectId) {
        String sql = "DELETE FROM class_subjects WHERE class_id = ? AND subject_id = ?";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, classId);
            pstmt.setInt(2, subjectId);

            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<String> getAvailableGrades() {
        List<String> grades = new ArrayList<>();
        String sql = "SELECT DISTINCT grade FROM classes WHERE is_active = true ORDER BY grade";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                grades.add(rs.getString("grade"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return grades;
    }

    private SchoolClass mapResultSetToClass(ResultSet rs) throws SQLException {
        SchoolClass schoolClass = new SchoolClass();
        schoolClass.setClassId(rs.getInt("class_id"));
        schoolClass.setClassName(rs.getString("class_name"));
        schoolClass.setGrade(rs.getString("grade"));
        schoolClass.setTeacherId(rs.getInt("teacher_id"));
        schoolClass.setCapacity(rs.getInt("capacity"));
        schoolClass.setCurrentEnrollment(rs.getInt("current_enrollment"));
        schoolClass.setDescription(rs.getString("description"));
        schoolClass.setActive(rs.getBoolean("is_active"));
        return schoolClass;
    }
}
