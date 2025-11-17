<%@ page contentType="text/html;charset=UTF-8" language="java" trimDirectiveWhitespaces="true" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Grade - Mophane Primary School</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .bg-gradient-warning {
            background: linear-gradient(135deg, #ffc107 0%, #ff8c00 100%);
        }

        .avatar-circle {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background: linear-gradient(135deg, #007bff, #0056b3);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            font-size: 16px;
        }
    </style>
</head>
<body>

<c:choose>
    <c:when test="${empty grade}">
        <!-- Error State - Grade not found -->
        <div class="container-fluid py-4">
            <div class="row justify-content-center">
                <div class="col-md-6">
                    <div class="alert alert-danger text-center">
                        <i class="fas fa-exclamation-triangle fa-3x mb-3"></i>
                        <h4>Grade Not Found</h4>
                        <p>The grade you're trying to edit could not be found or you don't have permission to edit it.</p>
                        <a href="${pageContext.request.contextPath}/teacher/grades" class="btn btn-primary">
                            <i class="fas fa-arrow-left me-1"></i>Back to Grades
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </c:when>
    <c:otherwise>
        <!-- Normal Edit Form State -->

<div class="container-fluid py-4">
    <!-- Page Header -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="d-flex justify-content-between align-items-center">
                <div>
                    <h1 class="h3 mb-0">
                        <i class="fas fa-edit me-2 text-warning"></i>Edit Grade
                    </h1>
                    <p class="text-muted">Modify an existing grade record</p>
                </div>
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb mb-0">
                        <li class="breadcrumb-item">
                            <a href="${pageContext.request.contextPath}/teacher/dashboard">Dashboard</a>
                        </li>
                        <li class="breadcrumb-item">
                            <a href="${pageContext.request.contextPath}/teacher/grades">Grades</a>
                        </li>
                        <li class="breadcrumb-item active">Edit Grade</li>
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
            <!-- Student and Subject Info -->
            <div class="card border-0 shadow-sm mb-4">
                <div class="card-body">
                    <div class="row">
                        <div class="col-md-6">
                            <h6 class="text-muted mb-1">Student</h6>
                            <div class="d-flex align-items-center">
                                <div class="avatar-circle me-3">
                                    <c:if test="${not empty student.firstName && not empty student.lastName}">
                                        ${student.firstName.substring(0,1)}${student.lastName.substring(0,1)}
                                    </c:if>
                                </div>
                                <div>
                                    <div class="fw-bold">${student.firstName} ${student.lastName}</div>
                                    <small class="text-muted">ID: ${student.studentId}</small>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <h6 class="text-muted mb-1">Subject</h6>
                            <div class="fw-bold">${subject.subjectName}</div>
                        </div>
                        <div class="col-md-3">
                            <h6 class="text-muted mb-1">Class</h6>
                            <div class="fw-bold">${schoolClass.className}</div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Edit Form -->
            <div class="card border-0 shadow-lg">
                <div class="card-header bg-gradient-warning text-white">
                    <h5 class="card-title mb-0">
                        <i class="fas fa-edit me-2"></i>Edit Grade Information
                    </h5>
                </div>
                <div class="card-body p-4">
                    <form method="POST" action="${pageContext.request.contextPath}/teacher/grade/update" id="editGradeForm">
                        <input type="hidden" name="gradeId" value="${grade.gradeId}">

                        <div class="row">
                            <!-- Exam Type -->
                            <div class="col-md-6 mb-3">
                                <label for="examType" class="form-label fw-bold">
                                    <i class="fas fa-tasks me-1 text-secondary"></i>Exam Type *
                                </label>
                                <select name="examType" id="examType" class="form-select" required>
                                    <option value="">Select Exam Type</option>
                                    <option value="ASSIGNMENT" <c:if test="${grade.examType eq 'ASSIGNMENT'}">selected</c:if>>Assignment</option>
                                    <option value="TEST" <c:if test="${grade.examType eq 'TEST'}">selected</c:if>>Test</option>
                                    <option value="QUIZ" <c:if test="${grade.examType eq 'QUIZ'}">selected</c:if>>Quiz</option>
                                    <option value="MIDTERM" <c:if test="${grade.examType eq 'MIDTERM'}">selected</c:if>>Midterm Exam</option>
                                    <option value="FINAL" <c:if test="${grade.examType eq 'FINAL'}">selected</c:if>>Final Exam</option>
                                    <option value="PROJECT" <c:if test="${grade.examType eq 'PROJECT'}">selected</c:if>>Project</option>
                                    <option value="PRESENTATION" <c:if test="${grade.examType eq 'PRESENTATION'}">selected</c:if>>Presentation</option>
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
                                    <option value="TERM_1" <c:if test="${grade.term eq 'TERM_1'}">selected</c:if>>Term 1</option>
                                    <option value="TERM_2" <c:if test="${grade.term eq 'TERM_2'}">selected</c:if>>Term 2</option>
                                    <option value="TERM_3" <c:if test="${grade.term eq 'TERM_3'}">selected</c:if>>Term 3</option>
                                    <option value="TERM_4" <c:if test="${grade.term eq 'TERM_4'}">selected</c:if>>Term 4</option>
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
                                           min="0" max="100" step="0.5" required value="${grade.marks}" onchange="calculatePercentage()">
                                    <span class="input-group-text">/</span>
                                    <input type="number" name="totalMarks" id="totalMarks" class="form-control"
                                           min="1" max="100" step="0.5" required value="${grade.totalMarks}" onchange="calculatePercentage()">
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
                                    <input type="text" id="percentage" class="form-control" readonly>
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
                                          placeholder="Add any additional comments about the student's performance..."><c:out value="${grade.comments}"/></textarea>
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
                            <button type="button" class="btn btn-outline-danger me-md-2" onclick="confirmDelete()">
                                <i class="fas fa-trash me-1"></i>Delete Grade
                            </button>
                            <button type="submit" class="btn btn-warning text-white">
                                <i class="fas fa-save me-1"></i>Update Grade
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Delete Confirmation Modal -->
<div class="modal fade" id="deleteModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">
                    <i class="fas fa-exclamation-triangle text-danger me-2"></i>
                    Confirm Delete
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <p>Are you sure you want to delete this grade?</p>
                <div class="alert alert-warning">
                    <i class="fas fa-warning me-2"></i>
                    <strong>Warning:</strong> This action cannot be undone. The grade record will be permanently removed.
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                <form action="${pageContext.request.contextPath}/teacher/grade/delete" method="POST" style="display: inline;">
                    <input type="hidden" name="id" value="${grade.gradeId}">
                    <button type="submit" class="btn btn-danger">
                        <i class="fas fa-trash me-1"></i>Delete Grade
                    </button>
                </form>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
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

    document.getElementById('gradeDisplay').innerHTML = '<span class="' + gradeClass + '">' + grade + '</span>';
}

// Confirm delete action
function confirmDelete() {
    const deleteModal = new bootstrap.Modal(document.getElementById('deleteModal'));
    deleteModal.show();
}

// Form validation
document.getElementById('editGradeForm').addEventListener('submit', function(e) {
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

    </c:otherwise>
</c:choose>

</body>
</html>
