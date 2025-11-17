package com.example.mophaneprimaryschooladministrationsystem.controller;

import com.example.mophaneprimaryschooladministrationsystem.dao.UserDAO;
import com.example.mophaneprimaryschooladministrationsystem.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Check for remembered user cookie
        Cookie[] cookies = request.getCookies();
        if (cookies != null) {
            for (Cookie cookie : cookies) {
                if ("rememberedUser".equals(cookie.getName())) {
                    request.setAttribute("rememberedUsername", cookie.getValue());
                    break;
                }
            }
        }

        request.getRequestDispatcher("/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String rememberMe = request.getParameter("rememberMe");

        if (username == null || password == null || username.trim().isEmpty() || password.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Username and password are required");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
            return;
        }

        User user = userDAO.authenticate(username, password);

        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            session.setAttribute("userRole", user.getRole());
            session.setAttribute("userId", user.getUserId());
            session.setAttribute("isLoggedIn", true); // Flag for session state
            session.removeAttribute("hasLoggedOut"); // Clear logout flag if present

            // Handle Remember Me functionality
            if ("on".equals(rememberMe)) {
                Cookie userCookie = new Cookie("rememberedUser", username);
                userCookie.setMaxAge(7 * 24 * 60 * 60); // 7 days
                userCookie.setPath("/");
                response.addCookie(userCookie);
            } else {
                // Clear remember me cookie if unchecked
                Cookie userCookie = new Cookie("rememberedUser", "");
                userCookie.setMaxAge(0);
                userCookie.setPath("/");
                response.addCookie(userCookie);
            }

            response.sendRedirect(request.getContextPath() + "/dashboard");
        } else {
            request.setAttribute("errorMessage", "Invalid username or password");
            request.setAttribute("username", username); // Keep username in form
            request.getRequestDispatcher("/login.jsp").forward(request, response);
        }
    }
}
