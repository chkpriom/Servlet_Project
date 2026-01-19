package com.cms.dao;

import com.cms.model.User;
import com.cms.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UserDAO {

    // Validate user login (case-insensitive for role)
    public User validateUser(String username, String password, String role) {
        String sql = "SELECT * FROM users WHERE username=? AND password=? AND LOWER(role)=LOWER(?)";
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, username);
            ps.setString(2, password);
            ps.setString(3, role);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                // Return User object
                return new User(
                        rs.getInt("id"),
                        rs.getString("username"),
                        rs.getString("role"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return null; // no match
    }

    // Get all teachers
    public List<User> getAllTeachers() {
        List<User> list = new ArrayList<>();
        String sql = "SELECT * FROM users WHERE LOWER(role)='teacher'";
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(new User(
                        rs.getInt("id"),
                        rs.getString("username"),
                        "teacher"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return list; // never null
    }

    // Register new user (for students and teachers)
    public boolean registerUser(String username, String password, String role) {
        // Check if username already exists
        if (usernameExists(username)) {
            return false;
        }

        String sql = "INSERT INTO users (username, password, role) VALUES (?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, username);
            ps.setString(2, password);
            ps.setString(3, role.toLowerCase());

            int rows = ps.executeUpdate();
            return rows > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // Check if username already exists
    private boolean usernameExists(String username) {
        String sql = "SELECT COUNT(*) FROM users WHERE username=?";
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, username);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getInt(1) > 0;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}
