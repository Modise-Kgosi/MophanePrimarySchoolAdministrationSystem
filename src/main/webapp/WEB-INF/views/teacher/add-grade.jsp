<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="title" value="Add Grade" scope="request"/>
<jsp:include page="/common/header.jsp">
    <jsp:param name="title" value="Add Grade"/>
</jsp:include>

<div class="container-fluid py-4">
    <!-- Page Header -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="d-flex justify-content-between align-items-center">
                <div>
                    <h1 class="h3 mb-0">
                        <i class="fas fa-plus-circle me-2 text-success"></i>Add New Grade
                    </h1>
                    <p class="text-muted">Record a new grade for a student</p>
                </div>
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb mb-0">
                        <li class="breadcrumb-item">
                            <a href="${pageContext.request.contextPath}/teacher/dashboard">Dashboard</a>
                        </li>
                        <li class="breadcrumb-item">
                            <a href="${pageContext.request.contextPath}/teacher/grades">Grades</a>
                        </li>
                        <li class="breadcrumb-item active">Add Grade</li>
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
            <div class="card border-0 shadow-lg">
                <div class="card-header bg-gradient-success text-white">
                    <h5 class="card-title mb-0">
                        <i class="fas fa-edit me-2"></i>Grade Entry Form
                    </h5>
                </div>
                <div class="card-body p-4">
                    <form method="POST" action="${pageContext.request.contextPath}/teacher/grade/add" id="gradeForm">
                        <div class="row">
                            <!-- Class Selection -->
                            <div class="col-md-6 mb-3">
                                <label for="classId" class="form-label fw-bold">
                                    <i class="fas fa-door-open me-1 text-primary"></i>Class *
                                </label>
                            <select name="classId" id="classId" class="form-select" required onchange="loadStudents()">
                                <option value="">Select Class</option>
                                <c:forEach var="myClass" items="${myClasses}">
                                    <option value="${myClass.classId}"
                                            ${selectedClass != null && selectedClass.classId == myClass.classId ? 'selected' : ''}>
                                        ${myClass.className} - ${myClass.grade}
                                    </option>
                                </c:forEach>
                            </select>
                                <div class="invalid-feedback">Please select a class.</div>
                            </div>

                            <!-- Student Selection -->
                            <div class="col-md-6 mb-3">
                                <label for="studentId" class="form-label fw-bold">
                                    <i class="fas fa-user-graduate me-1 text-info"></i>Student *
                                </label>
                                <select name="studentId" id="studentId" class="form-select" required>
                                    <option value="">Select Student</option>
                                    <c:if test="${not empty students}">
                                        <c:forEach var="student" items="${students}">
                                            <option value="${student.studentId}"
                                                    ${selectedStudent != null && selectedStudent.studentId == student.studentId ? 'selected' : ''}>
                                                ${student.firstName} ${student.lastName} (ID: ${student.studentId})
                                            </option>
                                        </c:forEach>
                                    </c:if>
                                </select>
                                <div class="invalid-feedback">Please select a student.</div>
                            </div>

                            <!-- Subject Selection -->
                            <div class="col-md-6 mb-3">
                                <label for="subjectId" class="form-label fw-bold">
                                    <i class="fas fa-book me-1 text-warning"></i>Subject *
                                </label>
                                <select name="subjectId" id="subjectId" class="form-select" required>
                                    <option value="">Select Subject</option>
                                    <c:forEach var="subject" items="${subjects}">
                                        <option value="${subject.subjectId}">${subject.subjectName}</option>
                                    </c:forEach>
                                </select>
                                <div class="invalid-feedback">Please select a subject.</div>
                            </div>

                            <!-- Exam Type -->
                            <div class="col-md-6 mb-3">
                                <label for="examType" class="form-label fw-bold">
                                    <i class="fas fa-tasks me-1 text-secondary"></i>Exam Type *
                                </label>
                                <select name="examType" id="examType" class="form-select" required>
                                    <option value="">Select Exam Type</option>
                                    <option value="ASSIGNMENT">Assignment</option>
                                    <option value="TEST">Test</option>
                                    <option value="QUIZ">Quiz</option>
                                    <option value="MIDTERM">Midterm Exam</option>
                                    <option value="FINAL">Final Exam</option>
                                    <option value="PROJECT">Project</option>
                                    <option value="PRESENTATION">Presentation</option>
                                </select>
                                <div class="invalid-feedback">Please select an exam type.</div>
                            </div>

                            <!-- Term -->
                            <div class="col-md-6 mb-3">
                                <label for="term" class="form-label fw-bold">
                                    <i class="fas fa-calendar me-1 text-danger"></i>Term *
                                </label>
                                <select name="term" id="term" class="form-select" required>
                                    <option value="">Select Term</option>
                                    <option value="TERM_1">Term 1</option>
                                    <option value="TERM_2">Term 2</option>
                                    <option value="TERM_3">Term 3</option>
                                    <option value="TERM_4">Term 4</option>
                                </select>
                                <div class="invalid-feedback">Please select a term.</div>
                            </div>

                            <!-- Marks -->
                            <div class="col-md-6 mb-3">
                                <label for="marks" class="form-label fw-bold">
                                    <i class="fas fa-star me-1 text-warning"></i>Marks Obtained *
                                </label>
                                <div class="input-group">
                                    <input type="number" name="marks" id="marks" class="form-control"
                                           min="0" max="100" step="0.5" required onchange="calculatePercentage()">
                                    <span class="input-group-text">/</span>
                                    <input type="number" name="totalMarks" id="totalMarks" class="form-control"
                                           min="1" max="100" step="0.5" value="100" required onchange="calculatePercentage()">
                                </div>
                                <div class="form-text">
                                    Enter marks obtained and total possible marks
                                </div>
                                <div class="invalid-feedback">Please enter valid marks.</div>
                            </div>

                            <!-- Percentage Display -->
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-bold">
                                    <i class="fas fa-percentage me-1 text-success"></i>Percentage & Grade
                                </label>
                                <div class="input-group">
                                    <input type="text" id="percentage" class="form-control" readonly placeholder="0%">
                                    <span class="input-group-text" id="gradeDisplay">-</span>
                                </div>
                                <div class="form-text">
                                    Calculated automatically based on marks
                                </div>
                            </div>

                            <!-- Comments -->
                            <div class="col-12 mb-4">
                                <label for="comments" class="form-label fw-bold">
                                    <i class="fas fa-comment me-1 text-info"></i>Comments (Optional)
                                </label>
                                <textarea name="comments" id="comments" class="form-control" rows="3"
                                          placeholder="Add any additional comments about the student's performance..."></textarea>
                                <div class="form-text">
                                    Optional feedback or notes about the student's performance
                                </div>
                            </div>
                        </div>

                        <!-- Submit Buttons -->
                        <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                            <a href="${pageContext.request.contextPath}/teacher/grades"
                               class="btn btn-outline-secondary me-md-2">
                                <i class="fas fa-times me-1"></i>Cancel
                            </a>
                            <button type="reset" class="btn btn-outline-warning me-md-2">
                                <i class="fas fa-undo me-1"></i>Reset
                            </button>
                            <button type="submit" class="btn btn-success">
                                <i class="fas fa-save me-1"></i>Save Grade
                            </button>
                        </div>
                    </form>
                </div>
            </div>

            <!-- Grade Scale Reference -->
            <div class="card border-0 shadow-sm mt-4">
                <div class="card-header bg-light">
                    <h6 class="card-title mb-0">
                        <i class="fas fa-info-circle me-2 text-info"></i>Grade Scale Reference
                    </h6>
                </div>
                <div class="card-body">
                    <div class="row text-center">
                        <div class="col-3">
                            <div class="p-2 bg-success text-white rounded">
                                <strong>A</strong><br>
                                <small>80-100%</small>
                            </div>
                        </div>
                        <div class="col-3">
                            <div class="p-2 bg-warning text-white rounded">
                                <strong>B</strong><br>
                                <small>60-79%</small>
                            </div>
                        </div>
                        <div class="col-3">
                            <div class="p-2 bg-info text-white rounded">
                                <strong>C</strong><br>
                                <small>40-59%</small>
                            </div>
                        </div>
                        <div class="col-3">
                            <div class="p-2 bg-danger text-white rounded">
                                <strong>F</strong><br>
                                <small>0-39%</small>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<style>
.bg-gradient-success {
    background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
}

.card {
    transition: all 0.3s ease;
}

.form-label.fw-bold {
    color: #495057;
}

.input-group-text {
    background-color: #f8f9fa;
    border-color: #dee2e6;
}

.form-control:focus {
    border-color: #28a745;
    box-shadow: 0 0 0 0.2rem rgba(40, 167, 69, 0.25);
}

.form-select:focus {
    border-color: #28a745;
    box-shadow: 0 0 0 0.2rem rgba(40, 167, 69, 0.25);
}

.btn-success:hover {
    transform: translateY(-1px);
    box-shadow: 0 4px 8px rgba(40, 167, 69, 0.3);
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
// Calculate percentage and letter grade
function calculatePercentage() {
    const marks = parseFloat(document.getElementById('marks').value) || 0;
    const totalMarks = parseFloat(document.getElementById('totalMarks').value) || 1;

    const percentage = (marks / totalMarks) * 100;

    document.getElementById('percentage').value = percentage.toFixed(1) + '%';

    let grade = 'F';
    let gradeClass = 'badge bg-danger';

    if (percentage >= 80) {
        grade = 'A';
        gradeClass = 'badge bg-success';
    } else if (percentage >= 60) {
        grade = 'B';
        gradeClass = 'badge bg-warning';
    } else if (percentage >= 40) {
        grade = 'C';
        gradeClass = 'badge bg-info';
    }

    document.getElementById('gradeDisplay').innerHTML = `<span class="${gradeClass}">${grade}</span>`;
}

// Load students when class changes
function loadStudents() {
    const classId = document.getElementById('classId').value;
    const studentSelect = document.getElementById('studentId');

    if (!classId) {
        studentSelect.innerHTML = '<option value="">Select Student</option>';
        return;
    }

    // Clear existing options
    studentSelect.innerHTML = '<option value="">Loading...</option>';

    // In a real application, you would make an AJAX call here
    // For now, we'll just show a placeholder
    setTimeout(() => {
        studentSelect.innerHTML = '<option value="">Select Student</option>';
        // Students would be loaded via AJAX call to servlet
    }, 500);
}

// Form validation
document.getElementById('gradeForm').addEventListener('submit', function(e) {
    const form = this;
    const marks = parseFloat(document.getElementById('marks').value);
    const totalMarks = parseFloat(document.getElementById('totalMarks').value);

    if (marks > totalMarks) {
        e.preventDefault();
        alert('Marks obtained cannot be greater than total marks.');
        document.getElementById('marks').focus();
        return false;
    }

    if (!form.checkValidity()) {
        e.preventDefault();
        e.stopPropagation();
    }

    form.classList.add('was-validated');
});

// Initialize percentage calculation
document.addEventListener('DOMContentLoaded', function() {
    calculatePercentage();
});
</script>

<jsp:include page="/common/footer.jsp"/>
