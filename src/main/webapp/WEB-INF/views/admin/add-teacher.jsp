<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="title" value="Add Teacher" scope="request"/>
<jsp:include page="/common/header.jsp">
    <jsp:param name="title" value="Add Teacher"/>
</jsp:include>

<div class="container-fluid py-4">
    <div class="row">
        <!-- Breadcrumb -->
        <div class="col-12 mb-4">
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/admin/teachers">Teachers</a></li>
                    <li class="breadcrumb-item active">Add Teacher</li>
                </ol>
            </nav>
        </div>
    </div>

    <div class="row justify-content-center">
        <div class="col-xl-8 col-lg-10">
            <!-- Header -->
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h2 class="fw-bold text-primary mb-1">
                        <i class="fas fa-chalkboard-teacher me-2"></i>Add New Teacher
                    </h2>
                    <p class="text-muted mb-0">Enter teacher information to create a new teacher account and profile</p>
                </div>
                <a href="${pageContext.request.contextPath}/admin/teachers" class="btn btn-outline-secondary">
                    <i class="fas fa-arrow-left me-2"></i>Back to Teachers
                </a>
            </div>

            <!-- Add Teacher Form -->
            <div class="card shadow-sm">
                <div class="card-header bg-primary text-white">
                    <h5 class="card-title mb-0">
                        <i class="fas fa-info-circle me-2"></i>Teacher Information
                    </h5>
                </div>
                <div class="card-body p-4">
                    <form action="${pageContext.request.contextPath}/admin/teacher/add" method="post" id="addTeacherForm">

                        <!-- Account Information Section -->
                        <div class="row mb-4">
                            <div class="col-12">
                                <h6 class="fw-bold text-secondary mb-3 border-bottom pb-2">
                                    <i class="fas fa-key me-2"></i>Account Information
                                </h6>
                            </div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="username" class="form-label fw-semibold">
                                    Username <span class="text-danger">*</span>
                                </label>
                                <input type="text" class="form-control" id="username" name="username"
                                       required maxlength="50" placeholder="Enter username">
                                <div class="form-text">Username for login (must be unique)</div>
                                <div class="invalid-feedback">
                                    Please provide a valid username.
                                </div>
                            </div>
                            <div class="col-md-6">
                                <label for="email" class="form-label fw-semibold">
                                    Email Address <span class="text-danger">*</span>
                                </label>
                                <input type="email" class="form-control" id="email" name="email"
                                       required maxlength="100" placeholder="Enter email address">
                                <div class="form-text">Official email address</div>
                                <div class="invalid-feedback">
                                    Please provide a valid email address.
                                </div>
                            </div>
                        </div>

                        <div class="row mb-4">
                            <div class="col-md-6">
                                <label for="password" class="form-label fw-semibold">
                                    Password <span class="text-danger">*</span>
                                </label>
                                <div class="input-group">
                                    <input type="password" class="form-control" id="password" name="password"
                                           required minlength="6" placeholder="Enter password">
                                    <button class="btn btn-outline-secondary" type="button" id="togglePassword">
                                        <i class="fas fa-eye"></i>
                                    </button>
                                </div>
                                <div class="form-text">Minimum 6 characters required</div>
                                <div class="invalid-feedback">
                                    Password must be at least 6 characters long.
                                </div>
                            </div>
                            <div class="col-md-6">
                                <label for="confirmPassword" class="form-label fw-semibold">
                                    Confirm Password <span class="text-danger">*</span>
                                </label>
                                <input type="password" class="form-control" id="confirmPassword" name="confirmPassword"
                                       required minlength="6" placeholder="Confirm password">
                                <div class="form-text">Re-enter the password</div>
                                <div class="invalid-feedback">
                                    Passwords do not match.
                                </div>
                            </div>
                        </div>

                        <!-- Personal Information Section -->
                        <div class="row mb-4">
                            <div class="col-12">
                                <h6 class="fw-bold text-secondary mb-3 border-bottom pb-2">
                                    <i class="fas fa-user me-2"></i>Personal Information
                                </h6>
                            </div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="firstName" class="form-label fw-semibold">
                                    First Name <span class="text-danger">*</span>
                                </label>
                                <input type="text" class="form-control" id="firstName" name="firstName"
                                       required maxlength="50" placeholder="Enter first name">
                                <div class="invalid-feedback">
                                    Please provide a valid first name.
                                </div>
                            </div>
                            <div class="col-md-6">
                                <label for="lastName" class="form-label fw-semibold">
                                    Last Name <span class="text-danger">*</span>
                                </label>
                                <input type="text" class="form-control" id="lastName" name="lastName"
                                       required maxlength="50" placeholder="Enter last name">
                                <div class="invalid-feedback">
                                    Please provide a valid last name.
                                </div>
                            </div>
                        </div>

                        <div class="row mb-4">
                            <div class="col-md-6">
                                <label for="phone" class="form-label fw-semibold">Phone Number</label>
                                <input type="tel" class="form-control" id="phone" name="phone"
                                       maxlength="15" placeholder="Enter phone number">
                                <div class="form-text">Contact phone number</div>
                            </div>
                        </div>

                        <!-- Professional Information Section -->
                        <div class="row mb-4">
                            <div class="col-12">
                                <h6 class="fw-bold text-secondary mb-3 border-bottom pb-2">
                                    <i class="fas fa-briefcase me-2"></i>Professional Information
                                </h6>
                            </div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="qualification" class="form-label fw-semibold">
                                    Qualification <span class="text-danger">*</span>
                                </label>
                                <select class="form-select" id="qualification" name="qualification" required>
                                    <option value="">Select Qualification</option>
                                    <option value="Certificate in Primary Education">Certificate in Primary Education</option>
                                    <option value="Diploma in Primary Education">Diploma in Primary Education</option>
                                    <option value="Bachelor of Education">Bachelor of Education</option>
                                    <option value="Bachelor of Arts in Education">Bachelor of Arts in Education</option>
                                    <option value="Bachelor of Science in Education">Bachelor of Science in Education</option>
                                    <option value="Master of Education">Master of Education</option>
                                    <option value="Other">Other</option>
                                </select>
                                <div class="invalid-feedback">
                                    Please select a qualification.
                                </div>
                            </div>
                            <div class="col-md-6">
                                <label for="department" class="form-label fw-semibold">
                                    Department/Subject Area <span class="text-danger">*</span>
                                </label>
                                <select class="form-select" id="department" name="department" required>
                                    <option value="">Select Department</option>
                                    <option value="Mathematics">Mathematics</option>
                                    <option value="English">English</option>
                                    <option value="Science">Science</option>
                                    <option value="Social Studies">Social Studies</option>
                                    <option value="Physical Education">Physical Education</option>
                                    <option value="Arts and Crafts">Arts and Crafts</option>
                                    <option value="Music">Music</option>
                                    <option value="General Studies">General Studies</option>
                                    <option value="Administration">Administration</option>
                                </select>
                                <div class="invalid-feedback">
                                    Please select a department.
                                </div>
                            </div>
                        </div>

                        <div class="row mb-4">
                            <div class="col-md-6">
                                <label for="salary" class="form-label fw-semibold">Monthly Salary</label>
                                <div class="input-group">
                                    <span class="input-group-text">P</span>
                                    <input type="number" class="form-control" id="salary" name="salary"
                                           min="0" step="0.01" placeholder="0.00">
                                    <span class="input-group-text">.00</span>
                                </div>
                                <div class="form-text">Monthly salary in Pula (BWP)</div>
                            </div>
                        </div>

                        <!-- Form Actions -->
                        <div class="row">
                            <div class="col-12">
                                <hr class="my-4">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div class="form-text text-muted">
                                        <i class="fas fa-info-circle me-1"></i>
                                        Fields marked with <span class="text-danger">*</span> are required
                                    </div>
                                    <div>
                                        <button type="reset" class="btn btn-outline-secondary me-2">
                                            <i class="fas fa-undo me-2"></i>Reset
                                        </button>
                                        <button type="submit" class="btn btn-primary">
                                            <i class="fas fa-save me-2"></i>Add Teacher
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Custom JavaScript for form validation and enhancements -->
<script>
document.addEventListener('DOMContentLoaded', function() {
    const form = document.getElementById('addTeacherForm');
    const password = document.getElementById('password');
    const confirmPassword = document.getElementById('confirmPassword');
    const togglePassword = document.getElementById('togglePassword');
    const username = document.getElementById('username');
    const email = document.getElementById('email');

    // Toggle password visibility
    togglePassword.addEventListener('click', function() {
        const type = password.type === 'password' ? 'text' : 'password';
        password.type = type;
        confirmPassword.type = type;

        this.querySelector('i').classList.toggle('fa-eye');
        this.querySelector('i').classList.toggle('fa-eye-slash');
    });

    // Password confirmation validation
    function validatePasswordMatch() {
        if (confirmPassword.value !== password.value) {
            confirmPassword.classList.add('is-invalid');
            confirmPassword.classList.remove('is-valid');
            return false;
        } else if (confirmPassword.value && password.value) {
            confirmPassword.classList.remove('is-invalid');
            confirmPassword.classList.add('is-valid');
            return true;
        }
        return true;
    }

    password.addEventListener('input', validatePasswordMatch);
    confirmPassword.addEventListener('input', validatePasswordMatch);

    // Username validation (alphanumeric and underscore only)
    username.addEventListener('input', function() {
        const validUsername = /^[a-zA-Z0-9_]+$/.test(this.value);
        if (this.value && !validUsername) {
            this.classList.add('is-invalid');
            this.classList.remove('is-valid');
        } else if (this.value) {
            this.classList.remove('is-invalid');
            this.classList.add('is-valid');
        }
    });

    // Form validation
    form.addEventListener('submit', function(event) {
        let isValid = true;

        // Validate required fields
        const requiredFields = form.querySelectorAll('[required]');
        requiredFields.forEach(function(field) {
            if (!field.value.trim()) {
                field.classList.add('is-invalid');
                isValid = false;
            } else {
                field.classList.remove('is-invalid');
                field.classList.add('is-valid');
            }
        });

        // Validate password match
        if (!validatePasswordMatch()) {
            isValid = false;
        }

        // Validate username format
        const validUsername = /^[a-zA-Z0-9_]+$/.test(username.value);
        if (username.value && !validUsername) {
            username.classList.add('is-invalid');
            isValid = false;
        }

        // Validate email format
        const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (email.value && !emailPattern.test(email.value)) {
            email.classList.add('is-invalid');
            isValid = false;
        }

        if (!isValid) {
            event.preventDefault();
            event.stopPropagation();

            // Show first invalid field
            const firstInvalid = form.querySelector('.is-invalid');
            if (firstInvalid) {
                firstInvalid.focus();
                firstInvalid.scrollIntoView({ behavior: 'smooth', block: 'center' });
            }
        }
    });

    // Real-time validation
    const inputs = form.querySelectorAll('input, select, textarea');
    inputs.forEach(function(input) {
        input.addEventListener('blur', function() {
            if (this.hasAttribute('required') && !this.value.trim()) {
                this.classList.add('is-invalid');
                this.classList.remove('is-valid');
            } else if (this.value.trim()) {
                this.classList.remove('is-invalid');
                this.classList.add('is-valid');
            }
        });

        input.addEventListener('input', function() {
            if (this.classList.contains('is-invalid') && this.value.trim()) {
                this.classList.remove('is-invalid');
                this.classList.add('is-valid');
            }
        });
    });
});
</script>

<jsp:include page="/common/footer.jsp"/>
