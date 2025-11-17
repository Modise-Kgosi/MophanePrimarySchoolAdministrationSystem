<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="title" value="My Subjects" scope="request"/>
<jsp:include page="/common/header.jsp">
    <jsp:param name="title" value="My Subjects"/>
</jsp:include>

<div class="container-fluid py-4">
    <!-- Page Header -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="d-flex justify-content-between align-items-center">
                <div>
                    <h1 class="h3 mb-0">
                        <i class="fas fa-book me-2 text-primary"></i>My Subjects
                    </h1>
                    <p class="text-muted">Subjects you are currently teaching</p>
                </div>
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb mb-0">
                        <li class="breadcrumb-item">
                            <a href="${pageContext.request.contextPath}/teacher/dashboard">Dashboard</a>
                        </li>
                        <li class="breadcrumb-item active">Subjects</li>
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

    <!-- Subject Statistics Cards -->
    <div class="row mb-4">
        <div class="col-lg-3 col-md-6 mb-3">
            <div class="card border-0 bg-primary text-white">
                <div class="card-body text-center">
                    <i class="fas fa-book fa-2x mb-2"></i>
                    <h4 class="mb-1">${mySubjects.size()}</h4>
                    <small>Subjects Teaching</small>
                </div>
            </div>
        </div>
        <div class="col-lg-3 col-md-6 mb-3">
            <div class="card border-0 bg-success text-white">
                <div class="card-body text-center">
                    <i class="fas fa-door-open fa-2x mb-2"></i>
                    <h4 class="mb-1">${myClasses.size()}</h4>
                    <small>Classes Teaching</small>
                </div>
            </div>
        </div>
        <div class="col-lg-3 col-md-6 mb-3">
            <div class="card border-0 bg-warning text-white">
                <div class="card-body text-center">
                    <i class="fas fa-users fa-2x mb-2"></i>
                    <h4 class="mb-1">
                        <c:set var="totalStudents" value="0"/>
                        <c:forEach var="schoolClass" items="${myClasses}">
                            <c:set var="totalStudents" value="${totalStudents + schoolClass.currentEnrollment}"/>
                        </c:forEach>
                        ${totalStudents}
                    </h4>
                    <small>Total Students</small>
                </div>
            </div>
        </div>
        <div class="col-lg-3 col-md-6 mb-3">
            <div class="card border-0 bg-info text-white">
                <div class="card-body text-center">
                    <i class="fas fa-chart-line fa-2x mb-2"></i>
                    <h4 class="mb-1">
                        <c:set var="avgSum" value="0"/>
                        <c:set var="avgCount" value="0"/>
                        <c:forEach var="subject" items="${mySubjects}">
                            <c:set var="stats" value="${subjectStats[subject.subjectName]}"/>
                            <c:if test="${not empty stats and stats.averageGrade > 0}">
                                <c:set var="avgSum" value="${avgSum + stats.averageGrade}"/>
                                <c:set var="avgCount" value="${avgCount + 1}"/>
                            </c:if>
                        </c:forEach>
                        <c:choose>
                            <c:when test="${avgCount > 0}">
                                <fmt:formatNumber value="${avgSum / avgCount}" maxFractionDigits="1"/>%
                            </c:when>
                            <c:otherwise>N/A</c:otherwise>
                        </c:choose>
                    </h4>
                    <small>Overall Average</small>
                </div>
            </div>
        </div>
    </div>

    <!-- Subjects List -->
    <div class="card border-0 shadow-sm">
        <div class="card-header bg-white border-bottom-0">
            <div class="d-flex justify-content-between align-items-center">
                <h5 class="card-title mb-0">
                    <i class="fas fa-list me-2 text-primary"></i>Subjects Overview
                </h5>
                <div class="d-flex gap-2">
                    <div class="btn-group" role="group">
                        <input type="radio" class="btn-check" name="viewType" id="gridView" autocomplete="off" checked>
                        <label class="btn btn-outline-primary btn-sm" for="gridView">
                            <i class="fas fa-th"></i>
                        </label>
                        <input type="radio" class="btn-check" name="viewType" id="listView" autocomplete="off">
                        <label class="btn btn-outline-primary btn-sm" for="listView">
                            <i class="fas fa-list"></i>
                        </label>
                    </div>
                </div>
            </div>
        </div>
        <div class="card-body">
            <c:choose>
                <c:when test="${not empty mySubjects}">
                    <!-- Grid View -->
                    <div id="gridViewContent" class="subjects-grid">
                        <div class="row">
                            <c:forEach var="subject" items="${mySubjects}" varStatus="status">
                                <div class="col-lg-4 col-md-6 mb-4">
                                    <div class="card subject-card h-100 border">
                                        <div class="card-header bg-light">
                                            <div class="d-flex justify-content-between align-items-center">
                                                <h6 class="mb-0 fw-bold text-primary">${subject.subjectName}</h6>
                                                <span class="badge bg-primary">${subject.subjectCode}</span>
                                            </div>
                                        </div>
                                        <div class="card-body">
                                            <p class="card-text text-muted small">${subject.description}</p>

                                            <c:set var="stats" value="${subjectStats[subject.subjectName]}"/>

                                            <div class="subject-stats">
                                                <div class="stat-item">
                                                    <i class="fas fa-door-open text-success me-2"></i>
                                                    <span class="fw-bold">${stats.classCount}</span>
                                                    <small class="text-muted">Classes</small>
                                                </div>
                                                <div class="stat-item">
                                                    <i class="fas fa-users text-info me-2"></i>
                                                    <span class="fw-bold">${stats.studentCount}</span>
                                                    <small class="text-muted">Students</small>
                                                </div>
                                                <c:if test="${stats.averageGrade > 0}">
                                                    <div class="stat-item">
                                                        <i class="fas fa-chart-line text-warning me-2"></i>
                                                        <span class="fw-bold">
                                                            <fmt:formatNumber value="${stats.averageGrade}" maxFractionDigits="1"/>%
                                                        </span>
                                                        <small class="text-muted">Average</small>
                                                    </div>
                                                </c:if>
                                            </div>

                                            <div class="progress mb-3" style="height: 8px;">
                                                <c:set var="progressValue" value="${stats.averageGrade}"/>
                                                <div class="progress-bar
                                                     ${progressValue >= 80 ? 'bg-success' :
                                                       progressValue >= 60 ? 'bg-warning' :
                                                       progressValue >= 40 ? 'bg-info' : 'bg-danger'}"
                                                     style="width: ${progressValue}%"></div>
                                            </div>
                                        </div>
                                        <div class="card-footer bg-transparent">
                                            <div class="d-grid gap-2 d-md-flex">
                                                <a href="${pageContext.request.contextPath}/teacher/grades?subjectId=${subject.subjectId}"
                                                   class="btn btn-primary btn-sm flex-fill">
                                                    <i class="fas fa-chart-bar me-1"></i>View Grades
                                                </a>
                                                <a href="${pageContext.request.contextPath}/teacher/grade/add?subjectId=${subject.subjectId}"
                                                   class="btn btn-success btn-sm flex-fill">
                                                    <i class="fas fa-plus me-1"></i>Add Grade
                                                </a>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </div>

                    <!-- List View -->
                    <div id="listViewContent" class="subjects-list d-none">
                        <div class="table-responsive">
                            <table class="table table-hover">
                                <thead class="table-light">
                                    <tr>
                                        <th>Subject</th>
                                        <th>Code</th>
                                        <th>Classes</th>
                                        <th>Students</th>
                                        <th>Average</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="subject" items="${mySubjects}">
                                        <tr>
                                            <td>
                                                <div class="d-flex align-items-center">
                                                    <div class="subject-icon me-3">
                                                        <i class="fas fa-book text-primary"></i>
                                                    </div>
                                                    <div>
                                                        <div class="fw-bold">${subject.subjectName}</div>
                                                        <small class="text-muted">${subject.description}</small>
                                                    </div>
                                                </div>
                                            </td>
                                            <td>
                                                <span class="badge bg-primary">${subject.subjectCode}</span>
                                            </td>
                                            <td>
                                                <c:set var="stats" value="${subjectStats[subject.subjectName]}"/>
                                                <span class="fw-bold">${stats.classCount}</span>
                                            </td>
                                            <td>
                                                <span class="fw-bold">${stats.studentCount}</span>
                                            </td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${stats.averageGrade > 0}">
                                                        <span class="badge
                                                              ${stats.averageGrade >= 80 ? 'bg-success' :
                                                                stats.averageGrade >= 60 ? 'bg-warning' :
                                                                stats.averageGrade >= 40 ? 'bg-info' : 'bg-danger'}">
                                                            <fmt:formatNumber value="${stats.averageGrade}" maxFractionDigits="1"/>%
                                                        </span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="text-muted">No grades yet</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td>
                                                <div class="btn-group" role="group">
                                                    <a href="${pageContext.request.contextPath}/teacher/grades?subjectId=${subject.subjectId}"
                                                       class="btn btn-sm btn-outline-primary" title="View Grades">
                                                        <i class="fas fa-chart-bar"></i>
                                                    </a>
                                                    <a href="${pageContext.request.contextPath}/teacher/grade/add?subjectId=${subject.subjectId}"
                                                       class="btn btn-sm btn-outline-success" title="Add Grade">
                                                        <i class="fas fa-plus"></i>
                                                    </a>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </c:when>
                <c:otherwise>
                    <!-- No subjects assigned -->
                    <div class="text-center py-5">
                        <i class="fas fa-book fa-4x text-muted mb-3"></i>
                        <h4 class="text-muted">No Subjects Assigned</h4>
                        <p class="text-muted">You haven't been assigned to teach any subjects yet. Please contact your administrator.</p>
                        <a href="${pageContext.request.contextPath}/teacher/dashboard" class="btn btn-primary">
                            <i class="fas fa-arrow-left me-1"></i>Back to Dashboard
                        </a>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <!-- Quick Actions -->
    <c:if test="${not empty mySubjects}">
        <div class="card border-0 shadow-sm mt-4">
            <div class="card-header bg-light">
                <h6 class="card-title mb-0">
                    <i class="fas fa-lightning-bolt me-2 text-warning"></i>Quick Actions
                </h6>
            </div>
            <div class="card-body">
                <div class="row">
                    <div class="col-md-3 mb-2">
                        <a href="${pageContext.request.contextPath}/teacher/grades" class="btn btn-outline-primary w-100">
                            <i class="fas fa-chart-bar me-1"></i>View All Grades
                        </a>
                    </div>
                    <div class="col-md-3 mb-2">
                        <a href="${pageContext.request.contextPath}/teacher/grade/add" class="btn btn-outline-success w-100">
                            <i class="fas fa-plus me-1"></i>Add New Grade
                        </a>
                    </div>
                    <div class="col-md-3 mb-2">
                        <a href="${pageContext.request.contextPath}/teacher/reports" class="btn btn-outline-info w-100">
                            <i class="fas fa-file-chart me-1"></i>Generate Reports
                        </a>
                    </div>
                    <div class="col-md-3 mb-2">
                        <a href="${pageContext.request.contextPath}/teacher/classes" class="btn btn-outline-secondary w-100">
                            <i class="fas fa-door-open me-1"></i>View Classes
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </c:if>
</div>

<style>
.subject-card {
    transition: all 0.3s ease;
    border: 2px solid #dee2e6;
}

.subject-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 8px 25px rgba(0,0,0,0.1);
    border-color: #007bff;
}

.subject-stats .stat-item {
    display: flex;
    align-items: center;
    margin-bottom: 0.5rem;
}

.subject-icon {
    width: 40px;
    height: 40px;
    border-radius: 50%;
    background-color: #f8f9fa;
    display: flex;
    align-items: center;
    justify-content: center;
}

.progress {
    background-color: rgba(0,0,0,0.1);
}

.btn-group .btn {
    border-radius: 0.375rem;
}

@media (max-width: 768px) {
    .d-md-flex {
        flex-direction: column;
    }

    .subject-stats {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 0.5rem;
    }
}
</style>

<script>
// Toggle between grid and list view
document.addEventListener('DOMContentLoaded', function() {
    const gridView = document.getElementById('gridView');
    const listView = document.getElementById('listView');
    const gridContent = document.getElementById('gridViewContent');
    const listContent = document.getElementById('listViewContent');

    gridView.addEventListener('change', function() {
        if (this.checked) {
            gridContent.classList.remove('d-none');
            listContent.classList.add('d-none');
        }
    });

    listView.addEventListener('change', function() {
        if (this.checked) {
            gridContent.classList.add('d-none');
            listContent.classList.remove('d-none');
        }
    });
});
</script>

<jsp:include page="/common/footer.jsp"/>
