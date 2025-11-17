<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Progress - Mophane Primary School</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        .grade-card {
            transition: transform 0.2s;
        }
        .grade-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .grade-badge {
            font-size: 1.5rem;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <div class="container-fluid py-4">
        <div class="row">
            <!-- Breadcrumb -->
            <div class="col-12 mb-4">
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb">
                        <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a></li>
                        <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/admin/students">Students</a></li>
                        <li class="breadcrumb-item active">Student Progress</li>
                    </ol>
                </nav>
            </div>
        </div>

        <!-- Student Information -->
        <div class="row mb-4">
            <div class="col-12">
                <div class="card shadow-sm">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-start">
                            <div>
                                <h2 class="fw-bold mb-2">
                                    <i class="bi bi-person-circle me-2"></i>${student.firstName} ${student.lastName}
                                </h2>
                                <p class="text-muted mb-0">Student ID: ${student.studentId}</p>
                            </div>
                            <a href="${pageContext.request.contextPath}/admin/students" class="btn btn-outline-secondary">
                                <i class="bi bi-arrow-left me-2"></i>Back to Students
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Grades Section -->
        <div class="row">
            <div class="col-12">
                <div class="card shadow-sm">
                    <div class="card-header bg-primary text-white">
                        <h4 class="mb-0"><i class="bi bi-graph-up me-2"></i>Academic Progress</h4>
                    </div>
                    <div class="card-body">
                        <c:choose>
                            <c:when test="${empty grades}">
                                <div class="alert alert-info text-center">
                                    <i class="bi bi-info-circle me-2"></i>No grades recorded for this student yet.
                                </div>
                            </c:when>
                            <c:otherwise>
                                <!-- Grades Table -->
                                <div class="table-responsive">
                                    <table class="table table-hover">
                                        <thead class="table-light">
                                            <tr>
                                                <th>Subject</th>
                                                <th>Exam Type</th>
                                                <th>Term</th>
                                                <th>Marks</th>
                                                <th>Percentage</th>
                                                <th>Performance</th>
                                                <th>Date Recorded</th>
                                                <th>Comments</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach var="grade" items="${grades}">
                                                <c:set var="percentage" value="${(grade.marks / grade.totalMarks) * 100}" />
                                                <tr>
                                                    <td><strong>${not empty grade.subjectName ? grade.subjectName : 'N/A'}</strong></td>
                                                    <td>
                                                        <span class="badge bg-secondary">${grade.examType}</span>
                                                    </td>
                                                    <td>${grade.term}</td>
                                                    <td>
                                                        <strong>${grade.marks}</strong> / ${grade.totalMarks}
                                                    </td>
                                                    <td>
                                                        <span class="badge
                                                            <c:choose>
                                                                <c:when test="${percentage >= 80}">bg-success</c:when>
                                                                <c:when test="${percentage >= 60}">bg-primary</c:when>
                                                                <c:when test="${percentage >= 50}">bg-warning</c:when>
                                                                <c:otherwise>bg-danger</c:otherwise>
                                                            </c:choose>
                                                            grade-badge">
                                                            <fmt:formatNumber value="${percentage}" maxFractionDigits="1"/>%
                                                        </span>
                                                    </td>
                                                    <td>
                                                        <c:choose>
                                                            <c:when test="${percentage >= 80}">
                                                                <span class="text-success fw-bold">
                                                                    <i class="bi bi-star-fill me-1"></i>Excellent
                                                                </span>
                                                            </c:when>
                                                            <c:when test="${percentage >= 60}">
                                                                <span class="text-primary fw-bold">
                                                                    <i class="bi bi-hand-thumbs-up-fill me-1"></i>Good
                                                                </span>
                                                            </c:when>
                                                            <c:when test="${percentage >= 50}">
                                                                <span class="text-warning fw-bold">
                                                                    <i class="bi bi-check-circle-fill me-1"></i>Fair
                                                                </span>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="text-danger fw-bold">
                                                                    <i class="bi bi-arrow-up-circle-fill me-1"></i>Needs Improvement
                                                                </span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                    <td>
                                                        <fmt:formatDate value="${grade.dateRecorded}" pattern="MMM dd, yyyy"/>
                                                    </td>
                                                    <td>${not empty grade.comments ? grade.comments : '-'}</td>
                                                </tr>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                </div>

                                <!-- Summary Statistics -->
                                <div class="row mt-4">
                                    <div class="col-md-4">
                                        <div class="card grade-card text-center">
                                            <div class="card-body">
                                                <h6 class="text-muted">Total Subjects</h6>
                                                <h2 class="text-primary">${grades.size()}</h2>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="card grade-card text-center">
                                            <div class="card-body">
                                                <h6 class="text-muted">Average Grade</h6>
                                                <h2 class="text-success">
                                                    <c:set var="sum" value="0"/>
                                                    <c:set var="totalMarks" value="0"/>
                                                    <c:forEach var="grade" items="${grades}">
                                                        <c:set var="percentage" value="${(grade.marks / grade.totalMarks) * 100}"/>
                                                        <c:set var="sum" value="${sum + percentage}"/>
                                                        <c:set var="totalMarks" value="${totalMarks + 1}"/>
                                                    </c:forEach>
                                                    <fmt:formatNumber value="${sum / totalMarks}" maxFractionDigits="1"/>%
                                                </h2>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="card grade-card text-center">
                                            <div class="card-body">
                                                <h6 class="text-muted">Performance</h6>
                                                <h2>
                                                    <c:set var="avg" value="${sum / totalMarks}"/>
                                                    <c:choose>
                                                        <c:when test="${avg >= 80}">
                                                            <span class="text-success">Excellent</span>
                                                        </c:when>
                                                        <c:when test="${avg >= 60}">
                                                            <span class="text-primary">Good</span>
                                                        </c:when>
                                                        <c:when test="${avg >= 50}">
                                                            <span class="text-warning">Fair</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="text-danger">Needs Improvement</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </h2>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

