<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Grade - Mophane Primary School</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        :root {
            --primary-blue: #1e3a8a;
            --light-blue: #3b82f6;
            --accent-gold: #d4af37;
        }

        .navbar {
            background: linear-gradient(135deg, var(--primary-blue) 0%, var(--light-blue) 100%);
        }

        .navbar-brand, .nav-link {
            color: white !important;
        }

        .nav-link:hover {
            color: var(--accent-gold) !important;
        }

        .form-card {
            background: white;
            border-radius: 10px;
            padding: 2rem;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }

        .btn-primary {
            background: var(--primary-blue);
            border: none;
        }

        .btn-primary:hover {
            background: var(--light-blue);
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container-fluid">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/admin/dashboard">
                <img src="${pageContext.request.contextPath}/assets/images/MophaneLogo.png" alt="Logo" height="40">
                Mophane Primary School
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
    <div class="container mt-4">
        <div class="form-card">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2><i class="bi bi-pencil"></i> Edit Grade</h2>
                <a href="${pageContext.request.contextPath}/admin/grades?classId=${grade.classId}" class="btn btn-secondary">
                    <i class="bi bi-arrow-left"></i> Back to Grades
                </a>
            </div>

            <c:if test="${not empty sessionScope.errorMessage}">
                <div class="alert alert-danger alert-dismissible fade show">
                    ${sessionScope.errorMessage}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
                <c:remove var="errorMessage" scope="session"/>
            </c:if>

            <form method="post" action="${pageContext.request.contextPath}/admin/grade/update">
                <input type="hidden" name="gradeId" value="${grade.gradeId}">

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label for="classId" class="form-label">Class <span class="text-danger">*</span></label>
                        <select class="form-select" id="classId" name="classId" required>
                            <c:forEach var="cls" items="${classes}">
                                <option value="${cls.classId}" ${grade.classId == cls.classId ? 'selected' : ''}>
                                    ${cls.className} - Grade ${cls.grade}
                                </option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="col-md-6 mb-3">
                        <label for="studentId" class="form-label">Student <span class="text-danger">*</span></label>
                        <select class="form-select" id="studentId" name="studentId" required>
                            <c:forEach var="student" items="${students}">
                                <option value="${student.studentId}" ${grade.studentId == student.studentId ? 'selected' : ''}>
                                    ${student.firstName} ${student.lastName}
                                </option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="col-md-6 mb-3">
                        <label for="subjectId" class="form-label">Subject <span class="text-danger">*</span></label>
                        <select class="form-select" id="subjectId" name="subjectId" required>
                            <c:forEach var="subject" items="${subjects}">
                                <option value="${subject.subjectId}" ${grade.subjectId == subject.subjectId ? 'selected' : ''}>
                                    ${subject.subjectName} (${subject.subjectCode})
                                </option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="col-md-6 mb-3">
                        <label for="term" class="form-label">Term <span class="text-danger">*</span></label>
                        <select class="form-select" id="term" name="term" required>
                            <option value="Term 1" ${grade.term == 'Term 1' ? 'selected' : ''}>Term 1</option>
                            <option value="Term 2" ${grade.term == 'Term 2' ? 'selected' : ''}>Term 2</option>
                            <option value="Term 3" ${grade.term == 'Term 3' ? 'selected' : ''}>Term 3</option>
                        </select>
                    </div>

                    <div class="col-md-4 mb-3">
                        <label for="examType" class="form-label">Exam Type <span class="text-danger">*</span></label>
                        <select class="form-select" id="examType" name="examType" required>
                            <option value="Midterm" ${grade.examType == 'Midterm' ? 'selected' : ''}>Midterm</option>
                            <option value="Final" ${grade.examType == 'Final' ? 'selected' : ''}>Final</option>
                            <option value="Quiz" ${grade.examType == 'Quiz' ? 'selected' : ''}>Quiz</option>
                            <option value="Assignment" ${grade.examType == 'Assignment' ? 'selected' : ''}>Assignment</option>
                            <option value="Test" ${grade.examType == 'Test' ? 'selected' : ''}>Test</option>
                        </select>
                    </div>

                    <div class="col-md-4 mb-3">
                        <label for="marks" class="form-label">Marks Obtained <span class="text-danger">*</span></label>
                        <input type="number" step="0.01" class="form-control" id="marks" name="marks"
                               value="${grade.marks}" min="0" max="100" required>
                    </div>

                    <div class="col-md-4 mb-3">
                        <label for="totalMarks" class="form-label">Total Marks <span class="text-danger">*</span></label>
                        <input type="number" step="0.01" class="form-control" id="totalMarks" name="totalMarks"
                               value="${grade.totalMarks}" min="1" required>
                    </div>

                    <div class="col-12 mb-3">
                        <label for="comments" class="form-label">Comments</label>
                        <textarea class="form-control" id="comments" name="comments" rows="3"
                                  placeholder="Optional remarks about the student's performance">${grade.comments}</textarea>
                    </div>
                </div>

                <div class="d-flex gap-2">
                    <button type="submit" class="btn btn-primary">
                        <i class="bi bi-save"></i> Update Grade
                    </button>
                    <a href="${pageContext.request.contextPath}/admin/grades?classId=${grade.classId}" class="btn btn-secondary">
                        Cancel
                    </a>
                </div>
            </form>
        </div>
    </div>

    <jsp:include page="/common/footer.jsp" />

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

