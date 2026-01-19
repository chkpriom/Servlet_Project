package com.cms.dao;

import com.cms.model.Course;
import com.cms.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CourseDAO {

    public void addCourse(String courseName) {
        String sql = "INSERT INTO courses(course_name) VALUES(?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, courseName);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void addCourseWithSyllabus(String courseName, String syllabusPath) {
        String sql = "INSERT INTO courses(course_name, syllabus_path) VALUES(?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, courseName);
            ps.setString(2, syllabusPath);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void assignTeacher(int courseId, int teacherId) {
        String sql = "UPDATE courses SET teacher_id=? WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, teacherId);
            ps.setInt(2, courseId);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void deleteCourse(int courseId) {
        String sql = "DELETE FROM courses WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, courseId);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<Course> getAllCourses() {
        List<Course> list = new ArrayList<>();
        String sql = "SELECT * FROM courses";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Integer tId = rs.getObject("teacher_id") == null ? null : rs.getInt("teacher_id");
                list.add(new Course(
                        rs.getInt("id"),
                        rs.getString("course_name"),
                        tId,
                        rs.getString("syllabus_path")
                ));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    /** ✅ FIX: Get course by id (used in TeacherServlet) */
    public Course findById(int id) {
        String sql = "SELECT * FROM courses WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Integer tId = rs.getObject("teacher_id") == null ? null : rs.getInt("teacher_id");
                return new Course(
                        rs.getInt("id"),
                        rs.getString("course_name"),
                        tId,
                        rs.getString("syllabus_path")
                );
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    /** ✅ FIX: Get courses assigned to a specific teacher */
    public List<Course> getCoursesByTeacherId(int teacherId) {
        List<Course> list = new ArrayList<>();
        String sql = "SELECT * FROM courses WHERE teacher_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, teacherId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Course(
                        rs.getInt("id"),
                        rs.getString("course_name"),
                        teacherId,
                        rs.getString("syllabus_path")
                ));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}
