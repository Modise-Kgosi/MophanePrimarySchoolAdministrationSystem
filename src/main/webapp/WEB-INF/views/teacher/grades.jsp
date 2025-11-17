<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="title" value="Grade Management" scope="request"/>
<jsp:include page="/common/header.jsp">
    <jsp:param name="title" value="Grade Management"/>
</jsp:include>

<div class="container-fluid py-4">
    <!-- Page Header -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="d-flex justify-content-between align-items-center">
                <div>
                    <h1 class="h3 mb-0">
                        <i class="fas fa-chart-line me-2 text-primary"></i>Grade Management
                    </h1>
                    <p class="text-muted">Manage and record student grades</p>
                </div>
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb mb-0">
                        <li class="breadcrumb-item">
                            <a href="${pageContext.request.contextPath}/teacher/dashboard">Dashboard</a>
                        </li>
                        <li class="breadcrumb-item active">Grades</li>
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

    <!-- Filter Section -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="card border-0 shadow-sm">
                <div class="card-body">
                    <form method="GET" action="${pageContext.request.contextPath}/teacher/grades" class="row g-3">
                        <div class="col-lg-3">
                            <label for="classFilter" class="form-label">Class</label>
                            <select name="classId" id="classFilter" class="form-select">
                                <option value="">Select Class</option>
                                <c:forEach var="schoolClass" items="${myClasses}">
                                    <option value="${schoolClass.classId}"
                                            ${selectedClass != null && selectedClass.classId == schoolClass.classId ? 'selected' : ''}>
                                        ${schoolClass.className} - ${schoolClass.grade}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="col-lg-3">
                            <label for="subjectFilter" class="form-label">Subject</label>
                            <select name="subjectId" id="subjectFilter" class="form-select">
                                <option value="">All Subjects</option>
                                <c:forEach var="subject" items="${subjects}">
                                    <option value="${subject.subjectId}"
                                            ${selectedSubject != null && selectedSubject.subjectId == subject.subjectId ? 'selected' : ''}>
                                        ${subject.subjectName}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="col-lg-3">
                            <label for="termFilter" class="form-label">Term</label>
                            <select name="term" id="termFilter" class="form-select">
                                <option value="">All Terms</option>
                                <c:forEach var="termOption" items="${terms}">
                                    <option value="${termOption}"
                                            ${selectedTerm != null && selectedTerm == termOption ? 'selected' : ''}>
                                        ${termOption}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="col-lg-3">
                            <label class="form-label d-block">&nbsp;</label>
                            <button type="submit" class="btn btn-primary w-100">
                                <i class="fas fa-filter me-1"></i>Filter
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <!-- Action Buttons -->
    <c:if test="${not empty selectedClass}">
        <div class="row mb-4">
            <div class="col-12">
                <div class="card border-0 shadow-sm bg-light">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h5 class="mb-1">
                                    <i class="fas fa-door-open me-2 text-primary"></i>
                                    ${selectedClass.className}
                                    <c:if test="${not empty selectedSubject}">
                                        - ${selectedSubject.subjectName}
                                    </c:if>
                                    <c:if test="${not empty selectedTerm}">
                                        - ${selectedTerm}
                                    </c:if>
                                </h5>
                                <p class="text-muted mb-0">${selectedClass.description}</p>
                            </div>
                            <div>
                                <a href="${pageContext.request.contextPath}/teacher/grade/add?classId=${selectedClass.classId}"
                                   class="btn btn-success">
                                    <i class="fas fa-plus me-1"></i>Add New Grade
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </c:if>

    <!-- Grades List -->
    <div class="row">
        <div class="col-12">
            <div class="card border-0 shadow-sm">
                <div class="card-header bg-white border-bottom-0">
                    <h5 class="card-title mb-0">
                        <i class="fas fa-list me-2 text-primary"></i>Grades Record
                    </h5>
                </div>
                <div class="card-body p-0">
                    <c:choose>
                        <c:when test="${not empty grades}">
                            <div class="table-responsive">
                                <table class="table table-hover mb-0">
                                    <thead class="table-light">
                                        <tr>
                                            <th scope="col">Student</th>
                                            <th scope="col">Subject</th>
                                            <th scope="col">Score</th>
                                            <th scope="col">Grade</th>
                                            <th scope="col">Exam Type</th>
                                            <th scope="col">Term</th>
                                            <th scope="col">Date</th>
                                            <th scope="col">Actions</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="grade" items="${grades}" varStatus="status">
                                            <tr>
                                                <td>
                                                    <div class="d-flex align-items-center">
                                                        <div class="avatar-circle me-3">
                                                            ${grade.studentName != null ? grade.studentName.substring(0,1) : 'S'}
                                                        </div>
                                                        <div>
                                                            <div class="fw-bold">
                                                                ${grade.studentName != null ? grade.studentName : 'Unknown Student'}
                                                            </div>
                                                            <small class="text-muted">ID: ${grade.studentId}</small>
                                                        </div>
                                                    </div>
                                                </td>
                                                <td>
                                                    <span class="fw-medium">
                                                        ${grade.subjectName != null ? grade.subjectName : 'Unknown Subject'}
                                                    </span>
                                                </td>
                                                <td>
                                                    <div class="d-flex align-items-center">
                                                        <span class="me-2">${grade.marks}/${grade.totalMarks}</span>
                                                        <div class="progress" style="width: 60px; height: 8px;">
                                                            <div class="progress-bar
                                                                        ${(grade.marks/grade.totalMarks)*100 >= 80 ? 'bg-success' :
                                                                          (grade.marks/grade.totalMarks)*100 >= 60 ? 'bg-warning' : 'bg-danger'}"
                                                                 role="progressbar"
                                                                 style="width: ${(grade.marks/grade.totalMarks)*100}%">
                                                            </div>
                                                        </div>
                                                    </div>
                                                </td>
                                                <td>
                                                    <c:set var="percentage" value="${(grade.marks/grade.totalMarks)*100}"/>
                                                    <span class="badge
                                                                ${percentage >= 80 ? 'bg-success' :
                                                                  percentage >= 60 ? 'bg-warning' :
                                                                  percentage >= 40 ? 'bg-info' : 'bg-danger'}">
                                                        <c:choose>
                                                            <c:when test="${percentage >= 80}">A</c:when>
                                                            <c:when test="${percentage >= 60}">B</c:when>
                                                            <c:when test="${percentage >= 40}">C</c:when>
                                                            <c:otherwise>F</c:otherwise>
                                                        </c:choose>
                                                        (<fmt:formatNumber value="${percentage}" maxFractionDigits="1"/>%)
                                                    </span>
                                                </td>
                                                <td>
                                                    <span class="badge bg-secondary">${grade.examType}</span>
                                                </td>
                                                <td>
                                                    <span class="fw-medium">${grade.term}</span>
                                                </td>
                                                <td>
                                                    <fmt:formatDate value="${grade.dateRecorded}" pattern="MMM dd, yyyy"/>
                                                </td>
                                                <td>
                                                    <div class="btn-group" role="group">
                                                        <a href="${pageContext.request.contextPath}/teacher/grade/edit?id=${grade.gradeId}"
                                                           class="btn btn-outline-primary btn-sm" title="Edit Grade">
                                                            <i class="fas fa-edit"></i>
                                                        </a>
                                                        <button type="button" class="btn btn-outline-danger btn-sm"
                                                                onclick="confirmDelete(${grade.gradeId})" title="Delete Grade">
                                                            <i class="fas fa-trash"></i>
                                                        </button>
                                                    </div>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="text-center py-5">
                                <i class="fas fa-chart-line fa-4x text-muted mb-3"></i>
                                <h4 class="text-muted mb-3">No Grades Found</h4>
                                <p class="text-muted mb-4">
                                    <c:choose>
                                        <c:when test="${empty selectedClass}">
                                            Please select a class to view grades.
                                        </c:when>
                                        <c:otherwise>
                                            No grades have been recorded for the selected criteria.
                                        </c:otherwise>
                                    </c:choose>
                                </p>
                                <c:if test="${not empty selectedClass}">
                                    <a href="${pageContext.request.contextPath}/teacher/grade/add?classId=${selectedClass.classId}"
                                       class="btn btn-primary">
                                        <i class="fas fa-plus me-1"></i>Record First Grade
                                    </a>
                                </c:if>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>

    <!-- Grade Statistics -->
    <c:if test="${not empty grades}">
        <div class="row mt-4">
            <div class="col-lg-3 col-md-6 mb-3">
                <div class="card border-0 bg-primary text-white">
                    <div class="card-body text-center">
                        <i class="fas fa-list-ol fa-2x mb-2"></i>
                        <h4 class="mb-1">${grades.size()}</h4>
                        <small>Total Grades</small>
                    </div>
                </div>
            </div>
            <div class="col-lg-3 col-md-6 mb-3">
                <div class="card border-0 bg-success text-white">
                    <div class="card-body text-center">
                        <i class="fas fa-star fa-2x mb-2"></i>
                        <h4 class="mb-1">
                            <c:set var="aGrades" value="0"/>
                            <c:forEach var="grade" items="${grades}">
                                <c:if test="${(grade.marks/grade.totalMarks)*100 >= 80}">
                                    <c:set var="aGrades" value="${aGrades + 1}"/>
                                </c:if>
                            </c:forEach>
                            ${aGrades}
                        </h4>
                        <small>A Grades</small>
                    </div>
                </div>
            </div>
            <div class="col-lg-3 col-md-6 mb-3">
                <div class="card border-0 bg-warning text-white">
                    <div class="card-body text-center">
                        <i class="fas fa-chart-bar fa-2x mb-2"></i>
                        <h4 class="mb-1">
                            <c:set var="totalMarks" value="0"/>
                            <c:set var="totalPossible" value="0"/>
                            <c:forEach var="grade" items="${grades}">
                                <c:set var="totalMarks" value="${totalMarks + grade.marks}"/>
                                <c:set var="totalPossible" value="${totalPossible + grade.totalMarks}"/>
                            </c:forEach>
                            <fmt:formatNumber value="${(totalMarks/totalPossible)*100}" maxFractionDigits="0"/>%
                        </h4>
                        <small>Class Average</small>
                    </div>
                </div>
            </div>
            <div class="col-lg-3 col-md-6 mb-3">
                <div class="card border-0 bg-info text-white">
                    <div class="card-body text-center">
                        <i class="fas fa-users fa-2x mb-2"></i>
                        <h4 class="mb-1">
                            <c:set var="uniqueStudents" value="${0}"/>
                            <c:set var="studentIds" value=""/>
                            <c:forEach var="grade" items="${grades}">
                                <c:if test="${!studentIds.contains(grade.studentId)}">
                                    <c:set var="uniqueStudents" value="${uniqueStudents + 1}"/>
                                    <c:set var="studentIds" value="${studentIds},${grade.studentId}"/>
                                </c:if>
                            </c:forEach>
                            ${uniqueStudents}
                        </h4>
                        <small>Students Graded</small>
                    </div>
                </div>
            </div>
        </div>
    </c:if>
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
                Are you sure you want to delete this grade? This action cannot be undone.
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                <form id="deleteForm" method="POST" style="display: inline;">
                    <button type="submit" class="btn btn-danger">
                        <i class="fas fa-trash me-1"></i>Delete Grade
                    </button>
                </form>
            </div>
        </div>
    </div>
</div>

<style>
.avatar-circle {
    width: 35px;
    height: 35px;
    border-radius: 50%;
    background: linear-gradient(135deg, #007bff, #0056b3);
    color: white;
    display: flex;
    align-items: center;
    justify-content: center;
    font-weight: bold;
    font-size: 12px;
}

.table-hover tbody tr:hover {
    background-color: rgba(0,123,255,0.05);
}

.progress {
    border-radius: 4px;
    background-color: rgba(0,0,0,0.1);
}

.btn-group .btn {
    margin-right: 2px;
}

.btn-group .btn:last-child {
    margin-right: 0;
}

.badge {
    font-size: 0.75rem;
    padding: 5px 8px;
}

.card {
    transition: all 0.3s ease;
}

.card:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 25px rgba(0,0,0,0.1) !important;
}

@media (max-width: 768px) {
    .btn-group {
        flex-direction: column;
    }

    .btn-group .btn {
        margin-bottom: 4px;
        margin-right: 0;
        border-radius: 0.25rem !important;
    }

    .table-responsive {
        font-size: 0.875rem;
    }

    .progress {
        width: 40px !important;
    }
}
</style>

<script>
function confirmDelete(gradeId) {
    const deleteForm = document.getElementById('deleteForm');
    deleteForm.action = '${pageContext.request.contextPath}/teacher/grade/delete?id=' + gradeId;
    const deleteModal = new bootstrap.Modal(document.getElementById('deleteModal'));
    deleteModal.show();
}

// Auto-submit form when filters change
document.getElementById('classFilter').addEventListener('change', function() {
    this.form.submit();
});

document.getElementById('subjectFilter').addEventListener('change', function() {
    this.form.submit();
});

document.getElementById('termFilter').addEventListener('change', function() {
    this.form.submit();
});
</script>

<jsp:include page="/common/footer.jsp"/>
