<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="title" value="Teachers Management" scope="request"/>
<jsp:include page="/common/header.jsp">
    <jsp:param name="title" value="Teachers Management"/>
</jsp:include>

<div class="container-fluid py-4">
    <div class="row">
        <!-- Breadcrumb -->
        <div class="col-12 mb-4">
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a></li>
                    <li class="breadcrumb-item active">Teachers</li>
                </ol>
            </nav>
        </div>
    </div>

    <!-- Header -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="d-flex justify-content-between align-items-center">
                <div>
                    <h2 class="fw-bold text-primary mb-1">
                        <i class="fas fa-chalkboard-teacher me-2"></i>Teachers Management
                    </h2>
                    <p class="text-muted mb-0">Manage teaching staff and their information</p>
                </div>
                <a href="${pageContext.request.contextPath}/admin/teacher/add" class="btn btn-primary">
                    <i class="fas fa-plus me-2"></i>Add New Teacher
                </a>
            </div>
        </div>
    </div>

    <!-- Statistics Cards -->
    <div class="row mb-4">
        <div class="col-xl-3 col-md-6 mb-3">
            <div class="card border-0 shadow-sm">
                <div class="card-body text-center">
                    <div class="stat-icon bg-primary text-white mb-3">
                        <i class="fas fa-users"></i>
                    </div>
                    <h4 class="fw-bold">
                        <c:out value="${teachers != null ? teachers.size() : 0}"/>
                    </h4>
                    <p class="text-muted mb-0">Total Teachers</p>
                </div>
            </div>
        </div>
        <div class="col-xl-3 col-md-6 mb-3">
            <div class="card border-0 shadow-sm">
                <div class="card-body text-center">
                    <div class="stat-icon bg-success text-white mb-3">
                        <i class="fas fa-check-circle"></i>
                    </div>
                    <h4 class="fw-bold">
                        <c:set var="activeCount" value="0"/>
                        <c:forEach var="teacher" items="${teachers}">
                            <c:if test="${teacher.active}">
                                <c:set var="activeCount" value="${activeCount + 1}"/>
                            </c:if>
                        </c:forEach>
                        <c:out value="${activeCount}"/>
                    </h4>
                    <p class="text-muted mb-0">Active Teachers</p>
                </div>
            </div>
        </div>
        <div class="col-xl-3 col-md-6 mb-3">
            <div class="card border-0 shadow-sm">
                <div class="card-body text-center">
                    <div class="stat-icon bg-info text-white mb-3">
                        <i class="fas fa-graduation-cap"></i>
                    </div>
                    <h4 class="fw-bold">8</h4>
                    <p class="text-muted mb-0">Departments</p>
                </div>
            </div>
        </div>
        <div class="col-xl-3 col-md-6 mb-3">
            <div class="card border-0 shadow-sm">
                <div class="card-body text-center">
                    <div class="stat-icon bg-warning text-white mb-3">
                        <i class="fas fa-calendar-alt"></i>
                    </div>
                    <h4 class="fw-bold">24</h4>
                    <p class="text-muted mb-0">Classes Taught</p>
                </div>
            </div>
        </div>
    </div>

    <!-- Teachers Table -->
    <div class="row">
        <div class="col-12">
            <div class="card shadow-sm">
                <div class="card-header bg-white">
                    <div class="d-flex justify-content-between align-items-center">
                        <h5 class="card-title mb-0">
                            <i class="fas fa-list me-2"></i>All Teachers
                        </h5>
                        <div class="d-flex gap-2">
                            <form method="get" class="d-flex">
                                <input type="text" name="search" class="form-control form-control-sm me-2"
                                       placeholder="Search teachers..." value="${param.search}">
                                <button type="submit" class="btn btn-outline-primary btn-sm">
                                    <i class="fas fa-search"></i>
                                </button>
                            </form>
                        </div>
                    </div>
                </div>
                <div class="card-body p-0">
                    <c:choose>
                        <c:when test="${not empty teachers}">
                            <div class="table-responsive">
                                <table class="table table-hover mb-0">
                                    <thead class="table-light">
                                        <tr>
                                            <th>Teacher</th>
                                            <th>Department</th>
                                            <th>Qualification</th>
                                            <th>Contact</th>
                                            <th>Hire Date</th>
                                            <th>Status</th>
                                            <th>Actions</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="teacher" items="${teachers}" varStatus="status">
                                            <tr>
                                                <td>
                                                    <div class="d-flex align-items-center">
                                                        <div class="avatar bg-primary text-white me-3">
                                                            <c:out value="${teacher.firstName.substring(0,1)}${teacher.lastName.substring(0,1)}"/>
                                                        </div>
                                                        <div>
                                                            <div class="fw-semibold">
                                                                <c:out value="${teacher.firstName} ${teacher.lastName}"/>
                                                            </div>
                                                            <small class="text-muted">
                                                                ID: TCH<fmt:formatNumber value="${teacher.teacherId}" pattern="000"/>
                                                            </small>
                                                        </div>
                                                    </div>
                                                </td>
                                                <td>
                                                    <span class="badge bg-info">
                                                        <c:out value="${teacher.department}"/>
                                                    </span>
                                                </td>
                                                <td>
                                                    <c:out value="${teacher.qualification}"/>
                                                </td>
                                                <td>
                                                    <div>
                                                        <c:if test="${not empty teacher.phone}">
                                                            <div><i class="fas fa-phone me-1"></i><c:out value="${teacher.phone}"/></div>
                                                        </c:if>
                                                        <c:if test="${not empty teacher.email}">
                                                            <div><i class="fas fa-envelope me-1"></i><c:out value="${teacher.email}"/></div>
                                                        </c:if>
                                                    </div>
                                                </td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${not empty teacher.hireDate}">
                                                            <fmt:formatDate value="${teacher.hireDate}" pattern="MMM dd, yyyy"/>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="text-muted">Not set</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${teacher.active}">
                                                            <span class="badge bg-success">
                                                                <i class="fas fa-check-circle me-1"></i>Active
                                                            </span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge bg-danger">
                                                                <i class="fas fa-times-circle me-1"></i>Inactive
                                                            </span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td>
                                                    <div class="dropdown">
                                                        <button class="btn btn-sm btn-outline-secondary dropdown-toggle"
                                                                type="button" data-bs-toggle="dropdown">
                                                            <i class="fas fa-ellipsis-v"></i>
                                                        </button>
                                                        <ul class="dropdown-menu">
                                                            <li>
                                                                <a class="dropdown-item" href="${pageContext.request.contextPath}/admin/teacher/edit?id=${teacher.teacherId}">
                                                                    <i class="fas fa-edit me-2"></i>Edit
                                                                </a>
                                                            </li>
                                                            <li>
                                                                <a class="dropdown-item" href="${pageContext.request.contextPath}/admin/teacher/view?id=${teacher.teacherId}">
                                                                    <i class="fas fa-eye me-2"></i>View Details
                                                                </a>
                                                            </li>
                                                            <li><hr class="dropdown-divider"></li>
                                                            <li>
                                                                <a class="dropdown-item text-danger" href="#"
                                                                   onclick="confirmDelete(${teacher.teacherId}, '${teacher.firstName} ${teacher.lastName}')">
                                                                    <i class="fas fa-trash me-2"></i>Delete
                                                                </a>
                                                            </li>
                                                        </ul>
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
                                <i class="fas fa-chalkboard-teacher fa-3x text-muted mb-3"></i>
                                <h5 class="text-muted">No Teachers Found</h5>
                                <p class="text-muted">Start by adding your first teacher to the system.</p>
                                <a href="${pageContext.request.contextPath}/admin/teacher/add" class="btn btn-primary">
                                    <i class="fas fa-plus me-2"></i>Add First Teacher
                                </a>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Delete Confirmation Modal -->
<div class="modal fade" id="deleteModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Confirm Delete</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <p>Are you sure you want to delete <strong id="teacherName"></strong>?</p>
                <p class="text-muted">This action cannot be undone.</p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                <form method="post" style="display: inline;" id="deleteForm">
                    <input type="hidden" name="id" id="teacherIdToDelete">
                    <button type="submit" class="btn btn-danger">Delete</button>
                </form>
            </div>
        </div>
    </div>
</div>

<style>
    .stat-icon {
        width: 50px;
        height: 50px;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        margin: 0 auto;
        font-size: 1.2rem;
    }

    .avatar {
        width: 40px;
        height: 40px;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 14px;
        font-weight: bold;
        flex-shrink: 0;
    }
</style>

<script>
function confirmDelete(teacherId, teacherName) {
    document.getElementById('teacherName').textContent = teacherName;
    document.getElementById('teacherIdToDelete').value = teacherId;
    document.getElementById('deleteForm').action = '${pageContext.request.contextPath}/admin/teacher/delete';

    const modal = new bootstrap.Modal(document.getElementById('deleteModal'));
    modal.show();
}
</script>

<jsp:include page="/common/footer.jsp"/>
