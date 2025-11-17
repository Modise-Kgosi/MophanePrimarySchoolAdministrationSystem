<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="title" value="Teacher Dashboard" scope="request"/>
<jsp:include page="/common/header.jsp">
    <jsp:param name="title" value="Teacher Dashboard"/>
</jsp:include>

<div class="container-fluid py-3">
    <!-- Welcome Section -->
    <div class="row mb-3">
        <div class="col-12">
            <div class="card gradient-bg text-white shadow-sm">
                <div class="card-body py-3">
                    <div class="d-flex align-items-center">
                        <div class="flex-grow-1">
                            <h4 class="mb-1 fw-bold">
                                <i class="fas fa-chalkboard-teacher me-2"></i>
                                Welcome, <c:choose><c:when test="${not empty teacher}">${teacher.fullName}</c:when><c:otherwise>${sessionScope.user.username}</c:otherwise></c:choose>!
                            </h4>
                            <p class="mb-0 opacity-75">
                                <i class="fas fa-user-tie me-1"></i> <c:out value="${teacher.department}" default="Teacher"/> Department |
                                <i class="fas fa-graduation-cap me-1"></i> <c:out value="${teacher.qualification}" default="Educator"/>
                            </p>
                        </div>
                        <div>
                            <img src="${pageContext.request.contextPath}/assets/images/MophaneLogo.png"
                                 alt="Mophane Primary School" class="dashboard-logo" style="height: 50px;">
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Quick Stats Cards -->
    <div class="row mb-3">
        <div class="col-lg-3 col-md-6 mb-2">
            <div class="card dashboard-card h-100 border-0 shadow-sm">
                <div class="card-body text-center py-3">
                    <div class="stat-icon classes-bg mb-2">
                        <i class="fas fa-door-open"></i>
                    </div>
                    <h4 class="card-title fw-bold text-info mb-1">
                        <c:out value="${totalClasses}" default="0"/>
                    </h4>
                    <p class="card-text text-muted mb-2 small">My Classes</p>
                    <a href="${pageContext.request.contextPath}/teacher/classes"
                       class="btn btn-sm btn-outline-info">
                        <i class="fas fa-eye me-1"></i>View Classes
                    </a>
                </div>
            </div>
        </div>

        <div class="col-lg-3 col-md-6 mb-2">
            <div class="card dashboard-card h-100 border-0 shadow-sm">
                <div class="card-body text-center py-3">
                    <div class="stat-icon students-bg mb-2">
                        <i class="fas fa-users"></i>
                    </div>
                    <h4 class="card-title fw-bold text-primary mb-1">
                        <c:out value="${totalStudents}" default="0"/>
                    </h4>
                    <p class="card-text text-muted mb-2 small">Total Students</p>
                    <a href="${pageContext.request.contextPath}/teacher/students"
                       class="btn btn-sm btn-outline-primary">
                        <i class="fas fa-eye me-1"></i>View Students
                    </a>
                </div>
            </div>
        </div>

        <div class="col-lg-3 col-md-6 mb-2">
            <div class="card dashboard-card h-100 border-0 shadow-sm">
                <div class="card-body text-center py-3">
                    <div class="stat-icon subjects-bg mb-2">
                        <i class="fas fa-book"></i>
                    </div>
                    <h4 class="card-title fw-bold text-warning mb-1">
                        <c:out value="${mySubjects.size()}" default="0"/>
                    </h4>
                    <p class="card-text text-muted mb-2 small">Subjects Teaching</p>
                    <a href="${pageContext.request.contextPath}/teacher/subjects"
                       class="btn btn-sm btn-outline-warning">
                        <i class="fas fa-eye me-1"></i>View Subjects
                    </a>
                </div>
            </div>
        </div>

        <div class="col-lg-3 col-md-6 mb-2">
            <div class="card dashboard-card h-100 border-0 shadow-sm">
                <div class="card-body text-center py-3">
                    <div class="stat-icon grades-bg mb-2">
                        <i class="fas fa-chart-line"></i>
                    </div>
                    <h4 class="card-title fw-bold text-success mb-1">
                        <c:out value="${gradesRecorded}" default="0"/>
                    </h4>
                    <p class="card-text text-muted mb-2 small">Grades Recorded</p>
                    <a href="${pageContext.request.contextPath}/teacher/grades"
                       class="btn btn-sm btn-outline-success">
                        <i class="fas fa-eye me-1"></i>Manage Grades
                    </a>
                </div>
            </div>
        </div>
    </div>

    <!-- Main Content Grid -->
    <div class="row mb-3">
        <!-- My Classes -->
        <div class="col-lg-8 mb-3">
            <div class="card border-0 shadow-sm">
                <div class="card-header bg-white border-bottom-0 py-2">
                    <h5 class="card-title mb-0">
                        <i class="fas fa-school me-2 text-primary"></i>My Classes
                    </h5>
                </div>
                <div class="card-body py-3">
                    <c:choose>
                        <c:when test="${not empty myClasses}">
                            <div class="row">
                                <c:forEach var="schoolClass" items="${myClasses}" varStatus="status">
                                    <div class="col-md-6 mb-3">
                                        <div class="card border class-card h-100">
                                            <div class="card-body">
                                                <div class="d-flex justify-content-between align-items-start mb-2">
                                                    <h6 class="card-title fw-bold mb-0">${schoolClass.className}</h6>
                                                    <span class="badge bg-primary">${schoolClass.grade}</span>
                                                </div>
                                                <p class="text-muted mb-2 small">${schoolClass.description}</p>
                                                <div class="mb-3">
                                                    <div class="d-flex justify-content-between align-items-center mb-1">
                                                        <small class="text-muted">Enrollment</small>
                                                        <small class="fw-bold">${schoolClass.currentEnrollment}/${schoolClass.capacity}</small>
                                                    </div>
                                                    <div class="progress" style="height: 6px;">
                                                        <div class="progress-bar" role="progressbar"
                                                             style="width: ${schoolClass.enrollmentPercentage}%"
                                                             aria-valuenow="${schoolClass.enrollmentPercentage}"
                                                             aria-valuemin="0" aria-valuemax="100">
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                                    <a href="${pageContext.request.contextPath}/teacher/students?classId=${schoolClass.classId}"
                                                       class="btn btn-sm btn-outline-primary">
                                                        <i class="fas fa-users me-1"></i>Students
                                                    </a>
                                                    <a href="${pageContext.request.contextPath}/teacher/grades?classId=${schoolClass.classId}"
                                                       class="btn btn-sm btn-outline-success">
                                                        <i class="fas fa-chart-line me-1"></i>Grades
                                                    </a>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="text-center py-4">
                                <i class="fas fa-door-open fa-3x text-muted mb-3"></i>
                                <h5 class="text-muted">No Classes Assigned</h5>
                                <p class="text-muted">Contact the administrator to get classes assigned to you.</p>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>

        <!-- Quick Actions -->
        <div class="col-lg-4 mb-3">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-header bg-white border-bottom-0 py-2">
                    <h5 class="card-title mb-0">
                        <i class="fas fa-bolt me-2 text-warning"></i>Quick Actions
                    </h5>
                </div>
                <div class="card-body py-3">
                    <div class="d-grid gap-2">
                        <a href="${pageContext.request.contextPath}/teacher/grade/add"
                           class="btn btn-outline-primary">
                            <i class="fas fa-plus-circle me-2"></i>Record New Grade
                        </a>
                        <a href="${pageContext.request.contextPath}/teacher/students"
                           class="btn btn-outline-info">
                            <i class="fas fa-search me-2"></i>Find Student
                        </a>
                        <a href="${pageContext.request.contextPath}/teacher/reports"
                           class="btn btn-outline-success">
                            <i class="fas fa-file-alt me-2"></i>Generate Report
                        </a>
                        <a href="${pageContext.request.contextPath}/teacher/student/enroll"
                           class="btn btn-outline-warning">
                            <i class="fas fa-user-plus me-2"></i>Enroll Student
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Content Grid -->
    <div class="row mb-3">
        <!-- Recent Grades -->
        <div class="col-lg-6 mb-3">
            <div class="card border-0 shadow-sm">
                <div class="card-header bg-white border-bottom-0 py-2">
                    <h5 class="card-title mb-0">
                        <i class="fas fa-clock me-2 text-info"></i>Recent Grades
                    </h5>
                </div>
                <div class="card-body py-3">
                    <c:choose>
                        <c:when test="${not empty recentGrades}">
                            <div class="list-group list-group-flush">
                                <c:forEach var="grade" items="${recentGrades}" varStatus="status">
                                    <div class="list-group-item border-0 px-0">
                                        <div class="d-flex justify-content-between align-items-start">
                                            <div class="ms-2 me-auto">
                                                <div class="fw-bold">${grade.studentName}</div>
                                                <small class="text-muted">${grade.subjectName} - ${grade.examType}</small>
                                            </div>
                                            <span class="badge bg-primary rounded-pill">${grade.marks}%</span>
                                        </div>
                                        <small class="text-muted">
                                            <fmt:formatDate value="${grade.dateRecorded}" pattern="MMM dd, yyyy"/>
                                        </small>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="text-center py-3">
                                <i class="fas fa-chart-line fa-2x text-muted mb-2"></i>
                                <p class="text-muted mb-0">No recent grades recorded</p>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>

        <!-- My Subjects -->
        <div class="col-lg-6 mb-3">
            <div class="card border-0 shadow-sm">
                <div class="card-header bg-white border-bottom-0 py-2">
                    <h5 class="card-title mb-0">
                        <i class="fas fa-book me-2 text-warning"></i>My Subjects
                    </h5>
                </div>
                <div class="card-body py-3">
                    <c:choose>
                        <c:when test="${not empty mySubjects}">
                            <div class="row">
                                <c:forEach var="subject" items="${mySubjects}" varStatus="status">
                                    <div class="col-md-6 mb-3">
                                        <div class="card border h-100 subject-card">
                                            <div class="card-body text-center">
                                                <div class="subject-icon mb-2">
                                                    <i class="fas fa-book-open fa-2x text-warning"></i>
                                                </div>
                                                <h6 class="card-title fw-bold">${subject.subjectName}</h6>
                                                <small class="text-muted">${subject.description}</small>
                                                <div class="mt-2">
                                                    <a href="${pageContext.request.contextPath}/teacher/grades?subjectId=${subject.subjectId}"
                                                       class="btn btn-sm btn-outline-warning">
                                                        <i class="fas fa-chart-bar me-1"></i>Grades
                                                    </a>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="text-center py-3">
                                <i class="fas fa-book fa-2x text-muted mb-2"></i>
                                <p class="text-muted mb-0">No subjects assigned</p>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Custom Styles for Teacher Dashboard -->
<style>
    .gradient-bg {
        background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
    }

    .dashboard-logo {
        height: 60px;
        width: auto;
        filter: brightness(0) invert(1);
    }

    .dashboard-card {
        transition: transform 0.2s ease-in-out, box-shadow 0.2s ease-in-out;
        border-radius: 12px;
    }

    .dashboard-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 10px 25px rgba(0,0,0,0.15) !important;
    }

    .stat-icon {
        width: 60px;
        height: 60px;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        margin: 0 auto;
        font-size: 1.5rem;
        color: white;
    }

    .students-bg { background: linear-gradient(45deg, #007bff, #0056b3); }
    .classes-bg { background: linear-gradient(45deg, #17a2b8, #117a8b); }
    .subjects-bg { background: linear-gradient(45deg, #ffc107, #e0a800); }
    .grades-bg { background: linear-gradient(45deg, #28a745, #1e7e34); }

    .avatar-sm {
        width: 32px;
        height: 32px;
    }

    .avatar-title {
        width: 100%;
        height: 100%;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 0.8rem;
    }

    .class-card {
        transition: all 0.2s ease-in-out;
    }

    .class-card:hover {
        transform: translateY(-3px);
        border-color: #007bff !important;
        box-shadow: 0 4px 8px rgba(0,123,255,0.1);
    }

    .subject-card {
        transition: all 0.3s ease;
    }

    .subject-card:hover {
        transform: translateY(-2px);
        box-shadow: 0 5px 20px rgba(0,0,0,0.1);
    }

    .subject-icon {
        opacity: 0.8;
        transition: all 0.3s ease;
    }

    .subject-card:hover .subject-icon {
        opacity: 1;
        transform: scale(1.1);
    }

    .progress {
        background-color: rgba(0,0,0,0.1);
    }

    /* Teacher-specific enhancements */
    .btn-lg {
        padding: 12px 20px;
        border-radius: 8px;
        transition: all 0.3s ease;
    }

    .btn-lg:hover {
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(0,0,0,0.2);
    }

    .list-group-item {
        transition: all 0.3s ease;
    }

    .list-group-item:hover {
        background-color: rgba(0,0,0,0.02);
        transform: translateX(5px);
    }

    /* Performance badges */
    .badge.fs-6 {
        font-size: 0.9rem !important;
        padding: 8px 12px;
    }

    .bg-primary-subtle {
        background-color: rgba(13, 110, 253, 0.1) !important;
    }

    .bg-success-subtle {
        background-color: rgba(25, 135, 84, 0.1) !important;
    }

    .bg-info-subtle {
        background-color: rgba(13, 202, 240, 0.1) !important;
    }

    .bg-warning-subtle {
        background-color: rgba(255, 193, 7, 0.1) !important;
    }

    /* Responsive adjustments */
    @media (max-width: 768px) {
        .dashboard-logo {
            height: 40px;
        }

        .stat-icon {
            width: 50px;
            height: 50px;
            font-size: 18px;
        }

        h2.fw-bold {
            font-size: 1.5rem;
        }

        .btn-lg {
            padding: 10px 16px;
            font-size: 0.9rem;
        }
    }
</style>

<jsp:include page="/common/footer.jsp"/>
