package com.cms.controller;

import com.cms.dao.CourseDAO;
import com.cms.dao.EnrollmentDAO;
import com.cms.model.Course;
import com.cms.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

/**
 * Servlet for teacher operations:
 * - View assigned courses
 * - View enrolled students in a course
 */
//@WebServlet("/teacher")   // <-- Change mapping if needed
public class TeacherServlet extends HttpServlet {

    private CourseDAO courseDAO;
    private EnrollmentDAO enrollmentDAO;

    @Override
    public void init() throws ServletException {
        // Initialize DAOs once per servlet
        courseDAO = new CourseDAO();
        enrollmentDAO = new EnrollmentDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        // Check login
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        // Check role
        if (user.getRole() == null || !"teacher".equals(user.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        // 1) Load teacher’s courses
        List<Course> myCourses = courseDAO.getCoursesByTeacherId(user.getId());
        req.setAttribute("myCourses", myCourses);

        // 2) If courseId parameter is given, load students for that course
        String cid = req.getParameter("courseId");
        if (cid != null && !cid.trim().isEmpty()) {
            try {
                int courseId = Integer.parseInt(cid.trim());

                List<User> students = enrollmentDAO.getStudentsByCourse(courseId);
                req.setAttribute("students", students);

                Course selected = courseDAO.findById(courseId);
                req.setAttribute("selectedCourse", selected);

            } catch (NumberFormatException e) {
                req.setAttribute("error", "Invalid course id");
            }
        }

        // Forward to JSP
        req.getRequestDispatcher("/teacher/dashboard.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        // POST behaves same as GET
        doGet(req, resp);
    }
}
