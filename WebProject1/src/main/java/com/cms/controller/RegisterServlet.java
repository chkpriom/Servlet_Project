package com.cms.controller;

import com.cms.dao.UserDAO;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

/**
 * Servlet for handling user registration
 * Allows students and teachers to create new accounts
 */
public class RegisterServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String username = req.getParameter("username");
        String password = req.getParameter("password");
        String confirmPassword = req.getParameter("confirmPassword");
        String role = req.getParameter("role");

        // Validate inputs
        if (username == null || username.trim().isEmpty() ||
                password == null || password.trim().isEmpty() ||
                role == null || role.trim().isEmpty()) {

            req.setAttribute("error", "All fields are required");
            req.getRequestDispatcher("register.jsp").forward(req, res);
            return;
        }

        // Check password confirmation
        if (!password.equals(confirmPassword)) {
            req.setAttribute("error", "Passwords do not match");
            req.getRequestDispatcher("register.jsp").forward(req, res);
            return;
        }

        // Only allow student and teacher registration
        if (!role.equalsIgnoreCase("student") && !role.equalsIgnoreCase("teacher")) {
            req.setAttribute("error", "Invalid role selected");
            req.getRequestDispatcher("register.jsp").forward(req, res);
            return;
        }

        // Attempt to register user
        boolean success = userDAO.registerUser(username, password, role);

        if (success) {
            req.setAttribute("success", "Registration successful! Please login.");
            req.getRequestDispatcher("login.jsp").forward(req, res);
        } else {
            req.setAttribute("error", "Registration failed. Username may already exist.");
            req.getRequestDispatcher("register.jsp").forward(req, res);
        }
    }
}
