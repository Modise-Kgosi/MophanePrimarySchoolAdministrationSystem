<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Grades - Mophane Primary School</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        :root {
            --primary-blue: #1e3c72;
            --secondary-blue: #2a5298;
            --light-blue: #e8f2ff;
            --accent-blue: #3b82f6;
            --bg-light: #f8f9fa;
        }

        body {
            background-color: var(--bg-light);
        }

        .navbar {
            background: linear-gradient(135deg, var(--primary-blue) 0%, var(--secondary-blue) 100%);
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }

        .navbar-brand {
            font-weight: 700;
            color: white !important;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .navbar-brand img {
            height: 40px;
            width: auto;
        }

        .nav-link {
            color: rgba(255,255,255,0.9) !important;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        .nav-link:hover {
            color: var(--light-blue) !important;
            transform: translateY(-2px);
        }

        .nav-link.active {
            color: var(--accent-gold) !important;
            font-weight: 600;
        }

        .page-header {
            background: white;
            padding: 2rem;
            border-radius: 10px;
            margin-bottom: 2rem;
            box-shadow: 0 2px 4px rgba(0,0,0,0.05);
        }

        .page-header h1 {
            color: var(--primary-blue);
            margin: 0;
            font-weight: 700;
        }

        .filter-card {
            background: white;
            border-radius: 10px;
            padding: 1.5rem;
            margin-bottom: 2rem;
            box-shadow: 0 2px 4px rgba(0,0,0,0.05);
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }

        .stat-card {
            background: white;
            border-radius: 10px;
            padding: 1.5rem;
            box-shadow: 0 2px 4px rgba(0,0,0,0.05);
            border-left: 4px solid var(--primary-blue);
        }

        .stat-card h6 {
            color: #6c757d;
            font-size: 0.875rem;
            margin-bottom: 0.5rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .stat-card .value {
            font-size: 2rem;
            font-weight: 700;
            color: var(--primary-blue);
        }

        .table-card {
            background: white;
            border-radius: 10px;
            padding: 1.5rem;
            box-shadow: 0 2px 4px rgba(0,0,0,0.05);
        }

        .table thead {
            background-color: var(--primary-blue);
            color: white;
        }

        .table thead th {
            border: none;
            padding: 1rem;
            font-weight: 600;
            text-transform: uppercase;
            font-size: 0.875rem;
            letter-spacing: 0.5px;
        }

        .table tbody tr {
            transition: all 0.2s ease;
        }

        .table tbody tr:hover {
            background-color: rgba(30, 60, 114, 0.05);
            transform: scale(1.01);
        }

        .badge-grade {
            padding: 0.5rem 1rem;
            font-weight: 600;
            border-radius: 20px;
        }

        .grade-A { background-color: #28a745; color: white; }
        .grade-B { background-color: #17a2b8; color: white; }
        .grade-C { background-color: #ffc107; color: #333; }
        .grade-D { background-color: #fd7e14; color: white; }
        .grade-E { background-color: #dc3545; color: white; }

        .btn-primary {
            background: linear-gradient(135deg, var(--primary-blue) 0%, var(--secondary-blue) 100%);
            border: none;
            padding: 0.5rem 1.5rem;
            font-weight: 600;
            transition: all 0.3s ease;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.2);
        }

        .empty-state {
            text-align: center;
            padding: 3rem;
            color: #6c757d;
        }

        .empty-state i {
            font-size: 4rem;
            margin-bottom: 1rem;
            opacity: 0.3;
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container-fluid">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/admin/dashboard">
                <img src="${pageContext.request.contextPath}/assets/images/MophaneLogo.png" alt="Mophane Logo">
                <span>Mophane Primary School</span>
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/admin/dashboard">
                            <i class="bi bi-speedometer2"></i> Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/admin/students">
                            <i class="bi bi-people"></i> Students
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/admin/teachers">
                            <i class="bi bi-person-badge"></i> Teachers
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/admin/classes">
                            <i class="bi bi-door-open"></i> Classes
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/admin/subjects">
                            <i class="bi bi-book"></i> Subjects
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="${pageContext.request.contextPath}/admin/grades">
                            <i class="bi bi-trophy"></i> Grades
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/logout">
                            <i class="bi bi-box-arrow-right"></i> Logout
                        </a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Main Content -->
    <div class="container-fluid mt-4">
        <!-- Page Header -->
        <div class="page-header">
            <div class="d-flex justify-content-between align-items-center">
                <h1><i class="bi bi-trophy text-warning"></i> Student Grades</h1>
                <a href="${pageContext.request.contextPath}/admin/grade/add" class="btn btn-primary">
                    <i class="bi bi-plus-circle"></i> Add New Grade
                </a>
            </div>
        </div>

        <!-- Filter Form -->
        <div class="filter-card">
            <form method="get" action="${pageContext.request.contextPath}/admin/grades">
                <div class="row g-3">
                    <div class="col-md-5">
                        <label for="classId" class="form-label fw-bold">Select Class</label>
                        <select class="form-select" id="classId" name="classId" required>
                            <option value="">-- Choose a class --</option>
                            <c:forEach var="cls" items="${classes}">
                                <option value="${cls.classId}" ${param.classId == cls.classId ? 'selected' : ''}>
                                    ${cls.className}<c:if test="${not empty cls.grade}"> - Grade ${cls.grade}</c:if>
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="col-md-5">
                        <label for="term" class="form-label fw-bold">Select Term</label>
                        <select class="form-select" id="term" name="term">
                            <option value="">-- All Terms --</option>
                            <c:forEach var="t" items="${terms}">
                                <option value="${t}" ${param.term == t ? 'selected' : ''}>${t}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="col-md-2 d-flex align-items-end">
                        <button type="submit" class="btn btn-primary w-100">
                            <i class="bi bi-search"></i> View Grades
                        </button>
                    </div>
                </div>
            </form>
        </div>

        <!-- Statistics (only show if we have data) -->
        <c:if test="${not empty classAverages}">
            <div class="stats-grid">
                <div class="stat-card">
                    <h6>Total Students</h6>
                    <div class="value">${topStudents.size()}</div>
                </div>
                <div class="stat-card" style="border-left-color: #17a2b8;">
                    <h6>Class Average</h6>
                    <div class="value">
                        <fmt:formatNumber value="${classAverages.values().stream().mapToDouble(v -> v).average().orElse(0)}" pattern="#0.0"/>%
                    </div>
                </div>
                <div class="stat-card" style="border-left-color: #ffc107;">
                    <h6>Subjects</h6>
                    <div class="value">${classAverages.size()}</div>
                </div>
                <div class="stat-card" style="border-left-color: #28a745;">
                    <h6>Term</h6>
                    <div class="value" style="font-size: 1.5rem;">${param.term}</div>
                </div>
            </div>
        </c:if>

        <!-- Top 5 Students (if term is selected) -->
        <c:if test="${not empty topStudents}">
            <div class="table-card mb-4">
                <h4 class="mb-3"><i class="bi bi-star-fill text-warning"></i> Top 5 Students</h4>
                <div class="table-responsive">
                    <table class="table table-hover">
                        <thead>
                            <tr>
                                <th>Rank</th>
                                <th>Student Name</th>
                                <th>Average Mark</th>
                                <th>Grade</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="student" items="${topStudents}" varStatus="status">
                                <tr>
                                    <td>
                                        <c:choose>
                                            <c:when test="${status.index == 0}">
                                                <i class="bi bi-trophy-fill text-warning fs-4"></i> #1
                                            </c:when>
                                            <c:when test="${status.index == 1}">
                                                <i class="bi bi-trophy-fill text-secondary fs-4"></i> #2
                                            </c:when>
                                            <c:when test="${status.index == 2}">
                                                <i class="bi bi-trophy-fill" style="color: #cd7f32;"></i> #3
                                            </c:when>
                                            <c:otherwise>
                                                #${status.index + 1}
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td><strong>${student.studentName}</strong></td>
                                    <td><fmt:formatNumber value="${student.averageMark}" pattern="#0.0"/>%</td>
                                    <td>
                                        <span class="badge-grade grade-${student.grade}">${student.grade}</span>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </c:if>

        <!-- Class Averages by Subject -->
        <c:if test="${not empty classAverages}">
            <div class="table-card mb-4">
                <h4 class="mb-3"><i class="bi bi-bar-chart-fill"></i> Class Averages by Subject</h4>
                <div class="table-responsive">
                    <table class="table table-hover">
                        <thead>
                            <tr>
                                <th>Subject</th>
                                <th>Class Average</th>
                                <th>Performance</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="avg" items="${classAverages}">
                                <tr>
                                    <td><strong>${avg.key}</strong></td>
                                    <td><fmt:formatNumber value="${avg.value}" pattern="#0.0"/>%</td>
                                    <td>
                                        <div class="progress" style="height: 25px;">
                                            <div class="progress-bar ${avg.value >= 70 ? 'bg-success' : avg.value >= 50 ? 'bg-warning' : 'bg-danger'}"
                                                 role="progressbar"
                                                 style="width: ${avg.value}%">
                                                <fmt:formatNumber value="${avg.value}" pattern="#0"/>%
                                            </div>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </c:if>

        <!-- All Grades Table -->
        <div class="table-card">
            <h4 class="mb-3"><i class="bi bi-table"></i> All Grades</h4>
            <c:choose>
                <c:when test="${empty grades}">
                    <div class="empty-state">
                        <i class="bi bi-inbox"></i>
                        <p class="mt-3">No grades found. Please select a class to view grades.</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="table-responsive">
                        <table class="table table-hover">
                            <thead>
                                <tr>
                                    <th>Student Name</th>
                                    <th>Subject</th>
                                    <th>Term</th>
                                    <th>Exam Type</th>
                                    <th>Mark</th>
                                    <th>Grade</th>
                                    <th>Recorded Date</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="grade" items="${grades}">
                                    <tr>
                                        <td><strong>${grade.studentName}</strong></td>
                                        <td>${grade.subjectName}</td>
                                        <td>${grade.term}</td>
                                        <td>${grade.examType}</td>
                                        <td><fmt:formatNumber value="${grade.mark}" pattern="#0.0"/>%</td>
                                        <td>
                                            <span class="badge-grade grade-${grade.grade}">${grade.grade}</span>
                                        </td>
                                        <td>
                                            <fmt:formatDate value="${grade.recordedDate}" pattern="dd MMM yyyy"/>
                                        </td>
                                        <td>
                                            <a href="${pageContext.request.contextPath}/admin/grade/edit?id=${grade.gradeId}"
                                               class="btn btn-sm btn-warning" title="Edit">
                                                <i class="bi bi-pencil"></i>
                                            </a>
                                            <button type="button" class="btn btn-sm btn-danger"
                                                    onclick="deleteGrade(${grade.gradeId}, ${param.classId})"
                                                    title="Delete">
                                                <i class="bi bi-trash"></i>
                                            </button>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <!-- Footer -->
    <jsp:include page="/common/footer.jsp" />

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function deleteGrade(gradeId, classId) {
            if (confirm('Are you sure you want to delete this grade? This action cannot be undone.')) {
                const form = document.createElement('form');
                form.method = 'POST';
                form.action = '${pageContext.request.contextPath}/admin/grade/delete';

                const gradeInput = document.createElement('input');
                gradeInput.type = 'hidden';
                gradeInput.name = 'id';
                gradeInput.value = gradeId;
                form.appendChild(gradeInput);

                if (classId) {
                    const classInput = document.createElement('input');
                    classInput.type = 'hidden';
                    classInput.name = 'classId';
                    classInput.value = classId;
                    form.appendChild(classInput);
                }

                document.body.appendChild(form);
                form.submit();
            }
        }

        // Auto-submit form when class or term changes
        document.getElementById('classId').addEventListener('change', function() {
            if (this.value) {
                this.form.submit();
            }
        });

        document.getElementById('term').addEventListener('change', function() {
            const classId = document.getElementById('classId').value;
            if (classId) {
                this.form.submit();
            }
        });
    </script>
</body>
</html>

