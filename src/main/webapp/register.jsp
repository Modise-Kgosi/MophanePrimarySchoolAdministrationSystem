<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="title" value="Register" scope="request"/>
<jsp:include page="/common/header.jsp">
    <jsp:param name="title" value="Register"/>
</jsp:include>

<div class="register-container py-5">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-8 col-md-10">
                <div class="card">
                    <div class="card-header text-center">
                        <h4 class="mb-0">
                            <i class="fas fa-user-plus"></i>
                            Parent Registration
                        </h4>
                        <p class="mb-0 mt-2 opacity-75">Create your account to track your child's progress</p>
                    </div>
                    <div class="card-body p-4">

                        <!-- Display error message -->
                        <c:if test="${not empty errorMessage}">
                            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                <i class="fas fa-exclamation-triangle"></i> ${errorMessage}
                                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                            </div>
                        </c:if>

                        <form action="register" method="post" novalidate id="registrationForm">
                            <div class="row">
                                <!-- Account Information Section -->
                                <div class="col-12 mb-4">
                                    <h5 class="text-primary-custom border-bottom pb-2">
                                        <i class="fas fa-user-cog"></i> Account Information
                                    </h5>
                                </div>

                                <div class="col-md-6 mb-3">
                                    <label for="username" class="form-label">
                                        <i class="fas fa-user"></i> Username <span class="text-danger">*</span>
                                    </label>
                                    <input type="text"
                                           class="form-control"
                                           id="username"
                                           name="username"
                                           value="${username}"
                                           placeholder="Choose a username"
                                           required>
                                    <div class="invalid-feedback">
                                        Please choose a username.
                                    </div>
                                    <small class="form-text text-muted">
                                        Username must be unique and will be used for login
                                    </small>
                                </div>

                                <div class="col-md-6 mb-3">
                                    <label for="email" class="form-label">
                                        <i class="fas fa-envelope"></i> Email Address <span class="text-danger">*</span>
                                    </label>
                                    <input type="email"
                                           class="form-control"
                                           id="email"
                                           name="email"
                                           value="${email}"
                                           placeholder="your.email@example.com"
                                           required>
                                    <div class="invalid-feedback">
                                        Please provide a valid email address.
                                    </div>
                                </div>

                                <div class="col-md-6 mb-3">
                                    <label for="password" class="form-label">
                                        <i class="fas fa-lock"></i> Password <span class="text-danger">*</span>
                                    </label>
                                    <div class="input-group">
                                        <input type="password"
                                               class="form-control"
                                               id="password"
                                               name="password"
                                               placeholder="Create a strong password"
                                               minlength="6"
                                               required>
                                        <button class="btn btn-outline-secondary" type="button" id="togglePassword">
                                            <i class="fas fa-eye"></i>
                                        </button>
                                    </div>
                                    <div class="invalid-feedback">
                                        Password must be at least 6 characters long.
                                    </div>
                                </div>

                                <div class="col-md-6 mb-3">
                                    <label for="confirmPassword" class="form-label">
                                        <i class="fas fa-lock"></i> Confirm Password <span class="text-danger">*</span>
                                    </label>
                                    <input type="password"
                                           class="form-control"
                                           id="confirmPassword"
                                           name="confirmPassword"
                                           placeholder="Confirm your password"
                                           required>
                                    <div class="invalid-feedback">
                                        Passwords do not match.
                                    </div>
                                </div>

                                <!-- Personal Information Section -->
                                <div class="col-12 mb-4 mt-3">
                                    <h5 class="text-primary-custom border-bottom pb-2">
                                        <i class="fas fa-user"></i> Personal Information
                                    </h5>
                                </div>

                                <div class="col-md-6 mb-3">
                                    <label for="firstName" class="form-label">
                                        <i class="fas fa-user"></i> First Name <span class="text-danger">*</span>
                                    </label>
                                    <input type="text"
                                           class="form-control"
                                           id="firstName"
                                           name="firstName"
                                           value="${firstName}"
                                           placeholder="Your first name"
                                           required>
                                    <div class="invalid-feedback">
                                        Please enter your first name.
                                    </div>
                                </div>

                                <div class="col-md-6 mb-3">
                                    <label for="lastName" class="form-label">
                                        <i class="fas fa-user"></i> Last Name <span class="text-danger">*</span>
                                    </label>
                                    <input type="text"
                                           class="form-control"
                                           id="lastName"
                                           name="lastName"
                                           value="${lastName}"
                                           placeholder="Your last name"
                                           required>
                                    <div class="invalid-feedback">
                                        Please enter your last name.
                                    </div>
                                </div>

                                <div class="col-md-6 mb-3">
                                    <label for="phone" class="form-label">
                                        <i class="fas fa-phone"></i> Phone Number
                                    </label>
                                    <input type="tel"
                                           class="form-control"
                                           id="phone"
                                           name="phone"
                                           value="${phone}"
                                           placeholder="+267 XX XXX XXX">
                                    <small class="form-text text-muted">
                                        Optional: Include country code for international numbers
                                    </small>
                                </div>

                                <div class="col-md-6 mb-3">
                                    <label for="address" class="form-label">
                                        <i class="fas fa-map-marker-alt"></i> Address
                                    </label>
                                    <textarea class="form-control"
                                              id="address"
                                              name="address"
                                              rows="3"
                                              placeholder="Your residential address">${address}</textarea>
                                </div>
                            </div>

                            <!-- Terms and Conditions -->
                            <div class="row mt-3">
                                <div class="col-12">
                                    <div class="form-check">
                                        <input class="form-check-input"
                                               type="checkbox"
                                               id="termsAccepted"
                                               required>
                                        <label class="form-check-label" for="termsAccepted">
                                            I agree to the <a href="#" class="text-primary-custom">Terms and Conditions</a>
                                            and <a href="#" class="text-primary-custom">Privacy Policy</a> <span class="text-danger">*</span>
                                        </label>
                                        <div class="invalid-feedback">
                                            You must accept the terms and conditions.
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="row mt-4">
                                <div class="col-12">
                                    <div class="d-grid gap-2">
                                        <button type="submit" class="btn btn-primary btn-lg">
                                            <i class="fas fa-user-plus"></i> Create Account
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </form>

                        <hr class="my-4">

                        <div class="text-center">
                            <p class="mb-0">Already have an account?</p>
                            <a href="login" class="btn btn-outline-primary">
                                <i class="fas fa-sign-in-alt"></i> Sign In
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    // Toggle password visibility
    document.getElementById('togglePassword').addEventListener('click', function() {
        const passwordField = document.getElementById('password');
        const icon = this.querySelector('i');

        if (passwordField.type === 'password') {
            passwordField.type = 'text';
            icon.classList.remove('fa-eye');
            icon.classList.add('fa-eye-slash');
        } else {
            passwordField.type = 'password';
            icon.classList.remove('fa-eye-slash');
            icon.classList.add('fa-eye');
        }
    });

    // Form validation
    document.getElementById('registrationForm').addEventListener('submit', function(e) {
        const password = document.getElementById('password').value;
        const confirmPassword = document.getElementById('confirmPassword').value;
        const confirmPasswordField = document.getElementById('confirmPassword');

        // Password confirmation validation
        if (password !== confirmPassword) {
            confirmPasswordField.classList.add('is-invalid');
            confirmPasswordField.setCustomValidity('Passwords do not match');
            e.preventDefault();
        } else {
            confirmPasswordField.classList.remove('is-invalid');
            confirmPasswordField.setCustomValidity('');
        }
    });

    // Real-time password confirmation validation
    document.getElementById('confirmPassword').addEventListener('input', function() {
        const password = document.getElementById('password').value;
        const confirmPassword = this.value;

        if (password !== confirmPassword && confirmPassword !== '') {
            this.classList.add('is-invalid');
            this.setCustomValidity('Passwords do not match');
        } else {
            this.classList.remove('is-invalid');
            this.setCustomValidity('');
        }
    });

    // Auto-focus on first field
    document.addEventListener('DOMContentLoaded', function() {
        document.getElementById('username').focus();
    });
</script>

<jsp:include page="/common/footer.jsp"/>
