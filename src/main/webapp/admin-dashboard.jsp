<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="title" value="Admin Dashboard" scope="request"/>
<jsp:include page="/common/header.jsp">
    <jsp:param name="title" value="Admin Dashboard"/>
</jsp:include>

<div class="container-fluid py-4">
    <!-- Welcome Section -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="card gradient-bg text-white shadow-lg">
                <div class="card-body">
                    <div class="d-flex align-items-center">
                        <div class="flex-grow-1">
                            <h2 class="mb-1 fw-bold">
                                <i class="fas fa-tachometer-alt me-2"></i>
                                Welcome, <c:out value="${sessionScope.user.username}"/>!
                            </h2>
                            <p class="mb-0 opacity-75">
                                <i class="fas fa-user-shield me-1"></i> System Administrator |
                                <i class="fas fa-calendar me-1"></i> <fmt:formatDate value="<%=new java.util.Date()%>" pattern="EEEE, MMMM dd, yyyy"/>
                            </p>
                        </div>
                        <div>
                            <img src="${pageContext.request.contextPath}/assets/images/MophaneLogo.png"
                                 alt="Mophane Primary School" class="dashboard-logo">
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Quick Stats Cards -->
    <div class="row mb-4">
        <div class="col-xl-3 col-lg-6 col-md-6 mb-3">
            <div class="card dashboard-card h-100 border-0 shadow-sm">
                <div class="card-body text-center">
                    <div class="stat-icon students-bg mb-3">
                        <i class="fas fa-user-graduate"></i>
                    </div>
                    <h3 class="card-title fw-bold text-primary">
                        <c:out value="${totalStudents}" default="0"/>
                    </h3>
                    <p class="card-text text-muted mb-3">Total Students</p>
                    <a href="${pageContext.request.contextPath}/admin/students"
                       class="btn btn-sm btn-outline-primary">
                        <i class="fas fa-eye me-1"></i>View Details
                    </a>
                </div>
            </div>
        </div>

        <div class="col-xl-3 col-lg-6 col-md-6 mb-3">
            <div class="card dashboard-card h-100 border-0 shadow-sm">
                <div class="card-body text-center">
                    <div class="stat-icon teachers-bg mb-3">
                        <i class="fas fa-chalkboard-teacher"></i>
                    </div>
                    <h3 class="card-title fw-bold text-success">
                        <c:out value="${totalTeachers}" default="0"/>
                    </h3>
                    <p class="card-text text-muted mb-3">Total Teachers</p>
                    <a href="${pageContext.request.contextPath}/admin/teachers"
                       class="btn btn-sm btn-outline-success">
                        <i class="fas fa-eye me-1"></i>View Details
                    </a>
                </div>
            </div>
        </div>

        <div class="col-xl-3 col-lg-6 col-md-6 mb-3">
            <div class="card dashboard-card h-100 border-0 shadow-sm">
                <div class="card-body text-center">
                    <div class="stat-icon classes-bg mb-3">
                        <i class="fas fa-door-open"></i>
                    </div>
                    <h3 class="card-title fw-bold text-warning">
                        <c:out value="${totalClasses}" default="0"/>
                    </h3>
                    <p class="card-text text-muted mb-3">Total Classes</p>
                    <a href="${pageContext.request.contextPath}/admin/classes"
                       class="btn btn-sm btn-outline-warning">
                        <i class="fas fa-eye me-1"></i>View Details
                    </a>
                </div>
            </div>
        </div>

        <div class="col-xl-3 col-lg-6 col-md-6 mb-3">
            <div class="card dashboard-card h-100 border-0 shadow-sm">
                <div class="card-body text-center">
                    <div class="stat-icon subjects-bg mb-3">
                        <i class="fas fa-book"></i>
                    </div>
                    <h3 class="card-title fw-bold text-info">
                        <c:out value="${totalSubjects}" default="0"/>
                    </h3>
                    <p class="card-text text-muted mb-3">Total Subjects</p>
                    <a href="${pageContext.request.contextPath}/admin/subjects"
                       class="btn btn-sm btn-outline-info">
                        <i class="fas fa-eye me-1"></i>View Details
                    </a>
                </div>
            </div>
        </div>
    </div>

    <!-- Quick Actions & Recent Activity -->
    <div class="row mb-4">
        <!-- Quick Actions -->
        <div class="col-lg-4 mb-4">
            <div class="card h-100 shadow-sm">
                <div class="card-header bg-primary text-white">
                    <h5 class="card-title mb-0">
                        <i class="fas fa-plus-circle me-2"></i>Quick Actions
                    </h5>
                </div>
                <div class="card-body">
                    <div class="d-grid gap-2">
                        <a href="${pageContext.request.contextPath}/admin/student/add"
                           class="btn btn-outline-primary">
                            <i class="fas fa-user-plus me-2"></i>Add New Student
                        </a>
                        <a href="${pageContext.request.contextPath}/admin/teacher/add"
                           class="btn btn-outline-success">
                            <i class="fas fa-chalkboard-teacher me-2"></i>Add New Teacher
                        </a>
                        <a href="${pageContext.request.contextPath}/admin/class/add"
                           class="btn btn-outline-warning">
                            <i class="fas fa-plus me-2"></i>Create New Class
                        </a>
                        <a href="${pageContext.request.contextPath}/admin/subject/add"
                           class="btn btn-outline-info">
                            <i class="fas fa-book-medical me-2"></i>Add New Subject
                        </a>
                    </div>
                </div>
            </div>
        </div>

        <!-- Top Performing Students -->
        <div class="col-lg-8 mb-4">
            <div class="card h-100 shadow-sm">
                <div class="card-header bg-light">
                    <div class="d-flex justify-content-between align-items-center">
                        <h5 class="card-title mb-0">
                            <i class="fas fa-trophy me-2"></i>Top Performing Students
                        </h5>
                        <a href="${pageContext.request.contextPath}/admin/grades"
                           class="btn btn-sm btn-primary">
                            View All Grades
                        </a>
                    </div>
                </div>
                <div class="card-body">
                    <c:choose>
                        <c:when test="${not empty topPerformers}">
                            <div class="table-responsive">
                                <table class="table table-hover mb-0">
                                    <thead class="table-light">
                                        <tr>
                                            <th>Rank</th>
                                            <th>Name</th>
                                            <th>Class</th>
                                            <th>Average Score</th>
                                            <th>Performance</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="performer" items="${topPerformers}" varStatus="status">
                                            <c:set var="student" value="${performer.student}" />
                                            <c:set var="average" value="${performer.average}" />
                                            <tr>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${status.index == 0}">
                                                            <span class="rank-badge gold">
                                                                <i class="fas fa-trophy"></i> 1st
                                                            </span>
                                                        </c:when>
                                                        <c:when test="${status.index == 1}">
                                                            <span class="rank-badge silver">
                                                                <i class="fas fa-medal"></i> 2nd
                                                            </span>
                                                        </c:when>
                                                        <c:when test="${status.index == 2}">
                                                            <span class="rank-badge bronze">
                                                                <i class="fas fa-medal"></i> 3rd
                                                            </span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="rank-badge">
                                                                #${status.index + 1}
                                                            </span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td>
                                                    <div class="d-flex align-items-center">
                                                        <div class="avatar bg-primary text-white me-2">
                                                            <c:out value="${student.firstName.substring(0,1)}${student.lastName.substring(0,1)}"/>
                                                        </div>
                                                        <div>
                                                            <div class="fw-semibold">
                                                                <c:out value="${student.firstName} ${student.lastName}"/>
                                                            </div>
                                                            <small class="text-muted">
                                                                <c:out value="${student.gender == 'M' ? 'Male' : 'Female'}"/>
                                                            </small>
                                                        </div>
                                                    </div>
                                                </td>
                                                <td>
                                                    <span class="badge bg-info">
                                                        ${performer.className}
                                                    </span>
                                                </td>
                                                <td>
                                                    <strong class="text-primary">
                                                        <fmt:formatNumber value="${average}" maxFractionDigits="1"/>%
                                                    </strong>
                                                    <br>
                                                    <small class="text-muted">${performer.subjectCount} subjects</small>
                                                </td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${average >= 80}">
                                                            <span class="badge bg-success">
                                                                <i class="fas fa-star me-1"></i>Excellent
                                                            </span>
                                                        </c:when>
                                                        <c:when test="${average >= 60}">
                                                            <span class="badge bg-primary">
                                                                <i class="fas fa-thumbs-up me-1"></i>Good
                                                            </span>
                                                        </c:when>
                                                        <c:when test="${average >= 50}">
                                                            <span class="badge bg-warning">
                                                                <i class="fas fa-check me-1"></i>Fair
                                                            </span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge bg-danger">
                                                                <i class="fas fa-arrow-up me-1"></i>Improving
                                                            </span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="text-center py-4">
                                <i class="fas fa-chart-line fa-3x text-muted mb-3"></i>
                                <h5 class="text-muted">No Grade Data Available</h5>
                                <p class="text-muted">Add grades to students to see top performers.</p>
                                <a href="${pageContext.request.contextPath}/admin/grade/add"
                                   class="btn btn-primary">
                                    <i class="fas fa-plus me-2"></i>Add Grades
                                </a>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>

    <!-- Classes Overview -->
    <div class="row">
        <div class="col-12">
            <div class="card shadow-sm">
                <div class="card-header bg-light">
                    <div class="d-flex justify-content-between align-items-center">
                        <h5 class="card-title mb-0">
                            <i class="fas fa-school me-2"></i>Classes Overview
                        </h5>
                        <a href="${pageContext.request.contextPath}/admin/classes"
                           class="btn btn-sm btn-primary">
                            Manage Classes
                        </a>
                    </div>
                </div>
                <div class="card-body">
                    <c:choose>
                        <c:when test="${not empty classes}">
                            <div class="row">
                                <c:forEach var="schoolClass" items="${classes}" varStatus="status">
                                    <div class="col-xl-3 col-lg-4 col-md-6 mb-3">
                                        <div class="card border class-card h-100">
                                            <div class="card-body text-center">
                                                <div class="class-icon mb-3">
                                                    <i class="fas fa-door-open fa-2x text-primary"></i>
                                                </div>
                                                <h6 class="card-title fw-bold">
                                                    <c:out value="${schoolClass.className}"/>
                                                </h6>
                                                <p class="text-muted mb-2">
                                                    <c:out value="${schoolClass.grade}"/>
                                                </p>
                                                <div class="mb-2">
                                                    <small class="text-muted">
                                                        Capacity: <span class="fw-semibold">
                                                            <c:out value="${schoolClass.currentEnrollment}"/>/<c:out value="${schoolClass.capacity}"/>
                                                        </span>
                                                    </small>
                                                </div>
                                                <div class="progress mb-3" style="height: 5px;">
                                                    <div class="progress-bar bg-primary" role="progressbar"
                                                         style="width: ${(schoolClass.currentEnrollment / schoolClass.capacity) * 100}%"></div>
                                                </div>
                                                <c:choose>
                                                    <c:when test="${schoolClass.active}">
                                                        <span class="badge bg-success">
                                                            <i class="fas fa-check-circle me-1"></i>Active
                                                        </span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge bg-secondary">
                                                            <i class="fas fa-pause-circle me-1"></i>Inactive
                                                        </span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="text-center py-4">
                                <i class="fas fa-door-open fa-3x text-muted mb-3"></i>
                                <h5 class="text-muted">No Classes Found</h5>
                                <p class="text-muted">Create your first class to get started.</p>
                                <a href="${pageContext.request.contextPath}/admin/class/add"
                                   class="btn btn-primary">
                                    <i class="fas fa-plus me-2"></i>Create First Class
                                </a>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Custom Styles for Dashboard -->
<style>
    .gradient-bg {
        background: linear-gradient(135deg, var(--primary-blue) 0%, var(--secondary-blue) 100%);
    }

    .dashboard-logo {
        height: 60px;
        width: auto;
        filter: brightness(1.2);
    }

    .dashboard-card {
        transition: all 0.3s ease;
        border-radius: 12px;
    }

    .dashboard-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 10px 30px rgba(0,0,0,0.15) !important;
    }

    .stat-icon {
        width: 70px;
        height: 70px;
        display: flex;
        align-items: center;
        justify-content: center;
        border-radius: 50%;
        margin: 0 auto;
        font-size: 24px;
        color: white;
    }

    .students-bg { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); }
    .teachers-bg { background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%); }
    .classes-bg { background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%); }
    .subjects-bg { background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%); }

    .avatar {
        width: 35px;
        height: 35px;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 12px;
        font-weight: bold;
        flex-shrink: 0;
    }

    .class-card {
        transition: all 0.3s ease;
    }

    .class-card:hover {
        transform: translateY(-3px);
        box-shadow: 0 8px 25px rgba(0,0,0,0.1);
    }

    .class-icon {
        opacity: 0.8;
    }

    .progress {
        background-color: rgba(0,0,0,0.1);
    }

    .rank-badge {
        display: inline-block;
        padding: 4px 12px;
        border-radius: 20px;
        font-weight: bold;
        font-size: 0.85rem;
    }

    .rank-badge.gold {
        background: linear-gradient(135deg, #FFD700 0%, #FFA500 100%);
        color: #fff;
    }

    .rank-badge.silver {
        background: linear-gradient(135deg, #C0C0C0 0%, #808080 100%);
        color: #fff;
    }

    .rank-badge.bronze {
        background: linear-gradient(135deg, #CD7F32 0%, #8B4513 100%);
        color: #fff;
    }

    .rank-badge:not(.gold):not(.silver):not(.bronze) {
        background-color: #f8f9fa;
        color: #495057;
        border: 1px solid #dee2e6;
    }
</style>

<jsp:include page="/common/footer.jsp"/>
