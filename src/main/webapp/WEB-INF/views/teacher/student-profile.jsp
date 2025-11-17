<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="title" value="Student Profile" scope="request"/>
<jsp:include page="/common/header.jsp">
    <jsp:param name="title" value="Student Profile"/>
</jsp:include>

<div class="container-fluid py-4">
    <!-- Page Header -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="d-flex justify-content-between align-items-center">
                <div>
                    <h1 class="h3 mb-0">
                        <i class="fas fa-user-graduate me-2 text-primary"></i>Student Profile
                    </h1>
                    <p class="text-muted">Detailed view of student information and performance</p>
                </div>
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb mb-0">
                        <li class="breadcrumb-item">
                            <a href="${pageContext.request.contextPath}/teacher/dashboard">Dashboard</a>
                        </li>
                        <li class="breadcrumb-item">
                            <a href="${pageContext.request.contextPath}/teacher/students">Students</a>
                        </li>
                        <li class="breadcrumb-item active">Profile</li>
                    </ol>
                </nav>
            </div>
        </div>
    </div>

    <!-- Student Information Card -->
    <div class="row mb-4">
        <div class="col-lg-4">
            <div class="card border-0 shadow-sm">
                <div class="card-header bg-gradient-primary text-white">
                    <h5 class="card-title mb-0">
                        <i class="fas fa-id-card me-2"></i>Student Information
                    </h5>
                </div>
                <div class="card-body">
                    <div class="text-center mb-3">
                        <div class="avatar-circle-large mx-auto">
                            ${student.firstName.substring(0,1)}${student.lastName.substring(0,1)}
                        </div>
                        <h5 class="mt-3 mb-1">${student.firstName} ${student.lastName}</h5>
                        <p class="text-muted small">Student ID: ${student.studentId}</p>
                    </div>

                    <div class="student-info">
                        <div class="info-row">
                            <i class="fas fa-door-open text-primary me-2"></i>
                            <strong>Class:</strong> ${studentClass.className}
                        </div>
                        <div class="info-row">
                            <i class="fas fa-birthday-cake text-warning me-2"></i>
                            <strong>Date of Birth:</strong>
                            <fmt:formatDate value="${student.dateOfBirth}" pattern="MMM dd, yyyy"/>
                        </div>
                        <div class="info-row">
                            <i class="fas fa-venus-mars text-info me-2"></i>
                            <strong>Gender:</strong> ${student.gender}
                        </div>
                        <c:if test="${not empty student.address}">
                            <div class="info-row">
                                <i class="fas fa-map-marker-alt text-danger me-2"></i>
                                <strong>Address:</strong> ${student.address}
                            </div>
                        </c:if>
                        <div class="info-row">
                            <i class="fas fa-calendar text-success me-2"></i>
                            <strong>Enrolled:</strong>
                            <fmt:formatDate value="${student.enrollmentDate}" pattern="MMM dd, yyyy"/>
                        </div>
                        <c:if test="${not empty student.emergencyContact}">
                            <div class="info-row">
                                <i class="fas fa-phone text-secondary me-2"></i>
                                <strong>Emergency Contact:</strong> ${student.emergencyContact}
                            </div>
                        </c:if>
                        <c:if test="${not empty student.emergencyPhone}">
                            <div class="info-row">
                                <i class="fas fa-mobile-alt text-secondary me-2"></i>
                                <strong>Emergency Phone:</strong> ${student.emergencyPhone}
                            </div>
                        </c:if>
                    </div>
                </div>
            </div>
        </div>

        <!-- Academic Performance -->
        <div class="col-lg-8">
            <div class="card border-0 shadow-sm">
                <div class="card-header bg-white border-bottom-0">
                    <h5 class="card-title mb-0">
                        <i class="fas fa-chart-line me-2 text-success"></i>Academic Performance
                    </h5>
                </div>
                <div class="card-body">
                    <!-- Subject Averages -->
                    <c:if test="${not empty subjectAverages}">
                        <h6 class="mb-3">Subject Performance</h6>
                        <div class="row mb-4">
                            <c:forEach var="average" items="${subjectAverages}">
                                <div class="col-md-6 mb-3">
                                    <div class="subject-performance-card">
                                        <div class="d-flex justify-content-between align-items-center mb-2">
                                            <h6 class="mb-0">${average.key}</h6>
                                            <span class="badge
                                                  ${average.value >= 80 ? 'bg-success' :
                                                    average.value >= 60 ? 'bg-warning' :
                                                    average.value >= 40 ? 'bg-info' : 'bg-danger'}">
                                                <fmt:formatNumber value="${average.value}" maxFractionDigits="1"/>%
                                            </span>
                                        </div>
                                        <div class="progress" style="height: 10px;">
                                            <div class="progress-bar
                                                 ${average.value >= 80 ? 'bg-success' :
                                                   average.value >= 60 ? 'bg-warning' :
                                                   average.value >= 40 ? 'bg-info' : 'bg-danger'}"
                                                 style="width: ${average.value}%"></div>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </c:if>

                    <!-- Recent Grades -->
                    <h6 class="mb-3">Recent Grades</h6>
                    <c:choose>
                        <c:when test="${not empty studentGrades}">
                            <div class="table-responsive">
                                <table class="table table-hover">
                                    <thead class="table-light">
                                        <tr>
                                            <th>Subject</th>
                                            <th>Score</th>
                                            <th>Grade</th>
                                            <th>Exam Type</th>
                                            <th>Term</th>
                                            <th>Date</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="grade" items="${studentGrades}" varStatus="status">
                                            <c:if test="${status.index < 10}"> <!-- Show only last 10 grades -->
                                                <tr>
                                                    <td>${grade.subjectName != null ? grade.subjectName : 'Unknown'}</td>
                                                    <td>${grade.marks}/${grade.totalMarks}</td>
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
                                                    <td>${grade.term}</td>
                                                    <td>
                                                        <fmt:formatDate value="${grade.dateRecorded}" pattern="MMM dd"/>
                                                    </td>
                                                </tr>
                                            </c:if>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="text-center py-4">
                                <i class="fas fa-chart-line fa-3x text-muted mb-3"></i>
                                <h6 class="text-muted">No Grades Recorded</h6>
                                <p class="text-muted small">This student doesn't have any grades recorded yet.</p>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>

    <!-- Action Buttons -->
    <div class="row">
        <div class="col-12">
            <div class="card border-0 shadow-sm">
                <div class="card-body">
                    <h6 class="card-title">
                        <i class="fas fa-tools me-2 text-secondary"></i>Quick Actions
                    </h6>
                    <div class="d-grid gap-2 d-md-flex">
                        <a href="${pageContext.request.contextPath}/teacher/grade/add?studentId=${student.studentId}&classId=${studentClass.classId}"
                           class="btn btn-success">
                            <i class="fas fa-plus me-1"></i>Add Grade
                        </a>
                        <a href="${pageContext.request.contextPath}/teacher/grades?studentId=${student.studentId}"
                           class="btn btn-info">
                            <i class="fas fa-chart-bar me-1"></i>View All Grades
                        </a>
                        <a href="${pageContext.request.contextPath}/teacher/students?classId=${studentClass.classId}"
                           class="btn btn-outline-secondary">
                            <i class="fas fa-arrow-left me-1"></i>Back to Class
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<style>
.bg-gradient-primary {
    background: linear-gradient(135deg, #007bff 0%, #0056b3 100%);
}

.avatar-circle-large {
    width: 80px;
    height: 80px;
    border-radius: 50%;
    background: linear-gradient(135deg, #007bff, #0056b3);
    color: white;
    display: flex;
    align-items: center;
    justify-content: center;
    font-weight: bold;
    font-size: 24px;
}

.student-info .info-row {
    display: flex;
    align-items: center;
    padding: 8px 0;
    border-bottom: 1px solid #f8f9fa;
}

.student-info .info-row:last-child {
    border-bottom: none;
}

.subject-performance-card {
    padding: 15px;
    background-color: #f8f9fa;
    border-radius: 8px;
    transition: all 0.3s ease;
}

.subject-performance-card:hover {
    background-color: #e9ecef;
    transform: translateY(-2px);
}

.progress {
    background-color: rgba(0,0,0,0.1);
}

.table th {
    border-top: none;
    font-weight: 600;
}

.badge {
    font-size: 0.8rem;
}

@media (max-width: 768px) {
    .avatar-circle-large {
        width: 60px;
        height: 60px;
        font-size: 18px;
    }

    .d-grid.d-md-flex {
        flex-direction: column;
    }

    .table-responsive {
        font-size: 0.875rem;
    }
}
</style>

<jsp:include page="/common/footer.jsp"/>
