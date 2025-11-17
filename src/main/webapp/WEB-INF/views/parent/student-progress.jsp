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
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <jsp:include page="/common/header.jsp"/>

    <div class="container-fluid py-4">
        <!-- Breadcrumb -->
        <div class="row mb-4">
            <div class="col-12">
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb">
                        <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/parent/dashboard">Dashboard</a></li>
                        <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/parent/children">My Children</a></li>
                        <li class="breadcrumb-item active">Student Progress</li>
                    </ol>
                </nav>
            </div>
        </div>

        <!-- Student Selector and Term Filter -->
        <div class="row mb-4">
            <div class="col-12">
                <div class="card">
                    <div class="card-body">
                        <form method="get" action="${pageContext.request.contextPath}/parent/student-progress" class="row g-3">
                            <div class="col-md-6">
                                <label for="studentId" class="form-label">Select Student</label>
                                <select name="studentId" id="studentId" class="form-select" required onchange="this.form.submit()">
                                    <option value="">-- Select a Child --</option>
                                    <c:forEach var="child" items="${myChildren}">
                                        <option value="${child.studentId}" ${selectedStudent != null && selectedStudent.studentId == child.studentId ? 'selected' : ''}>
                                            ${child.firstName} ${child.lastName}
                                        </option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-md-6">
                                <label for="term" class="form-label">Filter by Term</label>
                                <select name="term" id="term" class="form-select" onchange="this.form.submit()">
                                    <option value="">All Terms</option>
                                    <c:forEach var="termOption" items="${terms}">
                                        <option value="${termOption}" ${selectedTerm == termOption ? 'selected' : ''}>
                                            ${termOption}
                                        </option>
                                    </c:forEach>
                                </select>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>

        <c:if test="${selectedStudent != null}">
            <!-- Student Information -->
            <div class="row mb-4">
                <div class="col-12">
                    <div class="card bg-primary text-white">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <h3 class="mb-2">
                                        <i class="fas fa-user-graduate me-2"></i>
                                        ${selectedStudent.firstName} ${selectedStudent.lastName}
                                    </h3>
                                    <p class="mb-0">Student ID: ${selectedStudent.studentId}</p>
                                </div>
                                <div class="text-end">
                                    <h4 class="mb-0">Overall Average</h4>
                                    <h2 class="mb-0">
                                        <c:choose>
                                            <c:when test="${overallAverage > 0}">
                                                <fmt:formatNumber value="${overallAverage}" maxFractionDigits="1"/>%
                                            </c:when>
                                            <c:otherwise>N/A</c:otherwise>
                                        </c:choose>
                                    </h2>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Grades Table -->
            <div class="row">
                <div class="col-12">
                    <div class="card">
                        <div class="card-header">
                            <h5 class="mb-0">
                                <i class="fas fa-chart-bar me-2"></i>Academic Performance
                                <c:if test="${not empty selectedTerm}"> - ${selectedTerm}</c:if>
                            </h5>
                        </div>
                        <div class="card-body">
                            <c:choose>
                                <c:when test="${not empty studentGrades}">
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
                                                    <th>Date</th>
                                                    <th>Comments</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <c:forEach var="grade" items="${studentGrades}">
                                                    <c:set var="percentage" value="${(grade.marks / grade.totalMarks) * 100}"/>
                                                    <tr>
                                                        <td><strong>${not empty grade.subjectName ? grade.subjectName : 'N/A'}</strong></td>
                                                        <td><span class="badge bg-secondary">${grade.examType}</span></td>
                                                        <td>${grade.term}</td>
                                                        <td>${grade.marks} / ${grade.totalMarks}</td>
                                                        <td>
                                                            <span class="badge ${percentage >= 80 ? 'bg-success' : percentage >= 60 ? 'bg-primary' : percentage >= 50 ? 'bg-warning' : 'bg-danger'}">
                                                                <fmt:formatNumber value="${percentage}" maxFractionDigits="1"/>%
                                                            </span>
                                                        </td>
                                                        <td>
                                                            <c:choose>
                                                                <c:when test="${percentage >= 80}">
                                                                    <span class="text-success fw-bold">
                                                                        <i class="fas fa-star me-1"></i>Excellent
                                                                    </span>
                                                                </c:when>
                                                                <c:when test="${percentage >= 60}">
                                                                    <span class="text-primary fw-bold">
                                                                        <i class="fas fa-thumbs-up me-1"></i>Good
                                                                    </span>
                                                                </c:when>
                                                                <c:when test="${percentage >= 50}">
                                                                    <span class="text-warning fw-bold">
                                                                        <i class="fas fa-check me-1"></i>Fair
                                                                    </span>
                                                                </c:when>
                                                                <c:otherwise>
                                                                    <span class="text-danger fw-bold">
                                                                        <i class="fas fa-arrow-up me-1"></i>Needs Improvement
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
                                </c:when>
                                <c:otherwise>
                                    <div class="text-center py-5">
                                        <i class="fas fa-chart-line fa-4x text-muted mb-3"></i>
                                        <h5 class="text-muted">No Grades Found</h5>
                                        <p class="text-muted">No grades have been recorded for this student yet.</p>
                                    </div>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                </div>
            </div>
        </c:if>

        <c:if test="${selectedStudent == null && not empty myChildren}">
            <div class="row">
                <div class="col-12">
                    <div class="alert alert-info text-center">
                        <i class="fas fa-info-circle me-2"></i>
                        Please select a student to view their progress.
                    </div>
                </div>
            </div>
        </c:if>
    </div>

    <jsp:include page="/common/footer.jsp"/>
</body>
</html>

