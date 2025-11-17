<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="title" value="My Classes" scope="request"/>
<jsp:include page="/common/header.jsp">
    <jsp:param name="title" value="My Classes"/>
</jsp:include>

<div class="container-fluid py-4">
    <!-- Page Header -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="d-flex justify-content-between align-items-center">
                <div>
                    <h1 class="h3 mb-0">
                        <i class="fas fa-school me-2 text-primary"></i>My Classes
                    </h1>
                    <p class="text-muted">Manage your assigned classes and students</p>
                </div>
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb mb-0">
                        <li class="breadcrumb-item">
                            <a href="${pageContext.request.contextPath}/teacher/dashboard">Dashboard</a>
                        </li>
                        <li class="breadcrumb-item active">My Classes</li>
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

    <!-- Classes Grid -->
    <div class="row">
        <c:choose>
            <c:when test="${not empty classes}">
                <c:forEach var="schoolClass" items="${classes}" varStatus="status">
                    <div class="col-xl-4 col-lg-6 col-md-6 mb-4">
                        <div class="card class-card h-100 border-0 shadow-sm">
                            <div class="card-header bg-gradient-primary text-white border-0">
                                <div class="d-flex justify-content-between align-items-center">
                                    <h5 class="card-title mb-0 fw-bold">${schoolClass.className}</h5>
                                    <span class="badge bg-white text-primary fs-6">${schoolClass.grade}</span>
                                </div>
                                <p class="card-text mb-0 opacity-75 small">${schoolClass.description}</p>
                            </div>
                            <div class="card-body">
                                <!-- Class Statistics -->
                                <div class="row text-center mb-3">
                                    <div class="col-6">
                                        <div class="border-end">
                                            <h4 class="mb-1 text-primary fw-bold">${schoolClass.currentEnrollment}</h4>
                                            <small class="text-muted">Students</small>
                                        </div>
                                    </div>
                                    <div class="col-6">
                                        <h4 class="mb-1 text-success fw-bold">${schoolClass.capacity}</h4>
                                        <small class="text-muted">Capacity</small>
                                    </div>
                                </div>

                                <!-- Enrollment Progress -->
                                <div class="mb-3">
                                    <div class="d-flex justify-content-between align-items-center mb-2">
                                        <small class="text-muted">Class Enrollment</small>
                                        <small class="fw-bold">${schoolClass.enrollmentPercentage}%</small>
                                    </div>
                                    <div class="progress" style="height: 8px;">
                                        <div class="progress-bar bg-gradient-primary"
                                             role="progressbar"
                                             style="width: ${schoolClass.enrollmentPercentage}%"
                                             aria-valuenow="${schoolClass.enrollmentPercentage}"
                                             aria-valuemin="0"
                                             aria-valuemax="100">
                                        </div>
                                    </div>
                                </div>

                                <!-- Class Schedule Info -->
                                <div class="row mb-3">
                                    <div class="col-12">
                                        <div class="d-flex align-items-center mb-2">
                                            <i class="fas fa-calendar text-muted me-2"></i>
                                            <span class="small text-muted">Class Schedule</span>
                                        </div>
                                        <div class="ps-3">
                                            <small class="text-muted">Monday - Friday, 8:00 AM - 3:00 PM</small>
                                        </div>
                                    </div>
                                </div>

                                <!-- Action Buttons -->
                                <div class="d-grid gap-2">
                                    <div class="btn-group" role="group">
                                        <a href="${pageContext.request.contextPath}/teacher/students?classId=${schoolClass.classId}"
                                           class="btn btn-outline-primary btn-sm">
                                            <i class="fas fa-users me-1"></i>View Students
                                        </a>
                                        <a href="${pageContext.request.contextPath}/teacher/grades?classId=${schoolClass.classId}"
                                           class="btn btn-outline-success btn-sm">
                                            <i class="fas fa-chart-line me-1"></i>Grades
                                        </a>
                                    </div>
                                    <div class="btn-group" role="group">
                                        <a href="${pageContext.request.contextPath}/teacher/student/enroll?classId=${schoolClass.classId}"
                                           class="btn btn-outline-warning btn-sm">
                                            <i class="fas fa-user-plus me-1"></i>Enroll Student
                                        </a>
                                        <a href="${pageContext.request.contextPath}/teacher/reports?classId=${schoolClass.classId}"
                                           class="btn btn-outline-info btn-sm">
                                            <i class="fas fa-file-alt me-1"></i>Reports
                                        </a>
                                    </div>
                                </div>
                            </div>
                            <div class="card-footer bg-light border-0">
                                <div class="d-flex align-items-center text-muted">
                                    <i class="fas fa-clock me-2"></i>
                                    <small>Last updated: <fmt:formatDate value="<%=new java.util.Date()%>" pattern="MMM dd, yyyy"/></small>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </c:when>
            <c:otherwise>
                <div class="col-12">
                    <div class="card border-0 shadow-sm">
                        <div class="card-body text-center py-5">
                            <i class="fas fa-door-open fa-4x text-muted mb-3"></i>
                            <h4 class="text-muted mb-3">No Classes Assigned</h4>
                            <p class="text-muted mb-4">
                                You don't have any classes assigned yet. Contact the administrator to get classes assigned to you.
                            </p>
                            <a href="${pageContext.request.contextPath}/teacher/dashboard" class="btn btn-primary">
                                <i class="fas fa-arrow-left me-1"></i>Back to Dashboard
                            </a>
                        </div>
                    </div>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <!-- Class Statistics Summary -->
    <c:if test="${not empty classes}">
        <div class="row mt-4">
            <div class="col-12">
                <div class="card border-0 shadow-sm">
                    <div class="card-header bg-white border-bottom-0">
                        <h5 class="card-title mb-0">
                            <i class="fas fa-chart-bar me-2 text-primary"></i>Class Summary
                        </h5>
                    </div>
                    <div class="card-body">
                        <div class="row text-center">
                            <div class="col-lg-3 col-md-6 mb-3">
                                <div class="bg-primary text-white rounded p-3">
                                    <i class="fas fa-door-open fa-2x mb-2"></i>
                                    <h4 class="mb-1">${classes.size()}</h4>
                                    <small>Total Classes</small>
                                </div>
                            </div>
                            <div class="col-lg-3 col-md-6 mb-3">
                                <div class="bg-success text-white rounded p-3">
                                    <i class="fas fa-users fa-2x mb-2"></i>
                                    <h4 class="mb-1">
                                        <c:set var="totalStudents" value="0"/>
                                        <c:forEach var="schoolClass" items="${classes}">
                                            <c:set var="totalStudents" value="${totalStudents + schoolClass.currentEnrollment}"/>
                                        </c:forEach>
                                        ${totalStudents}
                                    </h4>
                                    <small>Total Students</small>
                                </div>
                            </div>
                            <div class="col-lg-3 col-md-6 mb-3">
                                <div class="bg-warning text-white rounded p-3">
                                    <i class="fas fa-percentage fa-2x mb-2"></i>
                                    <h4 class="mb-1">
                                        <c:set var="totalCapacity" value="0"/>
                                        <c:forEach var="schoolClass" items="${classes}">
                                            <c:set var="totalCapacity" value="${totalCapacity + schoolClass.capacity}"/>
                                        </c:forEach>
                                        <fmt:formatNumber value="${totalStudents / totalCapacity * 100}" maxFractionDigits="0"/>%
                                    </h4>
                                    <small>Avg Enrollment</small>
                                </div>
                            </div>
                            <div class="col-lg-3 col-md-6 mb-3">
                                <div class="bg-info text-white rounded p-3">
                                    <i class="fas fa-chart-line fa-2x mb-2"></i>
                                    <h4 class="mb-1">${totalCapacity - totalStudents}</h4>
                                    <small>Available Spots</small>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </c:if>
</div>

<style>
.bg-gradient-primary {
    background: linear-gradient(135deg, #007bff 0%, #0056b3 100%);
}

.class-card {
    transition: all 0.3s ease;
    transform: translateY(0);
}

.class-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 10px 30px rgba(0,0,0,0.15) !important;
}

.progress-bar {
    transition: width 0.6s ease;
}

.btn-group .btn {
    flex: 1;
}

.card-header {
    border-radius: 0.375rem 0.375rem 0 0 !important;
}

/* Color variations for different class cards */
.class-card:nth-child(3n+1) .card-header {
    background: linear-gradient(135deg, #007bff 0%, #0056b3 100%) !important;
}

.class-card:nth-child(3n+2) .card-header {
    background: linear-gradient(135deg, #28a745 0%, #1e7e34 100%) !important;
}

.class-card:nth-child(3n+3) .card-header {
    background: linear-gradient(135deg, #ffc107 0%, #e0a800 100%) !important;
}

.class-card:nth-child(3n+2) .progress-bar,
.class-card:nth-child(3n+2) .text-primary {
    background: linear-gradient(135deg, #28a745 0%, #1e7e34 100%) !important;
    color: #28a745 !important;
}

.class-card:nth-child(3n+3) .progress-bar,
.class-card:nth-child(3n+3) .text-primary {
    background: linear-gradient(135deg, #ffc107 0%, #e0a800 100%) !important;
    color: #ffc107 !important;
}

@media (max-width: 768px) {
    .btn-group {
        flex-direction: column;
    }

    .btn-group .btn {
        margin-bottom: 0.5rem;
        border-radius: 0.25rem !important;
    }
}
</style>

<jsp:include page="/common/footer.jsp"/>
