package com.cms.dao;

import com.cms.model.Course;
import com.cms.model.User;
import com.cms.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class EnrollmentDAO {

    public void enrollStudent(int studentId, int courseId){
        String sql = "INSERT INTO enrollments(student_id, course_id) VALUES(?,?)";
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)){
            ps.setInt(1, studentId);
            ps.setInt(2, courseId);
            ps.executeUpdate();
        } catch(SQLException e){ e.printStackTrace(); }
    }

    public List<Course> getCoursesByStudent(int studentId){
        List<Course> list = new ArrayList<>();
        String sql = "SELECT c.* FROM courses c JOIN enrollments e ON c.id=e.course_id WHERE e.student_id=?";
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)){
            ps.setInt(1, studentId);
            ResultSet rs = ps.executeQuery();
            while(rs.next()){
                Integer tId = rs.getObject("teacher_id") == null ? null : rs.getInt("teacher_id");
                list.add(new Course(rs.getInt("id"), rs.getString("course_name"), tId, rs.getString("syllabus_path")));
            }
        }catch(SQLException e){ e.printStackTrace(); }
        return list;
    }

    public List<User> getStudentsByCourse(int courseId){
        List<User> list = new ArrayList<>();
        String sql = "SELECT u.* FROM users u JOIN enrollments e ON u.id=e.student_id WHERE e.course_id=?";
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)){
            ps.setInt(1, courseId);
            ResultSet rs = ps.executeQuery();
            while(rs.next()){
                list.add(new User(rs.getInt("id"), rs.getString("username"), rs.getString("role")));
            }
        }catch(SQLException e){ e.printStackTrace(); }
        return list;
    }
}
