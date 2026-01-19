package com.cms.controller;

import com.cms.dao.UserDAO;
import com.cms.model.User;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class LoginServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String role = req.getParameter("role");           // role from form
        String username = req.getParameter("username");
        String password = req.getParameter("password");

        // Validate user with role (case-insensitive)
        User user = userDAO.validateUser(username, password, role);

        if (user != null) {
            HttpSession session = req.getSession();
            session.setAttribute("user", user);

            // Redirect based on role (convert to lowercase to be safe)
            switch (user.getRole().toLowerCase()) {
                case "admin":
                    res.sendRedirect(req.getContextPath() + "/admin");
                    break;
                case "teacher":
                    res.sendRedirect(req.getContextPath() + "/teacher");
                    break;
                case "student":
                    res.sendRedirect(req.getContextPath() + "/student");
                    break;
                default:
                    req.setAttribute("error", "Invalid role");
                    req.getRequestDispatcher("login.jsp").forward(req, res);
            }
        } else {
            req.setAttribute("error", "Invalid credentials or role");
            req.getRequestDispatcher("login.jsp").forward(req, res);
        }
    }
}
