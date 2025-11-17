package com.example.mophaneprimaryschooladministrationsystem.controller;

import com.example.mophaneprimaryschooladministrationsystem.dao.ParentDAO;
import com.example.mophaneprimaryschooladministrationsystem.dao.UserDAO;
import com.example.mophaneprimaryschooladministrationsystem.model.Parent;
import com.example.mophaneprimaryschooladministrationsystem.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/register")
public class RegistrationServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();
    private ParentDAO parentDAO = new ParentDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");

        // Validate input
        if (username == null || email == null || password == null ||
            firstName == null || lastName == null ||
            username.trim().isEmpty() || email.trim().isEmpty() ||
            password.trim().isEmpty() || firstName.trim().isEmpty() ||
            lastName.trim().isEmpty()) {

            request.setAttribute("errorMessage", "All required fields must be filled");
            preserveFormData(request, username, email, firstName, lastName, phone, address);
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        // Validate password confirmation
        if (!password.equals(confirmPassword)) {
            request.setAttribute("errorMessage", "Passwords do not match");
            preserveFormData(request, username, email, firstName, lastName, phone, address);
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        // Validate password strength
        if (password.length() < 6) {
            request.setAttribute("errorMessage", "Password must be at least 6 characters long");
            preserveFormData(request, username, email, firstName, lastName, phone, address);
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        // Check if username already exists
        if (userDAO.isUsernameExists(username)) {
            request.setAttribute("errorMessage", "Username already exists");
            preserveFormData(request, username, email, firstName, lastName, phone, address);
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        // Check if email already exists
        if (userDAO.isEmailExists(email)) {
            request.setAttribute("errorMessage", "Email already exists");
            preserveFormData(request, username, email, firstName, lastName, phone, address);
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        // Create user and parent
        User user = new User(username, email, password, "PARENT");
        if (userDAO.createUser(user)) {
            Parent parent = new Parent(user.getUserId(), firstName, lastName, phone, address);
            if (parentDAO.createParent(parent)) {
                request.setAttribute("successMessage", "Registration successful! Please login with your credentials.");
                request.getRequestDispatcher("/login.jsp").forward(request, response);
            } else {
                request.setAttribute("errorMessage", "Failed to create parent profile");
                preserveFormData(request, username, email, firstName, lastName, phone, address);
                request.getRequestDispatcher("/register.jsp").forward(request, response);
            }
        } else {
            request.setAttribute("errorMessage", "Failed to create user account");
            preserveFormData(request, username, email, firstName, lastName, phone, address);
            request.getRequestDispatcher("/register.jsp").forward(request, response);
        }
    }

    private void preserveFormData(HttpServletRequest request, String username, String email,
                                String firstName, String lastName, String phone, String address) {
        request.setAttribute("username", username);
        request.setAttribute("email", email);
        request.setAttribute("firstName", firstName);
        request.setAttribute("lastName", lastName);
        request.setAttribute("phone", phone);
        request.setAttribute("address", address);
    }
}
