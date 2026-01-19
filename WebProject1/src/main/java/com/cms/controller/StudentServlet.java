package com.cms.controller;

import com.cms.dao.EnrollmentDAO;
import com.cms.dao.CourseDAO;
import com.cms.model.User;
import com.cms.model.Course;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class StudentServlet extends HttpServlet {
    private EnrollmentDAO enrollmentDAO = new EnrollmentDAO();
    private CourseDAO courseDAO = new CourseDAO(); // to get enrolled courses

    // Handles GET request (dashboard)
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            res.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        // Get courses the student is enrolled in
        List<Course> enrolledCourses = enrollmentDAO.getCoursesByStudent(user.getId());
        req.setAttribute("enrolledCourses", enrolledCourses);

        // Get all available courses for enrollment
        List<Course> allCourses = courseDAO.getAllCourses();
        req.setAttribute("allCourses", allCourses);

        req.getRequestDispatcher("/student/dashboard.jsp").forward(req, res);
    }

    // Handles POST request (enroll in a course)
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            res.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        try {
            int courseId = Integer.parseInt(req.getParameter("courseId"));
            enrollmentDAO.enrollStudent(user.getId(), courseId);
            req.setAttribute("message", "Enrolled successfully!");
        } catch (Exception e) {
            req.setAttribute("error", "Enrollment failed: " + e.getMessage());
        }

        // Reload dashboard after enrollment
        doGet(req, res);
    }
}
