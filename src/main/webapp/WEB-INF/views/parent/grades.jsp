<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Grades - Mophane Primary School</title>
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
                        <li class="breadcrumb-item active">Grades</li>
                    </ol>
                </nav>
            </div>
        </div>

        <!-- Filters -->
        <div class="row mb-4">
            <div class="col-12">
                <div class="card">
                    <div class="card-body">
                        <form method="get" action="${pageContext.request.contextPath}/parent/grades" class="row g-3">
                            <div class="col-md-4">
                                <label for="studentId" class="form-label">
                                    <i class="fas fa-user-graduate me-1"></i>Select Student
                                </label>
                                <select name="studentId" id="studentId" class="form-select" required onchange="this.form.submit()">
                                    <option value="">-- Select a Child --</option>
                                    <c:forEach var="child" items="${myChildren}">
                                        <option value="${child.studentId}" ${selectedStudent != null && selectedStudent.studentId == child.studentId ? 'selected' : ''}>
                                            ${child.firstName} ${child.lastName}
                                        </option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-md-4">
                                <label for="subjectId" class="form-label">
                                    <i class="fas fa-book me-1"></i>Filter by Subject
                                </label>
                                <select name="subjectId" id="subjectId" class="form-select" onchange="this.form.submit()">
                                    <option value="">All Subjects</option>
                                    <c:forEach var="subject" items="${subjects}">
                                        <option value="${subject.subjectId}" ${selectedSubject != null && selectedSubject.subjectId == subject.subjectId ? 'selected' : ''}>
                                            ${subject.subjectName}
                                        </option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-md-4">
                                <label for="term" class="form-label">
                                    <i class="fas fa-calendar me-1"></i>Filter by Term
                                </label>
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
            <!-- Student Info Card -->
            <div class="row mb-4">
                <div class="col-12">
                    <div class="card bg-gradient-primary text-white">
                        <div class="card-body">
                            <div class="row align-items-center">
                                <div class="col-md-4">
                                    <h4 class="mb-1">
                                        <i class="fas fa-user-graduate me-2"></i>
                                        ${selectedStudent.firstName} ${selectedStudent.lastName}
                                    </h4>
                                    <p class="mb-0">Student ID: ${selectedStudent.studentId}</p>
                                </div>
                                <div class="col-md-4 text-md-center">
                                    <c:if test="${selectedSubject != null}">
                                        <h5 class="mb-1">
                                            <i class="fas fa-book me-2"></i>${selectedSubject.subjectName}
                                        </h5>
                                        <c:if test="${subjectAverage > 0}">
                                            <h3 class="mb-0">
                                                Average: <fmt:formatNumber value="${subjectAverage}" maxFractionDigits="1"/>%
                                            </h3>
                                        </c:if>
                                    </c:if>
                                </div>
                                <div class="col-md-4 text-md-end">
                                    <a href="${pageContext.request.contextPath}/parent/grades/download-pdf?studentId=${selectedStudent.studentId}<c:if test='${not empty selectedSubject}'>&subjectId=${selectedSubject.subjectId}</c:if><c:if test='${not empty selectedTerm}'>&term=${selectedTerm}</c:if>"
                                       class="btn btn-light btn-lg" target="_blank">
                                        <i class="fas fa-file-pdf me-2"></i>Download PDF Report
                                    </a>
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
                        <div class="card-header bg-white">
                            <h5 class="mb-0">
                                <i class="fas fa-star me-2"></i>Grades
                                <c:if test="${not empty selectedTerm}"> - ${selectedTerm}</c:if>
                                <c:if test="${not empty selectedSubject}"> - ${selectedSubject.subjectName}</c:if>
                            </h5>
                        </div>
                        <div class="card-body">
                            <c:choose>
                                <c:when test="${not empty grades}">
                                    <div class="table-responsive">
                                        <table class="table table-striped table-hover">
                                            <thead class="table-dark">
                                                <tr>
                                                    <th>Subject</th>
                                                    <th>Exam Type</th>
                                                    <th>Term</th>
                                                    <th>Marks Obtained</th>
                                                    <th>Total Marks</th>
                                                    <th>Percentage</th>
                                                    <th>Grade</th>
                                                    <th>Date</th>
                                                    <th>Comments</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <c:forEach var="grade" items="${grades}">
                                                    <c:set var="percentage" value="${(grade.marks / grade.totalMarks) * 100}"/>
                                                    <tr>
                                                        <td>
                                                            <strong>
                                                                ${not empty grade.subjectName ? grade.subjectName : 'N/A'}
                                                            </strong>
                                                        </td>
                                                        <td>
                                                            <span class="badge bg-info">
                                                                ${grade.examType}
                                                            </span>
                                                        </td>
                                                        <td>${grade.term}</td>
                                                        <td class="text-center">${grade.marks}</td>
                                                        <td class="text-center">${grade.totalMarks}</td>
                                                        <td>
                                                            <div class="progress" style="height: 25px;">
                                                                <div class="progress-bar ${percentage >= 80 ? 'bg-success' : percentage >= 60 ? 'bg-primary' : percentage >= 50 ? 'bg-warning' : 'bg-danger'}"
                                                                     role="progressbar"
                                                                     style="width: ${percentage}%"
                                                                     aria-valuenow="${percentage}"
                                                                     aria-valuemin="0"
                                                                     aria-valuemax="100">
                                                                    <fmt:formatNumber value="${percentage}" maxFractionDigits="1"/>%
                                                                </div>
                                                            </div>
                                                        </td>
                                                        <td>
                                                            <c:choose>
                                                                <c:when test="${percentage >= 80}">
                                                                    <span class="badge bg-success">A - Excellent</span>
                                                                </c:when>
                                                                <c:when test="${percentage >= 70}">
                                                                    <span class="badge bg-primary">B - Good</span>
                                                                </c:when>
                                                                <c:when test="${percentage >= 60}">
                                                                    <span class="badge bg-info">C - Satisfactory</span>
                                                                </c:when>
                                                                <c:when test="${percentage >= 50}">
                                                                    <span class="badge bg-warning">D - Fair</span>
                                                                </c:when>
                                                                <c:otherwise>
                                                                    <span class="badge bg-danger">F - Needs Improvement</span>
                                                                </c:otherwise>
                                                            </c:choose>
                                                        </td>
                                                        <td>
                                                            <small>
                                                                <fmt:formatDate value="${grade.dateRecorded}" pattern="MMM dd, yyyy"/>
                                                            </small>
                                                        </td>
                                                        <td>
                                                            <small class="text-muted">
                                                                ${not empty grade.comments ? grade.comments : '-'}
                                                            </small>
                                                        </td>
                                                    </tr>
                                                </c:forEach>
                                            </tbody>
                                        </table>
                                    </div>

                                    <!-- Summary Stats -->
                                    <div class="row mt-4">
                                        <div class="col-md-4">
                                            <div class="card text-center">
                                                <div class="card-body">
                                                    <h6 class="text-muted">Total Assessments</h6>
                                                    <h3 class="text-primary">${grades.size()}</h3>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-4">
                                            <div class="card text-center">
                                                <div class="card-body">
                                                    <h6 class="text-muted">Average Score</h6>
                                                    <h3 class="text-success">
                                                        <c:set var="totalPercentage" value="0"/>
                                                        <c:forEach var="grade" items="${grades}">
                                                            <c:set var="totalPercentage" value="${totalPercentage + ((grade.marks / grade.totalMarks) * 100)}"/>
                                                        </c:forEach>
                                                        <fmt:formatNumber value="${totalPercentage / grades.size()}" maxFractionDigits="1"/>%
                                                    </h3>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-4">
                                            <div class="card text-center">
                                                <div class="card-body">
                                                    <h6 class="text-muted">Performance</h6>
                                                    <h3>
                                                        <c:set var="avg" value="${totalPercentage / grades.size()}"/>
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
                                                                <span class="text-danger">Needs Work</span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </h3>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </c:when>
                                <c:otherwise>
                                    <div class="text-center py-5">
                                        <i class="fas fa-star fa-4x text-muted mb-3"></i>
                                        <h5 class="text-muted">No Grades Found</h5>
                                        <p class="text-muted">
                                            <c:choose>
                                                <c:when test="${not empty selectedSubject}">
                                                    No grades found for ${selectedSubject.subjectName}
                                                    <c:if test="${not empty selectedTerm}"> in ${selectedTerm}</c:if>.
                                                </c:when>
                                                <c:otherwise>
                                                    No grades have been recorded for this student yet.
                                                </c:otherwise>
                                            </c:choose>
                                        </p>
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
                    <div class="alert alert-info text-center py-5">
                        <i class="fas fa-info-circle fa-3x mb-3"></i>
                        <h5>Please select a student to view their grades.</h5>
                    </div>
                </div>
            </div>
        </c:if>
    </div>

    <jsp:include page="/common/footer.jsp"/>
</body>
</html>

