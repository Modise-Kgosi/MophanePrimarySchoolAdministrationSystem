<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="title" value="Class Details" scope="request"/>
<jsp:include page="/common/header.jsp">
    <jsp:param name="title" value="Class Details"/>
</jsp:include>

<div class="container-fluid py-4">
    <!-- Breadcrumb -->
    <div class="row mb-4">
        <div class="col-12">
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/admin/classes">Classes</a></li>
                    <li class="breadcrumb-item active">Class Details</li>
                </ol>
            </nav>
        </div>
    </div>

    <c:if test="${not empty schoolClass}">
        <!-- Header -->
        <div class="row mb-4">
            <div class="col-12">
                <div class="card border-0 shadow-sm">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-start">
                            <div>
                                <h2 class="fw-bold text-primary mb-2">
                                    <i class="fas fa-door-open me-2"></i><c:out value="${schoolClass.className}"/>
                                </h2>
                                <p class="text-muted mb-3">
                                    <i class="fas fa-graduation-cap me-2"></i>
                                    <c:out value="${schoolClass.grade}"/>
                                </p>
                                <c:if test="${not empty schoolClass.description}">
                                    <p class="mb-0"><c:out value="${schoolClass.description}"/></p>
                                </c:if>
                            </div>
                            <div>
                                <a href="${pageContext.request.contextPath}/admin/class/edit?id=${schoolClass.classId}"
                                   class="btn btn-primary me-2">
                                    <i class="fas fa-edit me-1"></i>Edit Class
                                </a>
                                <a href="${pageContext.request.contextPath}/admin/classes" class="btn btn-secondary">
                                    <i class="fas fa-arrow-left me-1"></i>Back to Classes
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Class Information -->
        <div class="row mb-4">
            <div class="col-md-6">
                <div class="card border-0 shadow-sm h-100">
                    <div class="card-header bg-white">
                        <h5 class="card-title mb-0">
                            <i class="fas fa-info-circle me-2"></i>Class Information
                        </h5>
                    </div>
                    <div class="card-body">
                        <table class="table table-borderless">
                            <tbody>
                                <tr>
                                    <th width="40%">Class Name:</th>
                                    <td><c:out value="${schoolClass.className}"/></td>
                                </tr>
                                <tr>
                                    <th>Grade Level:</th>
                                    <td><c:out value="${schoolClass.grade}"/></td>
                                </tr>
                                <tr>
                                    <th>Capacity:</th>
                                    <td>
                                        <c:out value="${schoolClass.capacity}"/> students
                                    </td>
                                </tr>
                                <tr>
                                    <th>Current Enrollment:</th>
                                    <td>
                                        <c:set var="enrollmentCount" value="${students != null ? students.size() : 0}"/>
                                        <span class="fw-bold <c:if test='${enrollmentCount >= schoolClass.capacity}'>text-danger</c:if>">
                                            ${enrollmentCount}
                                        </span> / ${schoolClass.capacity}
                                        <c:if test="${enrollmentCount >= schoolClass.capacity}">
                                            <span class="badge bg-danger ms-2">Full</span>
                                        </c:if>
                                    </td>
                                </tr>
                                <tr>
                                    <th>Status:</th>
                                    <td>
                                        <c:choose>
                                            <c:when test="${schoolClass.active}">
                                                <span class="badge bg-success">Active</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-secondary">Inactive</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <div class="col-md-6">
                <div class="card border-0 shadow-sm h-100">
                    <div class="card-header bg-white">
                        <h5 class="card-title mb-0">
                            <i class="fas fa-chalkboard-teacher me-2"></i>Class Teacher
                        </h5>
                    </div>
                    <div class="card-body">
                        <c:choose>
                            <c:when test="${not empty schoolClass.teacherName}">
                                <div class="d-flex align-items-center">
                                    <div class="avatar-circle bg-primary text-white me-3">
                                        <i class="fas fa-user-tie fa-2x"></i>
                                    </div>
                                    <div>
                                        <h5 class="mb-1"><c:out value="${schoolClass.teacherName}"/></h5>
                                        <p class="text-muted mb-0">Class Teacher</p>
                                        <a href="${pageContext.request.contextPath}/admin/teacher/view?id=${schoolClass.teacherId}"
                                           class="btn btn-sm btn-outline-primary mt-2">
                                            <i class="fas fa-user me-1"></i>View Profile
                                        </a>
                                    </div>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="text-center text-muted py-4">
                                    <i class="fas fa-user-slash fa-3x mb-3"></i>
                                    <p>No teacher assigned to this class yet.</p>
                                    <a href="${pageContext.request.contextPath}/admin/class/edit?id=${schoolClass.classId}"
                                       class="btn btn-sm btn-primary">
                                        Assign Teacher
                                    </a>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>
        </div>

        <!-- Students List -->
        <div class="row">
            <div class="col-12">
                <div class="card border-0 shadow-sm">
                    <div class="card-header bg-white">
                        <div class="d-flex justify-content-between align-items-center">
                            <h5 class="card-title mb-0">
                                <i class="fas fa-users me-2"></i>Students in this Class
                            </h5>
                            <a href="${pageContext.request.contextPath}/admin/student/add?classId=${schoolClass.classId}"
                               class="btn btn-sm btn-primary">
                                <i class="fas fa-plus me-1"></i>Add Student
                            </a>
                        </div>
                    </div>
                    <div class="card-body">
                        <c:choose>
                            <c:when test="${not empty students}">
                                <div class="table-responsive">
                                    <table class="table table-hover">
                                        <thead>
                                            <tr>
                                                <th>ID</th>
                                                <th>Name</th>
                                                <th>Gender</th>
                                                <th>Date of Birth</th>
                                                <th>Emergency Contact</th>
                                                <th>Actions</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach var="student" items="${students}">
                                                <tr>
                                                    <td><c:out value="${student.studentId}"/></td>
                                                    <td>
                                                        <strong><c:out value="${student.fullName}"/></strong>
                                                    </td>
                                                    <td>
                                                        <c:choose>
                                                            <c:when test="${student.gender == 'Male'}">
                                                                <i class="fas fa-mars text-primary me-1"></i>Male
                                                            </c:when>
                                                            <c:otherwise>
                                                                <i class="fas fa-venus text-danger me-1"></i>Female
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                    <td>
                                                        <fmt:formatDate value="${student.dateOfBirth}" pattern="MMM dd, yyyy"/>
                                                    </td>
                                                    <td>
                                                        <c:if test="${not empty student.emergencyContact}">
                                                            <c:out value="${student.emergencyContact}"/>
                                                            <c:if test="${not empty student.emergencyPhone}">
                                                                <br><small class="text-muted">${student.emergencyPhone}</small>
                                                            </c:if>
                                                        </c:if>
                                                    </td>
                                                    <td>
                                                        <div class="btn-group btn-group-sm">
                                                            <a href="${pageContext.request.contextPath}/admin/student/view?id=${student.studentId}"
                                                               class="btn btn-outline-primary" title="View Details">
                                                                <i class="fas fa-eye"></i>
                                                            </a>
                                                            <a href="${pageContext.request.contextPath}/admin/student/edit?id=${student.studentId}"
                                                               class="btn btn-outline-secondary" title="Edit">
                                                                <i class="fas fa-edit"></i>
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
                                    <i class="fas fa-users fa-3x text-muted mb-3"></i>
                                    <h5 class="text-muted">No Students Enrolled</h5>
                                    <p class="text-muted">This class doesn't have any students yet.</p>
                                    <a href="${pageContext.request.contextPath}/admin/student/add?classId=${schoolClass.classId}"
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
    </c:if>

    <c:if test="${empty schoolClass}">
        <div class="row">
            <div class="col-12">
                <div class="card border-0 shadow-sm">
                    <div class="card-body text-center py-5">
                        <i class="fas fa-exclamation-triangle fa-3x text-warning mb-3"></i>
                        <h3>Class Not Found</h3>
                        <p class="text-muted">The requested class could not be found.</p>
                        <a href="${pageContext.request.contextPath}/admin/classes" class="btn btn-primary">
                            Back to Classes
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </c:if>
</div>

<style>
    .avatar-circle {
        width: 80px;
        height: 80px;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
    }
</style>

<jsp:include page="/common/footer.jsp"/>

