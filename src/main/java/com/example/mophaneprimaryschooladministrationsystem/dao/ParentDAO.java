package com.example.mophaneprimaryschooladministrationsystem.dao;

import com.example.mophaneprimaryschooladministrationsystem.model.Parent;
import com.example.mophaneprimaryschooladministrationsystem.util.DatabaseUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ParentDAO {

    public boolean createParent(Parent parent) {
        String sql = "INSERT INTO parents (user_id, first_name, last_name, phone, address) VALUES (?, ?, ?, ?, ?)";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            stmt.setInt(1, parent.getUserId());
            stmt.setString(2, parent.getFirstName());
            stmt.setString(3, parent.getLastName());
            stmt.setString(4, parent.getPhone());
            stmt.setString(5, parent.getAddress());

            int affectedRows = stmt.executeUpdate();
            if (affectedRows > 0) {
                ResultSet generatedKeys = stmt.getGeneratedKeys();
                if (generatedKeys.next()) {
                    parent.setParentId(generatedKeys.getInt(1));
                }
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public Parent getParentById(int parentId) {
        String sql = "SELECT * FROM parents WHERE parent_id = ?";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, parentId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return mapResultSetToParent(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public Parent getParentByUserId(int userId) {
        String sql = "SELECT * FROM parents WHERE user_id = ?";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, userId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return mapResultSetToParent(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Parent> getAllParents() {
        List<Parent> parents = new ArrayList<>();
        String sql = "SELECT * FROM parents ORDER BY last_name, first_name";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                parents.add(mapResultSetToParent(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return parents;
    }

    public boolean updateParent(Parent parent) {
        String sql = "UPDATE parents SET first_name = ?, last_name = ?, phone = ?, address = ? WHERE parent_id = ?";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, parent.getFirstName());
            stmt.setString(2, parent.getLastName());
            stmt.setString(3, parent.getPhone());
            stmt.setString(4, parent.getAddress());
            stmt.setInt(5, parent.getParentId());

            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<Parent> searchParents(String searchTerm) {
        List<Parent> parents = new ArrayList<>();
        String sql = "SELECT * FROM parents WHERE (first_name LIKE ? OR last_name LIKE ? OR phone LIKE ?) ORDER BY last_name, first_name";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            String searchPattern = "%" + searchTerm + "%";
            stmt.setString(1, searchPattern);
            stmt.setString(2, searchPattern);
            stmt.setString(3, searchPattern);

            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                parents.add(mapResultSetToParent(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return parents;
    }

    private Parent mapResultSetToParent(ResultSet rs) throws SQLException {
        Parent parent = new Parent();
        parent.setParentId(rs.getInt("parent_id"));
        parent.setUserId(rs.getInt("user_id"));
        parent.setFirstName(rs.getString("first_name"));
        parent.setLastName(rs.getString("last_name"));
        parent.setPhone(rs.getString("phone"));
        parent.setAddress(rs.getString("address"));
        return parent;
    }
}
