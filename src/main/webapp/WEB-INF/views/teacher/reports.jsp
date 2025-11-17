<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="title" value="Teacher Reports" scope="request"/>
<jsp:include page="/common/header.jsp">
    <jsp:param name="title" value="Teacher Reports"/>
</jsp:include>

<div class="container-fluid py-4">
    <!-- Page Header -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="d-flex justify-content-between align-items-center">
                <div>
                    <h1 class="h3 mb-0">
                        <i class="fas fa-chart-bar me-2 text-primary"></i>Reports & Analytics
                    </h1>
                    <p class="text-muted">Generate and view academic performance reports</p>
                </div>
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb mb-0">
                        <li class="breadcrumb-item">
                            <a href="${pageContext.request.contextPath}/teacher/dashboard">Dashboard</a>
                        </li>
                        <li class="breadcrumb-item active">Reports</li>
                    </ol>
                </nav>
            </div>
        </div>
    </div>

    <!-- Report Filter Section -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="card border-0 shadow-sm">
                <div class="card-header bg-gradient-primary text-white">
                    <h5 class="card-title mb-0">
                        <i class="fas fa-filter me-2"></i>Generate Report
                    </h5>
                </div>
                <div class="card-body">
                    <form method="GET" action="${pageContext.request.contextPath}/teacher/reports" class="row g-3">
                        <div class="col-lg-4">
                            <label for="classId" class="form-label">Class</label>
                            <select name="classId" id="classId" class="form-select">
                                <option value="">Select Class</option>
                                <c:forEach var="schoolClass" items="${myClasses}">
                                    <option value="${schoolClass.classId}"
                                            ${selectedClass != null && selectedClass.classId == schoolClass.classId ? 'selected' : ''}>
                                        ${schoolClass.className} - ${schoolClass.grade}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="col-lg-4">
                            <label for="term" class="form-label">Term</label>
                            <select name="term" id="term" class="form-select">
                                <option value="">Select Term</option>
                                <c:forEach var="termOption" items="${terms}">
                                    <option value="${termOption}"
                                            ${selectedTerm != null && selectedTerm == termOption ? 'selected' : ''}>
                                        ${termOption}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="col-lg-4">
                            <label class="form-label d-block">&nbsp;</label>
                            <button type="submit" class="btn btn-primary w-100">
                                <i class="fas fa-chart-line me-1"></i>Generate Report
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <!-- Report Results -->
    <c:if test="${not empty selectedClass && not empty selectedTerm}">
        <div class="row mb-4">
            <div class="col-12">
                <div class="card border-0 shadow-sm">
                    <div class="card-header bg-white border-bottom-0">
                        <div class="d-flex justify-content-between align-items-center">
                            <h5 class="card-title mb-0">
                                <i class="fas fa-file-alt me-2 text-success"></i>
                                ${selectedClass.className} - ${selectedTerm} Report
                            </h5>
                            <div>
                                <button onclick="window.print()" class="btn btn-outline-primary btn-sm">
                                    <i class="fas fa-print me-1"></i>Print
                                </button>
                                <button onclick="exportToPDF()" class="btn btn-outline-success btn-sm">
                                    <i class="fas fa-file-pdf me-1"></i>Export PDF
                                </button>
                            </div>
                        </div>
                    </div>
                    <div class="card-body" id="reportContent">
                        <!-- Report Header -->
                        <div class="text-center mb-4 report-header">
                            <h4 class="fw-bold">Mophane Primary School</h4>
                            <h5>${selectedClass.className} Performance Report</h5>
                            <p class="text-muted">
                                Academic Term: ${selectedTerm} |
                                Report Generated: <fmt:formatDate value="<%=new java.util.Date()%>" pattern="MMMM dd, yyyy"/>
                            </p>
                        </div>

                        <!-- Top Performers -->
                        <c:if test="${not empty topStudents}">
                            <div class="row mb-4">
                                <div class="col-12">
                                    <h6 class="fw-bold mb-3">
                                        <i class="fas fa-trophy me-2 text-warning"></i>Top 5 Performers
                                    </h6>
                                    <div class="table-responsive">
                                        <table class="table table-bordered table-hover">
                                            <thead class="table-warning">
                                                <tr>
                                                    <th>Rank</th>
                                                    <th>Student Name</th>
                                                    <th>Student ID</th>
                                                    <th>Average Grade</th>
                                                    <th>Letter Grade</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <c:forEach var="student" items="${topStudents}" varStatus="status">
                                                    <tr>
                                                        <td class="text-center">
                                                            <span class="badge
                                                                  ${status.index == 0 ? 'bg-warning' :
                                                                    status.index == 1 ? 'bg-secondary' :
                                                                    status.index == 2 ? 'bg-danger' : 'bg-info'}">
                                                                ${status.index + 1}
                                                            </span>
                                                        </td>
                                                        <td class="fw-bold">${student.studentName}</td>
                                                        <td>${student.studentId}</td>
                                                        <td>
                                                            <div class="d-flex align-items-center">
                                                                <span class="me-2">${student.averageGrade}%</span>
                                                                <div class="progress" style="width: 100px; height: 8px;">
                                                                    <div class="progress-bar bg-success"
                                                                         style="width: ${student.averageGrade}%"></div>
                                                                </div>
                                                            </div>
                                                        </td>
                                                        <td>
                                                            <c:set var="avg" value="${student.averageGrade}"/>
                                                            <span class="badge
                                                                  ${avg >= 80 ? 'bg-success' :
                                                                    avg >= 60 ? 'bg-warning' :
                                                                    avg >= 40 ? 'bg-info' : 'bg-danger'}">
                                                                <c:choose>
                                                                    <c:when test="${avg >= 80}">A</c:when>
                                                                    <c:when test="${avg >= 60}">B</c:when>
                                                                    <c:when test="${avg >= 40}">C</c:when>
                                                                    <c:otherwise>F</c:otherwise>
                                                                </c:choose>
                                                            </span>
                                                        </td>
                                                    </tr>
                                                </c:forEach>
                                            </tbody>
                                        </table>
                                    </div>
                                </div>
                            </div>
                        </c:if>

                        <!-- Subject Averages -->
                        <c:if test="${not empty classAverages}">
                            <div class="row mb-4">
                                <div class="col-12">
                                    <h6 class="fw-bold mb-3">
                                        <i class="fas fa-chart-bar me-2 text-info"></i>Subject Performance Analysis
                                    </h6>
                                    <div class="row">
                                        <c:forEach var="average" items="${classAverages}">
                                            <div class="col-md-6 col-lg-4 mb-3">
                                                <div class="card border h-100">
                                                    <div class="card-body text-center">
                                                        <h6 class="card-title">${average.key}</h6>
                                                        <div class="mb-2">
                                                            <span class="h4 fw-bold text-primary">
                                                                <fmt:formatNumber value="${average.value}" maxFractionDigits="1"/>%
                                                            </span>
                                                        </div>
                                                        <div class="progress" style="height: 8px;">
                                                            <div class="progress-bar
                                                                 ${average.value >= 80 ? 'bg-success' :
                                                                   average.value >= 60 ? 'bg-warning' :
                                                                   average.value >= 40 ? 'bg-info' : 'bg-danger'}"
                                                                 style="width: ${average.value}%"></div>
                                                        </div>
                                                        <small class="text-muted mt-1 d-block">Class Average</small>
                                                    </div>
                                                </div>
                                            </div>
                                        </c:forEach>
                                    </div>
                                </div>
                            </div>
                        </c:if>

                        <!-- Report Summary -->
                        <div class="row">
                            <div class="col-12">
                                <h6 class="fw-bold mb-3">
                                    <i class="fas fa-clipboard-list me-2 text-secondary"></i>Report Summary
                                </h6>
                                <div class="row">
                                    <div class="col-md-3 col-sm-6 mb-3">
                                        <div class="card text-center bg-primary text-white">
                                            <div class="card-body">
                                                <i class="fas fa-users fa-2x mb-2"></i>
                                                <h5 class="mb-1">${selectedClass.currentEnrollment}</h5>
                                                <small>Total Students</small>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-3 col-sm-6 mb-3">
                                        <div class="card text-center bg-success text-white">
                                            <div class="card-body">
                                                <i class="fas fa-star fa-2x mb-2"></i>
                                                <h5 class="mb-1">
                                                    <c:if test="${not empty topStudents && topStudents.size() > 0}">
                                                        <fmt:formatNumber value="${topStudents[0].averageGrade}" maxFractionDigits="1"/>%
                                                    </c:if>
                                                </h5>
                                                <small>Highest Grade</small>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-3 col-sm-6 mb-3">
                                        <div class="card text-center bg-warning text-white">
                                            <div class="card-body">
                                                <i class="fas fa-chart-line fa-2x mb-2"></i>
                                                <h5 class="mb-1">
                                                    <c:if test="${not empty classAverages}">
                                                        <c:set var="totalAvg" value="0"/>
                                                        <c:set var="count" value="0"/>
                                                        <c:forEach var="avg" items="${classAverages}">
                                                            <c:set var="totalAvg" value="${totalAvg + avg.value}"/>
                                                            <c:set var="count" value="${count + 1}"/>
                                                        </c:forEach>
                                                        <fmt:formatNumber value="${totalAvg / count}" maxFractionDigits="1"/>%
                                                    </c:if>
                                                </h5>
                                                <small>Class Average</small>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-3 col-sm-6 mb-3">
                                        <div class="card text-center bg-info text-white">
                                            <div class="card-body">
                                                <i class="fas fa-book fa-2x mb-2"></i>
                                                <h5 class="mb-1">${classAverages.size()}</h5>
                                                <small>Subjects</small>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Recommendations -->
                        <div class="row mt-4">
                            <div class="col-12">
                                <h6 class="fw-bold mb-3">
                                    <i class="fas fa-lightbulb me-2 text-warning"></i>Teacher Notes & Recommendations
                                </h6>
                                <div class="card bg-light">
                                    <div class="card-body">
                                        <div class="row">
                                            <div class="col-md-6">
                                                <h6 class="text-success">Strengths:</h6>
                                                <ul class="list-unstyled">
                                                    <li><i class="fas fa-check text-success me-2"></i>Strong performance in top-performing subjects</li>
                                                    <li><i class="fas fa-check text-success me-2"></i>Good student engagement and participation</li>
                                                    <li><i class="fas fa-check text-success me-2"></i>Consistent attendance and behavior</li>
                                                </ul>
                                            </div>
                                            <div class="col-md-6">
                                                <h6 class="text-warning">Areas for Improvement:</h6>
                                                <ul class="list-unstyled">
                                                    <li><i class="fas fa-arrow-up text-warning me-2"></i>Focus on subjects with lower averages</li>
                                                    <li><i class="fas fa-arrow-up text-warning me-2"></i>Provide additional support for struggling students</li>
                                                    <li><i class="fas fa-arrow-up text-warning me-2"></i>Implement more interactive learning methods</li>
                                                </ul>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </c:if>

    <!-- Quick Report Actions -->
    <c:if test="${empty selectedClass || empty selectedTerm}">
        <div class="row">
            <div class="col-12">
                <div class="card border-0 shadow-sm">
                    <div class="card-body text-center py-5">
                        <i class="fas fa-chart-line fa-4x text-muted mb-3"></i>
                        <h4 class="text-muted mb-3">Generate Academic Report</h4>
                        <p class="text-muted mb-4">
                            Select a class and term above to generate a comprehensive academic performance report.
                        </p>
                        <div class="row justify-content-center">
                            <div class="col-md-8">
                                <div class="row">
                                    <div class="col-md-4 mb-3">
                                        <div class="card border-primary">
                                            <div class="card-body text-center">
                                                <i class="fas fa-trophy fa-2x text-primary mb-2"></i>
                                                <h6>Performance Analysis</h6>
                                                <small class="text-muted">View top performers and class statistics</small>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-4 mb-3">
                                        <div class="card border-success">
                                            <div class="card-body text-center">
                                                <i class="fas fa-chart-bar fa-2x text-success mb-2"></i>
                                                <h6>Subject Breakdown</h6>
                                                <small class="text-muted">Analyze performance by subject areas</small>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-4 mb-3">
                                        <div class="card border-info">
                                            <div class="card-body text-center">
                                                <i class="fas fa-file-export fa-2x text-info mb-2"></i>
                                                <h6>Export Options</h6>
                                                <small class="text-muted">Print or export reports as PDF</small>
                                            </div>
                                        </div>
                                    </div>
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

.report-header {
    page-break-after: avoid;
}

.card {
    page-break-inside: avoid;
}

.progress {
    background-color: rgba(0,0,0,0.1);
}

.table th {
    border-top: none;
}

.badge {
    font-size: 0.8rem;
}

/* Print styles */
@media print {
    .btn, .breadcrumb, .card-header .btn {
        display: none !important;
    }

    .card {
        border: 1px solid #dee2e6 !important;
        box-shadow: none !important;
    }

    .report-header h4 {
        color: #000 !important;
    }

    .bg-primary, .bg-success, .bg-warning, .bg-info {
        background: #f8f9fa !important;
        color: #000 !important;
        border: 1px solid #dee2e6 !important;
    }
}

@media (max-width: 768px) {
    .table-responsive {
        font-size: 0.875rem;
    }
}
</style>

<script>
// Auto-submit form when filters change
document.getElementById('classId').addEventListener('change', function() {
    if (this.value && document.getElementById('term').value) {
        this.form.submit();
    }
});

document.getElementById('term').addEventListener('change', function() {
    if (this.value && document.getElementById('classId').value) {
        this.form.submit();
    }
});

// Export to PDF functionality (placeholder)
function exportToPDF() {
    // In a real application, this would generate a PDF
    alert('PDF export functionality would be implemented here.');
    // You could use libraries like jsPDF or send the content to a server-side PDF generator
}

// Print specific content
window.addEventListener('beforeprint', function() {
    document.body.classList.add('printing');
});

window.addEventListener('afterprint', function() {
    document.body.classList.remove('printing');
});
</script>

<jsp:include page="/common/footer.jsp"/>
