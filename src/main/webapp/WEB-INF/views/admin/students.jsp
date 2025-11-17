<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="title" value="Manage Students" scope="request"/>
<jsp:include page="/common/header.jsp">
    <jsp:param name="title" value="Manage Students"/>
</jsp:include>

<div class="container-fluid py-4">
    <!-- Page Header -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="d-flex justify-content-between align-items-center">
                <div>
                    <h2 class="mb-1 fw-bold text-primary">
                        <i class="fas fa-user-graduate me-2"></i>Students Management
                    </h2>
                    <p class="text-muted mb-0">Manage student information and enrollment</p>
                </div>
                <div>
                    <a href="${pageContext.request.contextPath}/admin/student/add"
                       class="btn btn-primary">
                        <i class="fas fa-plus me-1"></i>Add New Student
                    </a>
                </div>
            </div>
        </div>
    </div>

    <!-- Filters and Search -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="card border-0 shadow-sm">
                <div class="card-body">
                    <form method="get" action="${pageContext.request.contextPath}/admin/students" class="row g-3">
                        <div class="col-md-4">
                            <label for="classFilter" class="form-label">Filter by Class</label>
                            <select id="classFilter" name="classId" class="form-select">
                                <option value="">All Classes</option>
                                <c:forEach var="schoolClass" items="${classes}">
                                    <option value="${schoolClass.classId}"
                                            <c:if test="${param.classId == schoolClass.classId}">selected</c:if>>
                                        ${schoolClass.displayName}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="col-md-6">
                            <label for="searchQuery" class="form-label">Search Students</label>
                            <input type="text" id="searchQuery" name="search" class="form-control"
                                   placeholder="Search by name..." value="${param.search}">
                        </div>
                        <div class="col-md-2">
                            <label class="form-label">&nbsp;</label>
                            <div class="d-grid">
                                <button type="submit" class="btn btn-outline-primary">
                                    <i class="fas fa-search me-1"></i>Filter
                                </button>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <!-- Students Table -->
    <div class="row">
        <div class="col-12">
            <div class="card border-0 shadow-sm">
                <div class="card-header bg-white border-bottom-0">
                    <div class="d-flex justify-content-between align-items-center">
                        <h5 class="card-title mb-0">
                            <i class="fas fa-list me-2 text-primary"></i>
                            Students List
                            <c:if test="${not empty students}">
                                <span class="badge bg-primary ms-2">${students.size()} students</span>
                            </c:if>
                        </h5>
                        <c:if test="${not empty searchQuery}">
                            <small class="text-muted">
                                Search results for: "<strong>${searchQuery}</strong>"
                            </small>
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
                                            <th scope="col">Student ID</th>
                                            <th scope="col">Full Name</th>
                                            <th scope="col">Gender</th>
                                            <th scope="col">Date of Birth</th>
                                            <th scope="col">Class</th>
                                            <th scope="col">Parent</th>
                                            <th scope="col">Status</th>
                                            <th scope="col" class="text-center">Actions</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="student" items="${students}" varStatus="status">
                                            <tr>
                                                <td>
                                                    <strong class="text-primary">#${student.studentId}</strong>
                                                </td>
                                                <td>
                                                    <div class="d-flex align-items-center">
                                                        <div class="avatar-sm me-3">
                                                            <div class="avatar-title bg-primary-subtle text-primary rounded-circle">
                                                                ${student.firstName.substring(0,1)}${student.lastName.substring(0,1)}
                                                            </div>
                                                        </div>
                                                        <div>
                                                            <h6 class="mb-0">${student.fullName}</h6>
                                                            <small class="text-muted">Age: ${student.age} years</small>
                                                        </div>
                                                    </div>
                                                </td>
                                                <td>
                                                    <span class="badge ${student.gender == 'M' ? 'bg-info-subtle text-info' : 'bg-warning-subtle text-warning'}">
                                                        <i class="fas ${student.gender == 'M' ? 'fa-mars' : 'fa-venus'} me-1"></i>
                                                        ${student.gender == 'M' ? 'Male' : 'Female'}
                                                    </span>
                                                </td>
                                                <td>
                                                    <fmt:formatDate value="${student.dateOfBirth}" pattern="MMM dd, yyyy"/>
                                                </td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${student.classId > 0}">
                                                            <c:forEach var="schoolClass" items="${classes}">
                                                                <c:if test="${schoolClass.classId == student.classId}">
                                                                    <span class="badge bg-success">${schoolClass.displayName}</span>
                                                                </c:if>
                                                            </c:forEach>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge bg-secondary">Not Assigned</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${student.parentId > 0}">
                                                            <small class="text-muted">
                                                                <i class="fas fa-user-friends me-1"></i>
                                                                Parent ID: ${student.parentId}
                                                            </small>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="text-muted">No Parent</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td>
                                                    <span class="badge ${student.active ? 'bg-success' : 'bg-danger'}">
                                                        <i class="fas ${student.active ? 'fa-check' : 'fa-times'} me-1"></i>
                                                        ${student.active ? 'Active' : 'Inactive'}
                                                    </span>
                                                </td>
                                                <td class="text-center">
                                                    <div class="btn-group" role="group">
                                                        <a href="${pageContext.request.contextPath}/admin/student/edit?id=${student.studentId}"
                                                           class="btn btn-sm btn-outline-primary"
                                                           data-bs-toggle="tooltip" title="Edit Student">
                                                            <i class="fas fa-edit"></i>
                                                        </a>
                                                        <a href="${pageContext.request.contextPath}/admin/student-progress?id=${student.studentId}"
                                                           class="btn btn-sm btn-outline-info"
                                                           data-bs-toggle="tooltip" title="View Progress">
                                                            <i class="fas fa-chart-line"></i>
                                                        </a>
                                                        <form method="post" action="${pageContext.request.contextPath}/admin/student/delete"
                                                              style="display: inline;"
                                                              onsubmit="return confirm('Are you sure you want to delete ${student.fullName}? This will mark the student as inactive.');">
                                                            <input type="hidden" name="id" value="${student.studentId}">
                                                            <button type="submit" class="btn btn-sm btn-outline-danger" title="Delete Student">
                                                                <i class="fas fa-trash"></i>
                                                            </button>
                                                        </form>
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
                                <i class="fas fa-user-graduate fa-3x text-muted mb-3"></i>
                                <h5 class="text-muted">No Students Found</h5>
                                <p class="text-muted mb-4">
                                    <c:choose>
                                        <c:when test="${not empty searchQuery}">
                                            No students match your search criteria.
                                        </c:when>
                                        <c:otherwise>
                                            Start by adding your first student to the system.
                                        </c:otherwise>
                                    </c:choose>
                                </p>
                                <a href="${pageContext.request.contextPath}/admin/student/add"
                                   class="btn btn-primary">
                                    <i class="fas fa-plus me-1"></i>Add First Student
                                </a>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    // Initialize tooltips
    var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
    var tooltipList = tooltipTriggerList.map(function (tooltipTriggerEl) {
        return new bootstrap.Tooltip(tooltipTriggerEl);
    });
</script>

<jsp:include page="/common/footer.jsp"/>

