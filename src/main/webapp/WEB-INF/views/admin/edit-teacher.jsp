<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="title" value="Edit Teacher" scope="request"/>
<jsp:include page="/common/header.jsp">
    <jsp:param name="title" value="Edit Teacher"/>
</jsp:include>

<div class="container-fluid py-4">
    <div class="row">
        <!-- Breadcrumb -->
        <div class="col-12 mb-4">
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/admin/teachers">Teachers</a></li>
                    <li class="breadcrumb-item active">Edit Teacher</li>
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
                        <i class="fas fa-chalkboard-teacher me-2"></i>Edit Teacher
                    </h2>
                    <p class="text-muted mb-0">Update teacher profile information</p>
                </div>
                <a href="${pageContext.request.contextPath}/admin/teachers" class="btn btn-outline-secondary">
                    <i class="fas fa-arrow-left me-2"></i>Back to Teachers
                </a>
            </div>

            <!-- Edit Teacher Form -->
            <div class="card shadow-sm">
                <div class="card-header bg-primary text-white">
                    <h5 class="card-title mb-0">
                        <i class="fas fa-info-circle me-2"></i>Teacher Information
                    </h5>
                </div>
                <div class="card-body p-4">
                    <form action="${pageContext.request.contextPath}/admin/teacher/update" method="post" id="editTeacherForm">
                        <input type="hidden" name="teacherId" value="${teacher.teacherId}">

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
                                       value="<c:out value='${teacher.firstName}'/>"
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
                                       value="<c:out value='${teacher.lastName}'/>"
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
                                       value="<c:out value='${teacher.phone}'/>"
                                       maxlength="15" placeholder="Enter phone number">
                                <div class="form-text">Contact phone number</div>
                            </div>
                            <div class="col-md-6">
                                <label for="email" class="form-label fw-semibold">
                                    Email Address <span class="text-danger">*</span>
                                </label>
                                <input type="email" class="form-control" id="email" name="email"
                                       value="<c:out value='${teacher.email}'/>"
                                       required maxlength="100" placeholder="Enter email address">
                                <div class="form-text">Official email address</div>
                                <div class="invalid-feedback">
                                    Please provide a valid email address.
                                </div>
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
                                    <option value="Certificate in Primary Education" ${teacher.qualification == 'Certificate in Primary Education' ? 'selected' : ''}>Certificate in Primary Education</option>
                                    <option value="Diploma in Primary Education" ${teacher.qualification == 'Diploma in Primary Education' ? 'selected' : ''}>Diploma in Primary Education</option>
                                    <option value="Bachelor of Education" ${teacher.qualification == 'Bachelor of Education' ? 'selected' : ''}>Bachelor of Education</option>
                                    <option value="Bachelor of Arts in Education" ${teacher.qualification == 'Bachelor of Arts in Education' ? 'selected' : ''}>Bachelor of Arts in Education</option>
                                    <option value="Bachelor of Science in Education" ${teacher.qualification == 'Bachelor of Science in Education' ? 'selected' : ''}>Bachelor of Science in Education</option>
                                    <option value="Master of Education" ${teacher.qualification == 'Master of Education' ? 'selected' : ''}>Master of Education</option>
                                    <option value="Other" ${teacher.qualification == 'Other' ? 'selected' : ''}>Other</option>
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
                                    <option value="Mathematics" ${teacher.department == 'Mathematics' ? 'selected' : ''}>Mathematics</option>
                                    <option value="English" ${teacher.department == 'English' ? 'selected' : ''}>English</option>
                                    <option value="Science" ${teacher.department == 'Science' ? 'selected' : ''}>Science</option>
                                    <option value="Social Studies" ${teacher.department == 'Social Studies' ? 'selected' : ''}>Social Studies</option>
                                    <option value="Physical Education" ${teacher.department == 'Physical Education' ? 'selected' : ''}>Physical Education</option>
                                    <option value="Arts and Crafts" ${teacher.department == 'Arts and Crafts' ? 'selected' : ''}>Arts and Crafts</option>
                                    <option value="Music" ${teacher.department == 'Music' ? 'selected' : ''}>Music</option>
                                    <option value="General Studies" ${teacher.department == 'General Studies' ? 'selected' : ''}>General Studies</option>
                                    <option value="Administration" ${teacher.department == 'Administration' ? 'selected' : ''}>Administration</option>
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
                                           value="${teacher.salary}"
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
                                        <a href="${pageContext.request.contextPath}/admin/teachers" class="btn btn-outline-secondary me-2">
                                            <i class="fas fa-times me-2"></i>Cancel
                                        </a>
                                        <button type="submit" class="btn btn-primary">
                                            <i class="fas fa-save me-2"></i>Update Teacher
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </form>
                </div>
            </div>

            <!-- Additional Info Alert -->
            <div class="alert alert-info mt-3">
                <i class="fas fa-info-circle me-2"></i>
                <strong>Note:</strong> To change the teacher's username or password, please contact the system administrator.
            </div>
        </div>
    </div>
</div>

<!-- Custom JavaScript for form validation -->
<script>
document.addEventListener('DOMContentLoaded', function() {
    const form = document.getElementById('editTeacherForm');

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

        // Validate email format
        const email = document.getElementById('email');
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (email.value && !emailRegex.test(email.value)) {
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

    // Real-time validation for required fields
    form.querySelectorAll('[required]').forEach(function(field) {
        field.addEventListener('input', function() {
            if (this.value.trim()) {
                this.classList.remove('is-invalid');
                this.classList.add('is-valid');
            } else {
                this.classList.remove('is-valid');
                this.classList.add('is-invalid');
            }
        });
    });

    // Email validation
    const email = document.getElementById('email');
    email.addEventListener('input', function() {
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (this.value && emailRegex.test(this.value)) {
            this.classList.remove('is-invalid');
            this.classList.add('is-valid');
        } else if (this.value) {
            this.classList.remove('is-valid');
            this.classList.add('is-invalid');
        }
    });
});
</script>

<jsp:include page="/common/footer.jsp"/>

