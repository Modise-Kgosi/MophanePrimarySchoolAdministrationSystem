<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="title" value="My Students" scope="request"/>
<jsp:include page="/common/header.jsp">
    <jsp:param name="title" value="My Students"/>
</jsp:include>

<div class="container-fluid py-4">
    <!-- Page Header -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="d-flex justify-content-between align-items-center">
                <div>
                    <h1 class="h3 mb-0">
                        <i class="fas fa-users me-2 text-primary"></i>My Students
                    </h1>
                    <p class="text-muted">View and manage students in your classes</p>
                </div>
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb mb-0">
                        <li class="breadcrumb-item">
                            <a href="${pageContext.request.contextPath}/teacher/dashboard">Dashboard</a>
                        </li>
                        <li class="breadcrumb-item active">Students</li>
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

    <!-- Filter and Search Section -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="card border-0 shadow-sm">
                <div class="card-body">
                    <form method="GET" action="${pageContext.request.contextPath}/teacher/students" class="row g-3">
                        <div class="col-lg-4">
                            <label for="classFilter" class="form-label">Filter by Class</label>
                            <select name="classId" id="classFilter" class="form-select">
                                <option value="">All My Classes</option>
                                <c:forEach var="schoolClass" items="${myClasses}">
                                    <option value="${schoolClass.classId}"
                                            ${selectedClass != null && selectedClass.classId == schoolClass.classId ? 'selected' : ''}>
                                        ${schoolClass.className} - ${schoolClass.grade}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="col-lg-6">
                            <label for="searchTerm" class="form-label">Search Students</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="fas fa-search"></i></span>
                                <input type="text" name="search" id="searchTerm" class="form-control"
                                       placeholder="Search by name, student ID..."
                                       value="${param.search}">
                            </div>
                        </div>
                        <div class="col-lg-2">
                            <label class="form-label d-block">&nbsp;</label>
                            <button type="submit" class="btn btn-primary w-100">
                                <i class="fas fa-filter me-1"></i>Filter
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <!-- Selected Class Info -->
    <c:if test="${not empty selectedClass}">
        <div class="row mb-4">
            <div class="col-12">
                <div class="card border-0 shadow-sm bg-light">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h5 class="mb-1">
                                    <i class="fas fa-door-open me-2 text-primary"></i>
                                    ${selectedClass.className}
                                </h5>
                                <p class="text-muted mb-0">${selectedClass.description}</p>
                            </div>
                            <div class="text-end">
                                <span class="badge bg-primary fs-6">${selectedClass.grade}</span>
                                <div class="small text-muted mt-1">
                                    ${selectedClass.currentEnrollment}/${selectedClass.capacity} students
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </c:if>

    <!-- Students List -->
    <div class="row">
        <div class="col-12">
            <div class="card border-0 shadow-sm">
                <div class="card-header bg-white border-bottom-0">
                    <div class="d-flex justify-content-between align-items-center">
                        <h5 class="card-title mb-0">
                            <i class="fas fa-list me-2 text-primary"></i>Students List
                        </h5>
                        <c:if test="${not empty selectedClass}">
                            <a href="${pageContext.request.contextPath}/teacher/student/enroll?classId=${selectedClass.classId}"
                               class="btn btn-outline-success btn-sm">
                                <i class="fas fa-user-plus me-1"></i>Enroll New Student
                            </a>
                        </c:if>
                    </div>
                </div>
                <div class="card-body p-0">
                    <c:choose>
                        <c:when test="${not empty students}">
                            <div class="table-responsive">
                                <table class="table table-hover mb-0">
                                    <thead class="table-light">
                                        <tr>
                                            <th scope="col">Student</th>
                                            <th scope="col">Student ID</th>
                                            <th scope="col">Class</th>
                                            <th scope="col">Contact</th>
                                            <th scope="col">Enrollment Date</th>
                                            <th scope="col">Actions</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="student" items="${students}" varStatus="status">
                                            <tr>
                                                <td>
                                                    <div class="d-flex align-items-center">
                                                        <div class="avatar-circle me-3">
                                                            ${student.firstName.substring(0,1)}${student.lastName.substring(0,1)}
                                                        </div>
                                                        <div>
                                                            <div class="fw-bold">${student.firstName} ${student.lastName}</div>
                                                            <small class="text-muted">
                                                                <c:choose>
                                                                    <c:when test="${student.age != null}">
                                                                        Age: ${student.age}
                                                                    </c:when>
                                                                    <c:otherwise>
                                                                        DOB: <fmt:formatDate value="${student.dateOfBirth}" pattern="MMM dd, yyyy"/>
                                                                    </c:otherwise>
                                                                </c:choose>
                                                            </small>
                                                        </div>
                                                    </div>
                                                </td>
                                                <td>
                                                    <span class="badge bg-secondary">${student.studentId}</span>
                                                </td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${not empty selectedClass}">
                                                            ${selectedClass.className}
                                                        </c:when>
                                                        <c:otherwise>
                                                            ${student.className != null ? student.className : 'Not Assigned'}
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td>
                                                    <div class="small">
                                                        <div><i class="fas fa-envelope me-1 text-muted"></i>${student.email}</div>
                                                        <c:if test="${not empty student.phone}">
                                                            <div><i class="fas fa-phone me-1 text-muted"></i>${student.phone}</div>
                                                        </c:if>
                                                    </div>
                                                </td>
                                                <td>
                                                    <fmt:formatDate value="${student.enrollmentDate}" pattern="MMM dd, yyyy"/>
                                                </td>
                                                <td>
                                                    <div class="btn-group" role="group">
                                                        <a href="${pageContext.request.contextPath}/teacher/grades?studentId=${student.studentId}&classId=${selectedClass != null ? selectedClass.classId : ''}"
                                                           class="btn btn-outline-primary btn-sm" title="View Grades">
                                                            <i class="fas fa-chart-line"></i>
                                                        </a>
                                                        <a href="${pageContext.request.contextPath}/teacher/grade/add?studentId=${student.studentId}&classId=${selectedClass != null ? selectedClass.classId : ''}"
                                                           class="btn btn-outline-success btn-sm" title="Add Grade">
                                                            <i class="fas fa-plus"></i>
                                                        </a>
                                                        <a href="${pageContext.request.contextPath}/teacher/student/profile?id=${student.studentId}"
                                                           class="btn btn-outline-info btn-sm" title="View Profile">
                                                            <i class="fas fa-eye"></i>
                                                        </a>
                                                    </div>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="text-center py-5">
                                <i class="fas fa-users fa-4x text-muted mb-3"></i>
                                <h4 class="text-muted mb-3">No Students Found</h4>
                                <p class="text-muted mb-4">
                                    <c:choose>
                                        <c:when test="${not empty param.search}">
                                            No students match your search criteria.
                                        </c:when>
                                        <c:when test="${not empty selectedClass}">
                                            This class doesn't have any students enrolled yet.
                                        </c:when>
                                        <c:otherwise>
                                            You don't have any students in your classes yet.
                                        </c:otherwise>
                                    </c:choose>
                                </p>
                                <c:if test="${not empty selectedClass}">
                                    <a href="${pageContext.request.contextPath}/teacher/student/enroll?classId=${selectedClass.classId}"
                                       class="btn btn-primary">
                                        <i class="fas fa-user-plus me-1"></i>Enroll First Student
                                    </a>
                                </c:if>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>

    <!-- Statistics Summary -->
    <c:if test="${not empty students}">
        <div class="row mt-4">
            <div class="col-lg-3 col-md-6 mb-3">
                <div class="card border-0 bg-primary text-white">
                    <div class="card-body text-center">
                        <i class="fas fa-users fa-2x mb-2"></i>
                        <h4 class="mb-1">${students.size()}</h4>
                        <small>Total Students</small>
                    </div>
                </div>
            </div>
            <div class="col-lg-3 col-md-6 mb-3">
                <div class="card border-0 bg-success text-white">
                    <div class="card-body text-center">
                        <i class="fas fa-graduation-cap fa-2x mb-2"></i>
                        <h4 class="mb-1">
                            <c:set var="maleCount" value="0"/>
                            <c:forEach var="student" items="${students}">
                                <c:if test="${student.gender == 'M' || student.gender == 'Male'}">
                                    <c:set var="maleCount" value="${maleCount + 1}"/>
                                </c:if>
                            </c:forEach>
                            ${maleCount}
                        </h4>
                        <small>Male Students</small>
                    </div>
                </div>
            </div>
            <div class="col-lg-3 col-md-6 mb-3">
                <div class="card border-0 bg-warning text-white">
                    <div class="card-body text-center">
                        <i class="fas fa-female fa-2x mb-2"></i>
                        <h4 class="mb-1">${students.size() - maleCount}</h4>
                        <small>Female Students</small>
                    </div>
                </div>
            </div>
            <div class="col-lg-3 col-md-6 mb-3">
                <div class="card border-0 bg-info text-white">
                    <div class="card-body text-center">
                        <i class="fas fa-calendar fa-2x mb-2"></i>
                        <h4 class="mb-1">
                            <c:choose>
                                <c:when test="${not empty selectedClass}">
                                    1
                                </c:when>
                                <c:otherwise>
                                    ${myClasses.size()}
                                </c:otherwise>
                            </c:choose>
                        </h4>
                        <small>
                            <c:choose>
                                <c:when test="${not empty selectedClass}">
                                    Class Selected
                                </c:when>
                                <c:otherwise>
                                    Classes Total
                                </c:otherwise>
                            </c:choose>
                        </small>
                    </div>
                </div>
            </div>
        </div>
    </c:if>
</div>

<style>
.avatar-circle {
    width: 40px;
    height: 40px;
    border-radius: 50%;
    background: linear-gradient(135deg, #007bff, #0056b3);
    color: white;
    display: flex;
    align-items: center;
    justify-content: center;
    font-weight: bold;
    font-size: 14px;
}

.table-hover tbody tr:hover {
    background-color: rgba(0,123,255,0.05);
}

.btn-group .btn {
    margin-right: 2px;
}

.btn-group .btn:last-child {
    margin-right: 0;
}

.badge.fs-6 {
    font-size: 0.85rem !important;
    padding: 6px 10px;
}

.card {
    transition: all 0.3s ease;
}

.card:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 25px rgba(0,0,0,0.1) !important;
}

@media (max-width: 768px) {
    .btn-group {
        flex-direction: column;
    }

    .btn-group .btn {
        margin-bottom: 4px;
        margin-right: 0;
        border-radius: 0.25rem !important;
    }

    .table-responsive {
        font-size: 0.875rem;
    }

    .avatar-circle {
        width: 35px;
        height: 35px;
        font-size: 12px;
    }
}
</style>

<jsp:include page="/common/footer.jsp"/>
