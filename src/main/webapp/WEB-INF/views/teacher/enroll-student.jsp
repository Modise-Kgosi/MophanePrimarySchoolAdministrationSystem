<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="title" value="Enroll Student" scope="request"/>
<jsp:include page="/common/header.jsp">
    <jsp:param name="title" value="Enroll Student"/>
</jsp:include>

<div class="container-fluid py-4">
    <!-- Page Header -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="d-flex justify-content-between align-items-center">
                <div>
                    <h1 class="h3 mb-0">
                        <i class="fas fa-user-plus me-2 text-success"></i>Enroll Student
                    </h1>
                    <p class="text-muted">Add a student to one of your classes</p>
                </div>
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb mb-0">
                        <li class="breadcrumb-item">
                            <a href="${pageContext.request.contextPath}/teacher/dashboard">Dashboard</a>
                        </li>
                        <li class="breadcrumb-item">
                            <a href="${pageContext.request.contextPath}/teacher/classes">Classes</a>
                        </li>
                        <li class="breadcrumb-item active">Enroll Student</li>
                    </ol>
                </nav>
            </div>
        </div>
    </div>

    <!-- Alert Messages -->
    <c:if test="${not empty sessionScope.successMessage}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="fas fa-check-circle me-2"></i>
            ${sessionScope.successMessage}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
        <c:remove var="successMessage" scope="session"/>
    </c:if>

    <c:if test="${not empty sessionScope.errorMessage}">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <i class="fas fa-exclamation-circle me-2"></i>
            ${sessionScope.errorMessage}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
        <c:remove var="errorMessage" scope="session"/>
    </c:if>

    <div class="row justify-content-center">
        <div class="col-lg-8">
            <!-- Class Selection -->
            <c:if test="${empty selectedClass}">
                <div class="card border-0 shadow-sm mb-4">
                    <div class="card-header bg-gradient-primary text-white">
                        <h5 class="card-title mb-0">
                            <i class="fas fa-door-open me-2"></i>Select Class
                        </h5>
                    </div>
                    <div class="card-body">
                        <p class="text-muted">Choose the class you want to enroll a student in:</p>
                        <div class="row">
                            <c:forEach var="schoolClass" items="${myClasses}" varStatus="status">
                                <div class="col-md-6 mb-3">
                                    <div class="card border class-selection-card">
                                        <div class="card-body">
                                            <h6 class="card-title">${schoolClass.className}</h6>
                                            <p class="card-text text-muted small">${schoolClass.description}</p>
                                            <div class="d-flex justify-content-between align-items-center mb-2">
                                                <small class="text-muted">Enrollment:</small>
                                                <small class="fw-bold">${schoolClass.currentEnrollment}/${schoolClass.capacity}</small>
                                            </div>
                                            <div class="progress mb-3" style="height: 6px;">
                                                <div class="progress-bar bg-primary"
                                                     style="width: ${schoolClass.enrollmentPercentage}%"></div>
                                            </div>
                                            <c:choose>
                                                <c:when test="${schoolClass.currentEnrollment < schoolClass.capacity}">
                                                    <a href="?classId=${schoolClass.classId}"
                                                       class="btn btn-primary btn-sm w-100">
                                                        <i class="fas fa-user-plus me-1"></i>Enroll Student Here
                                                    </a>
                                                </c:when>
                                                <c:otherwise>
                                                    <button class="btn btn-secondary btn-sm w-100" disabled>
                                                        <i class="fas fa-users me-1"></i>Class Full
                                                    </button>
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </div>
                </div>
            </c:if>

            <!-- Enrollment Form -->
            <c:if test="${not empty selectedClass}">
                <!-- Selected Class Info -->
                <div class="card border-0 shadow-sm mb-4">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h5 class="mb-1">
                                    <i class="fas fa-door-open me-2 text-primary"></i>
                                    ${selectedClass.className}
                                </h5>
                                <p class="text-muted mb-0">${selectedClass.description}</p>
                            </div>
                            <div class="text-end">
                                <div class="fw-bold">${selectedClass.currentEnrollment}/${selectedClass.capacity}</div>
                                <small class="text-muted">Current Enrollment</small>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Enrollment Form -->
                <div class="card border-0 shadow-lg">
                    <div class="card-header bg-gradient-success text-white">
                        <h5 class="card-title mb-0">
                            <i class="fas fa-user-plus me-2"></i>Student Enrollment Form
                        </h5>
                    </div>
                    <div class="card-body p-4">
                        <form method="POST" action="${pageContext.request.contextPath}/teacher/student/enroll" id="enrollmentForm">
                            <input type="hidden" name="classId" value="${selectedClass.classId}">

                            <!-- Available Students -->
                            <div class="mb-4">
                                <label for="studentId" class="form-label fw-bold">
                                    <i class="fas fa-user-graduate me-1 text-info"></i>Select Student *
                                </label>
                                <c:choose>
                                    <c:when test="${not empty availableStudents}">
                                        <div class="row">
                                            <c:forEach var="student" items="${availableStudents}" varStatus="status">
                                                <div class="col-md-6 mb-3">
                                                    <div class="form-check student-card">
                                                        <input type="radio" name="studentId" id="student${student.studentId}"
                                                               value="${student.studentId}" class="form-check-input" required>
                                                        <label for="student${student.studentId}" class="form-check-label w-100">
                                                            <div class="card h-100">
                                                                <div class="card-body">
                                                                    <div class="d-flex align-items-center">
                                                                        <div class="avatar-circle me-3">
                                                                            ${student.firstName.substring(0,1)}${student.lastName.substring(0,1)}
                                                                        </div>
                                                                        <div class="flex-grow-1">
                                                                            <h6 class="mb-1">${student.firstName} ${student.lastName}</h6>
                                                                            <small class="text-muted">ID: ${student.studentId}</small>
                                                                            <c:if test="${not empty student.email}">
                                                                                <div class="small text-muted">
                                                                                    <i class="fas fa-envelope me-1"></i>${student.email}
                                                                                </div>
                                                                            </c:if>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </label>
                                                    </div>
                                                </div>
                                            </c:forEach>
                                        </div>
                                    </c:when>
                                    <c:otherwise>
                                        <div class="alert alert-info">
                                            <i class="fas fa-info-circle me-2"></i>
                                            No students available for enrollment. All students may already be assigned to classes.
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <!-- Enrollment Notes -->
                            <div class="mb-4">
                                <label for="enrollmentNotes" class="form-label fw-bold">
                                    <i class="fas fa-comment me-1 text-warning"></i>Enrollment Notes (Optional)
                                </label>
                                <textarea name="enrollmentNotes" id="enrollmentNotes" class="form-control" rows="3"
                                          placeholder="Add any notes about this enrollment..."></textarea>
                                <div class="form-text">
                                    Optional notes about the student's enrollment or any special considerations
                                </div>
                            </div>

                            <!-- Submit Buttons -->
                            <c:if test="${not empty availableStudents}">
                                <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                    <a href="${pageContext.request.contextPath}/teacher/student/enroll"
                                       class="btn btn-outline-secondary me-md-2">
                                        <i class="fas fa-arrow-left me-1"></i>Choose Different Class
                                    </a>
                                    <a href="${pageContext.request.contextPath}/teacher/classes"
                                       class="btn btn-outline-secondary me-md-2">
                                        <i class="fas fa-times me-1"></i>Cancel
                                    </a>
                                    <button type="submit" class="btn btn-success">
                                        <i class="fas fa-user-plus me-1"></i>Enroll Student
                                    </button>
                                </div>
                            </c:if>
                        </form>
                    </div>
                </div>

                <!-- Enrollment Guidelines -->
                <div class="card border-0 shadow-sm mt-4">
                    <div class="card-header bg-light">
                        <h6 class="card-title mb-0">
                            <i class="fas fa-info-circle me-2 text-info"></i>Enrollment Guidelines
                        </h6>
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-6">
                                <h6 class="text-success">✓ Before Enrollment:</h6>
                                <ul class="list-unstyled small">
                                    <li><i class="fas fa-check text-success me-2"></i>Verify student information is correct</li>
                                    <li><i class="fas fa-check text-success me-2"></i>Ensure class has available capacity</li>
                                    <li><i class="fas fa-check text-success me-2"></i>Check for any special requirements</li>
                                </ul>
                            </div>
                            <div class="col-md-6">
                                <h6 class="text-info">ℹ After Enrollment:</h6>
                                <ul class="list-unstyled small">
                                    <li><i class="fas fa-arrow-right text-info me-2"></i>Student will appear in your class roster</li>
                                    <li><i class="fas fa-arrow-right text-info me-2"></i>You can begin recording grades</li>
                                    <li><i class="fas fa-arrow-right text-info me-2"></i>Student can access class materials</li>
                                </ul>
                            </div>
                        </div>
                    </div>
                </div>
            </c:if>
        </div>
    </div>
</div>

<style>
.bg-gradient-primary {
    background: linear-gradient(135deg, #007bff 0%, #0056b3 100%);
}

.bg-gradient-success {
    background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
}

.class-selection-card {
    transition: all 0.3s ease;
    cursor: pointer;
}

.class-selection-card:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 25px rgba(0,0,0,0.1);
    border-color: #007bff !important;
}

.student-card .form-check-input {
    display: none;
}

.student-card .card {
    transition: all 0.3s ease;
    cursor: pointer;
    border: 2px solid #dee2e6;
}

.student-card .form-check-input:checked + .form-check-label .card {
    border-color: #28a745;
    background-color: #f8fff9;
    transform: scale(1.02);
}

.avatar-circle {
    width: 45px;
    height: 45px;
    border-radius: 50%;
    background: linear-gradient(135deg, #007bff, #0056b3);
    color: white;
    display: flex;
    align-items: center;
    justify-content: center;
    font-weight: bold;
    font-size: 14px;
}

.progress {
    background-color: rgba(0,0,0,0.1);
}

@media (max-width: 768px) {
    .d-md-flex {
        flex-direction: column;
    }

    .me-md-2 {
        margin-right: 0 !important;
        margin-bottom: 0.5rem;
    }
}
</style>

<script>
// Form validation
document.getElementById('enrollmentForm')?.addEventListener('submit', function(e) {
    const selectedStudent = document.querySelector('input[name="studentId"]:checked');

    if (!selectedStudent) {
        e.preventDefault();
        alert('Please select a student to enroll.');
        return false;
    }

    // Confirm enrollment
    const studentName = selectedStudent.nextElementSibling.querySelector('h6').textContent;
    const className = '${selectedClass.className}';

    if (!confirm(`Are you sure you want to enroll ${studentName} in ${className}?`)) {
        e.preventDefault();
        return false;
    }
});

// Add click handler for student cards
document.querySelectorAll('.student-card .card').forEach(card => {
    card.addEventListener('click', function() {
        const radio = this.closest('.student-card').querySelector('input[type="radio"]');
        radio.checked = true;

        // Update visual state
        document.querySelectorAll('.student-card .card').forEach(c => c.classList.remove('selected'));
        this.classList.add('selected');
    });
});
</script>

<jsp:include page="/common/footer.jsp"/>
