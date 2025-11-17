<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="title" value="Add Class" scope="request"/>
<jsp:include page="/common/header.jsp">
    <jsp:param name="title" value="Add Class"/>
</jsp:include>

<div class="container-fluid py-4">
    <div class="row">
        <!-- Breadcrumb -->
        <div class="col-12 mb-4">
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/admin/classes">Classes</a></li>
                    <li class="breadcrumb-item active">Add Class</li>
                </ol>
            </nav>
        </div>
    </div>

    <div class="row justify-content-center">
        <div class="col-xl-6 col-lg-8 col-md-10">
            <!-- Header -->
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h2 class="fw-bold text-primary mb-1">
                        <i class="fas fa-door-open me-2"></i>Add New Class
                    </h2>
                    <p class="text-muted mb-0">Create a new class for the school</p>
                </div>
                <a href="${pageContext.request.contextPath}/admin/classes" class="btn btn-outline-secondary">
                    <i class="fas fa-arrow-left me-2"></i>Back to Classes
                </a>
            </div>

            <!-- Add Class Form -->
            <div class="card shadow-sm">
                <div class="card-header bg-primary text-white">
                    <h5 class="card-title mb-0">
                        <i class="fas fa-info-circle me-2"></i>Class Information
                    </h5>
                </div>
                <div class="card-body p-4">
                    <form action="${pageContext.request.contextPath}/admin/class/add" method="post" id="addClassForm">

                        <!-- Basic Information -->
                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="className" class="form-label fw-semibold">
                                    Class Name <span class="text-danger">*</span>
                                </label>
                                <input type="text" class="form-control" id="className" name="className"
                                       required maxlength="50" placeholder="e.g., Grade 1A, Primary 2B">
                                <div class="invalid-feedback">
                                    Please provide a valid class name.
                                </div>
                            </div>
                            <div class="col-md-6">
                                <label for="grade" class="form-label fw-semibold">
                                    Grade Level <span class="text-danger">*</span>
                                </label>
                                <select class="form-select" id="grade" name="grade" required>
                                    <option value="">Select Grade</option>
                                    <option value="Grade 1">Grade 1</option>
                                    <option value="Grade 2">Grade 2</option>
                                    <option value="Grade 3">Grade 3</option>
                                    <option value="Grade 4">Grade 4</option>
                                    <option value="Grade 5">Grade 5</option>
                                    <option value="Grade 6">Grade 6</option>
                                    <option value="Grade 7">Grade 7</option>
                                </select>
                                <div class="invalid-feedback">
                                    Please select a grade level.
                                </div>
                            </div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="teacherId" class="form-label fw-semibold">
                                    Class Teacher
                                </label>
                                <select class="form-select" id="teacherId" name="teacherId">
                                    <option value="">Select Class Teacher (Optional)</option>
                                    <c:forEach var="teacher" items="${teachers}">
                                        <option value="${teacher.teacherId}">
                                            <c:out value="${teacher.firstName} ${teacher.lastName}"/>
                                            - <c:out value="${teacher.department}"/>
                                        </option>
                                    </c:forEach>
                                </select>
                                <div class="form-text">Assign a class teacher (can be changed later)</div>
                            </div>
                            <div class="col-md-6">
                                <label for="capacity" class="form-label fw-semibold">
                                    Class Capacity
                                </label>
                                <input type="number" class="form-control" id="capacity" name="capacity"
                                       min="1" max="50" value="30" placeholder="30">
                                <div class="form-text">Maximum number of students (default: 30)</div>
                            </div>
                        </div>

                        <div class="row mb-4">
                            <div class="col-12">
                                <label for="description" class="form-label fw-semibold">
                                    Description
                                </label>
                                <textarea class="form-control" id="description" name="description"
                                          rows="3" maxlength="255" placeholder="Enter class description (optional)"></textarea>
                                <div class="form-text">Brief description of the class</div>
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
                                            <i class="fas fa-save me-2"></i>Create Class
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
    const form = document.getElementById('addClassForm');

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

        // Validate capacity
        const capacity = document.getElementById('capacity');
        if (capacity.value && (capacity.value < 1 || capacity.value > 50)) {
            capacity.classList.add('is-invalid');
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
