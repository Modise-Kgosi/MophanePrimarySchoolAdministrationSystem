package com.example.mophaneprimaryschooladministrationsystem.controller;

import com.example.mophaneprimaryschooladministrationsystem.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);


        if (session == null || session.getAttribute("user") == null) {
            response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
            response.setHeader("Pragma", "no-cache");
            response.setDateHeader("Expires", 0);
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        // User is authenticated - allow normal caching
        response.setHeader("Cache-Control", "private, must-revalidate");

        User user = (User) session.getAttribute("user");
        String userRole = user.getRole();

        // Redirect to appropriate dashboard based on role using new servlet structure
        switch (userRole) {
            case "ADMIN":
                response.sendRedirect(request.getContextPath() + "/admin/dashboard");
                break;
            case "TEACHER":
                response.sendRedirect(request.getContextPath() + "/teacher/dashboard");
                break;
            case "PARENT":
                response.sendRedirect(request.getContextPath() + "/parent/dashboard");
                break;
            default:
                session.invalidate();
                response.sendRedirect(request.getContextPath() + "/login.jsp");
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
