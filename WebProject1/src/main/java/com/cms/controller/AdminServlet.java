package com.cms.controller;

import com.cms.dao.CourseDAO;
import com.cms.dao.UserDAO;
import com.cms.model.User;
import com.cms.model.Course;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class AdminServlet extends HttpServlet {
    private CourseDAO courseDAO = new CourseDAO();
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        // Load teachers and courses for dashboard display
        List<User> teachers = userDAO.getAllTeachers();
        List<Course> courses = courseDAO.getAllCourses();
        req.setAttribute("teachers", teachers);
        req.setAttribute("courses", courses);

        req.getRequestDispatcher("/admin/dashboard.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String action = req.getParameter("action");

        try {
            if ("addCourse".equals(action)) {
                String courseName = req.getParameter("courseName");
                String syllabusPath = req.getParameter("syllabusPath"); // can be null
                courseDAO.addCourseWithSyllabus(courseName, syllabusPath);
            } 
            else if ("assignTeacher".equals(action)) {
                int courseId = Integer.parseInt(req.getParameter("courseId"));
                int teacherId = Integer.parseInt(req.getParameter("teacherId"));
                courseDAO.assignTeacher(courseId, teacherId);
            } 
            else if ("deleteCourse".equals(action)) {
                int courseId = Integer.parseInt(req.getParameter("courseId"));
                courseDAO.deleteCourse(courseId);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        res.sendRedirect("admin");
    }
}
