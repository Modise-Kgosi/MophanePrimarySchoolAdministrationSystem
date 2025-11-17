<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="title" value="Edit Student" scope="request"/>
<jsp:include page="/common/header.jsp">
    <jsp:param name="title" value="Edit Student"/>
</jsp:include>

<div class="container-fluid py-4">
    <div class="row">
        <!-- Breadcrumb -->
        <div class="col-12 mb-4">
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/admin/students">Students</a></li>
                    <li class="breadcrumb-item active">Edit Student</li>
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
                        <i class="fas fa-user-edit me-2"></i>Edit Student
                    </h2>
                    <p class="text-muted mb-0">Update student information</p>
                </div>
                <a href="${pageContext.request.contextPath}/admin/students" class="btn btn-outline-secondary">
                    <i class="fas fa-arrow-left me-2"></i>Back to Students
                </a>
            </div>

            <!-- Edit Student Form -->
            <div class="card shadow-sm">
                <div class="card-header bg-primary text-white">
                    <h5 class="card-title mb-0">
                        <i class="fas fa-info-circle me-2"></i>Student Information
                    </h5>
                </div>
                <div class="card-body p-4">
                    <form action="${pageContext.request.contextPath}/admin/student/update" method="post" id="editStudentForm">
                        <input type="hidden" name="studentId" value="${student.studentId}">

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
                                       value="<c:out value='${student.firstName}'/>"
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
                                       value="<c:out value='${student.lastName}'/>"
                                       required maxlength="50" placeholder="Enter last name">
                                <div class="invalid-feedback">
                                    Please provide a valid last name.
                                </div>
                            </div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="dateOfBirth" class="form-label fw-semibold">
                                    Date of Birth <span class="text-danger">*</span>
                                </label>
                                <input type="date" class="form-control" id="dateOfBirth" name="dateOfBirth"
                                       value="<fmt:formatDate value='${student.dateOfBirth}' pattern='yyyy-MM-dd'/>"
                                       required>
                                <div class="invalid-feedback">
                                    Please provide a valid date of birth.
                                </div>
                            </div>
                            <div class="col-md-6">
                                <label for="gender" class="form-label fw-semibold">
                                    Gender <span class="text-danger">*</span>
                                </label>
                                <select class="form-select" id="gender" name="gender" required>
                                    <option value="">Select Gender</option>
                                    <option value="M" ${student.gender == 'M' ? 'selected' : ''}>Male</option>
                                    <option value="F" ${student.gender == 'F' ? 'selected' : ''}>Female</option>
                                </select>
                                <div class="invalid-feedback">
                                    Please select a gender.
                                </div>
                            </div>
                        </div>

                        <div class="row mb-4">
                            <div class="col-12">
                                <label for="address" class="form-label fw-semibold">Address</label>
                                <textarea class="form-control" id="address" name="address" rows="3"
                                          maxlength="255" placeholder="Enter full address"><c:out value="${student.address}"/></textarea>
                                <div class="form-text">Enter the student's home address</div>
                            </div>
                        </div>

                        <!-- Emergency Contact Section -->
                        <div class="row mb-4">
                            <div class="col-12">
                                <h6 class="fw-bold text-secondary mb-3 border-bottom pb-2">
                                    <i class="fas fa-phone me-2"></i>Emergency Contact
                                </h6>
                            </div>
                        </div>

                        <div class="row mb-4">
                            <div class="col-md-6">
                                <label for="emergencyContact" class="form-label fw-semibold">
                                    Emergency Contact Name
                                </label>
                                <input type="text" class="form-control" id="emergencyContact" name="emergencyContact"
                                       value="<c:out value='${student.emergencyContact}'/>"
                                       maxlength="100" placeholder="Enter emergency contact name">
                                <div class="form-text">Name of person to contact in case of emergency</div>
                            </div>
                            <div class="col-md-6">
                                <label for="emergencyPhone" class="form-label fw-semibold">
                                    Emergency Phone Number
                                </label>
                                <input type="tel" class="form-control" id="emergencyPhone" name="emergencyPhone"
                                       value="<c:out value='${student.emergencyPhone}'/>"
                                       maxlength="15" placeholder="Enter phone number">
                                <div class="form-text">Phone number for emergency contact</div>
                            </div>
                        </div>

                        <!-- Academic Information Section -->
                        <div class="row mb-4">
                            <div class="col-12">
                                <h6 class="fw-bold text-secondary mb-3 border-bottom pb-2">
                                    <i class="fas fa-graduation-cap me-2"></i>Academic Information
                                </h6>
                            </div>
                        </div>

                        <div class="row mb-4">
                            <div class="col-md-6">
                                <label for="classId" class="form-label fw-semibold">Class</label>
                                <select class="form-select" id="classId" name="classId">
                                    <option value="">Select Class (Optional)</option>
                                    <c:forEach var="schoolClass" items="${classes}">
                                        <option value="${schoolClass.classId}"
                                                ${student.classId == schoolClass.classId ? 'selected' : ''}>
                                            <c:out value="${schoolClass.className} - Grade ${schoolClass.grade}"/>
                                        </option>
                                    </c:forEach>
                                </select>
                                <div class="form-text">Select the class for this student</div>
                            </div>
                            <div class="col-md-6">
                                <label for="parentId" class="form-label fw-semibold">Parent/Guardian</label>
                                <select class="form-select" id="parentId" name="parentId">
                                    <option value="">Select Parent/Guardian (Optional)</option>
                                    <c:forEach var="parent" items="${parents}">
                                        <option value="${parent.parentId}"
                                                ${student.parentId == parent.parentId ? 'selected' : ''}>
                                            <c:out value="${parent.firstName} ${parent.lastName}"/>
                                        </option>
                                    </c:forEach>
                                </select>
                                <div class="form-text">Select the parent/guardian for this student</div>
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
                                        <a href="${pageContext.request.contextPath}/admin/students" class="btn btn-outline-secondary me-2">
                                            <i class="fas fa-times me-2"></i>Cancel
                                        </a>
                                        <button type="submit" class="btn btn-primary">
                                            <i class="fas fa-save me-2"></i>Update Student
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

<!-- Custom JavaScript for form validation -->
<script>
document.addEventListener('DOMContentLoaded', function() {
    const form = document.getElementById('editStudentForm');
    const dateOfBirth = document.getElementById('dateOfBirth');

    // Set max date to today for date of birth
    const today = new Date().toISOString().split('T')[0];
    dateOfBirth.setAttribute('max', today);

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

        // Validate date of birth (not in future)
        if (dateOfBirth.value && new Date(dateOfBirth.value) > new Date()) {
            dateOfBirth.classList.add('is-invalid');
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
});
</script>

<jsp:include page="/common/footer.jsp"/>

