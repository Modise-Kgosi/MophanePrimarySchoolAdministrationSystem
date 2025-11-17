<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="title" value="Classes Management" scope="request"/>
<jsp:include page="/common/header.jsp">
    <jsp:param name="title" value="Classes Management"/>
</jsp:include>

<div class="container-fluid py-4">
    <div class="row">
        <!-- Breadcrumb -->
        <div class="col-12 mb-4">
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a></li>
                    <li class="breadcrumb-item active">Classes</li>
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
                        <i class="fas fa-door-open me-2"></i>Classes Management
                    </h2>
                    <p class="text-muted mb-0">Manage school classes and their enrollment</p>
                </div>
                <a href="${pageContext.request.contextPath}/admin/class/add" class="btn btn-primary">
                    <i class="fas fa-plus me-2"></i>Create New Class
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
                        <i class="fas fa-door-open"></i>
                    </div>
                    <h4 class="fw-bold">
                        <c:out value="${classes != null ? classes.size() : 0}"/>
                    </h4>
                    <p class="text-muted mb-0">Total Classes</p>
                </div>
            </div>
        </div>
        <div class="col-xl-3 col-md-6 mb-3">
            <div class="card border-0 shadow-sm">
                <div class="card-body text-center">
                    <div class="stat-icon bg-success text-white mb-3">
                        <i class="fas fa-users"></i>
                    </div>
                    <h4 class="fw-bold">
                        <c:set var="totalEnrollment" value="0"/>
                        <c:forEach var="schoolClass" items="${classes}">
                            <c:set var="totalEnrollment" value="${totalEnrollment + schoolClass.currentEnrollment}"/>
                        </c:forEach>
                        <c:out value="${totalEnrollment}"/>
                    </h4>
                    <p class="text-muted mb-0">Total Students</p>
                </div>
            </div>
        </div>
        <div class="col-xl-3 col-md-6 mb-3">
            <div class="card border-0 shadow-sm">
                <div class="card-body text-center">
                    <div class="stat-icon bg-info text-white mb-3">
                        <i class="fas fa-chart-line"></i>
                    </div>
                    <h4 class="fw-bold">
                        <c:set var="totalCapacity" value="0"/>
                        <c:forEach var="schoolClass" items="${classes}">
                            <c:set var="totalCapacity" value="${totalCapacity + schoolClass.capacity}"/>
                        </c:forEach>
                        <c:choose>
                            <c:when test="${totalCapacity > 0}">
                                <fmt:formatNumber value="${(totalEnrollment / totalCapacity) * 100}" maxFractionDigits="1"/>%
                            </c:when>
                            <c:otherwise>0%</c:otherwise>
                        </c:choose>
                    </h4>
                    <p class="text-muted mb-0">Avg. Utilization</p>
                </div>
            </div>
        </div>
        <div class="col-xl-3 col-md-6 mb-3">
            <div class="card border-0 shadow-sm">
                <div class="card-body text-center">
                    <div class="stat-icon bg-warning text-white mb-3">
                        <i class="fas fa-check-circle"></i>
                    </div>
                    <h4 class="fw-bold">
                        <c:set var="activeCount" value="0"/>
                        <c:forEach var="schoolClass" items="${classes}">
                            <c:if test="${schoolClass.active}">
                                <c:set var="activeCount" value="${activeCount + 1}"/>
                            </c:if>
                        </c:forEach>
                        <c:out value="${activeCount}"/>
                    </h4>
                    <p class="text-muted mb-0">Active Classes</p>
                </div>
            </div>
        </div>
    </div>

    <!-- Classes Grid -->
    <div class="row">
        <div class="col-12">
            <div class="card shadow-sm">
                <div class="card-header bg-white">
                    <div class="d-flex justify-content-between align-items-center">
                        <h5 class="card-title mb-0">
                            <i class="fas fa-list me-2"></i>All Classes
                        </h5>
                        <div class="d-flex gap-2">
                            <form method="get" class="d-flex">
                                <select name="grade" class="form-select form-select-sm me-2" onchange="this.form.submit()">
                                    <option value="">All Grades</option>
                                    <option value="Grade 1" ${param.grade == 'Grade 1' ? 'selected' : ''}>Grade 1</option>
                                    <option value="Grade 2" ${param.grade == 'Grade 2' ? 'selected' : ''}>Grade 2</option>
                                    <option value="Grade 3" ${param.grade == 'Grade 3' ? 'selected' : ''}>Grade 3</option>
                                    <option value="Grade 4" ${param.grade == 'Grade 4' ? 'selected' : ''}>Grade 4</option>
                                    <option value="Grade 5" ${param.grade == 'Grade 5' ? 'selected' : ''}>Grade 5</option>
                                    <option value="Grade 6" ${param.grade == 'Grade 6' ? 'selected' : ''}>Grade 6</option>
                                    <option value="Grade 7" ${param.grade == 'Grade 7' ? 'selected' : ''}>Grade 7</option>
                                </select>
                            </form>
                        </div>
                    </div>
                </div>
                <div class="card-body">
                    <c:choose>
                        <c:when test="${not empty classes}">
                            <div class="row">
                                <c:forEach var="schoolClass" items="${classes}" varStatus="status">
                                    <div class="col-xl-4 col-lg-6 mb-4">
                                        <div class="card class-card h-100 border">
                                            <div class="card-header bg-light">
                                                <div class="d-flex justify-content-between align-items-center">
                                                    <h6 class="card-title mb-0 fw-bold">
                                                        <c:out value="${schoolClass.className}"/>
                                                    </h6>
                                                    <c:choose>
                                                        <c:when test="${schoolClass.active}">
                                                            <span class="badge bg-success">
                                                                <i class="fas fa-check-circle me-1"></i>Active
                                                            </span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge bg-secondary">
                                                                <i class="fas fa-pause-circle me-1"></i>Inactive
                                                            </span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                            </div>
                                            <div class="card-body">
                                                <div class="text-center mb-3">
                                                    <div class="class-icon mb-3">
                                                        <i class="fas fa-door-open fa-3x text-primary"></i>
                                                    </div>

                                                    <div class="mb-3">
                                                        <span class="badge bg-primary fs-6">
                                                            <c:out value="${schoolClass.grade}"/>
                                                        </span>
                                                    </div>

                                                    <c:if test="${not empty schoolClass.description}">
                                                        <p class="text-muted small">
                                                            <c:out value="${schoolClass.description}"/>
                                                        </p>
                                                    </c:if>
                                                </div>

                                                <!-- Class Stats -->
                                                <div class="row text-center mb-3">
                                                    <div class="col-6">
                                                        <div class="border-end">
                                                            <h5 class="fw-bold text-success mb-1">
                                                                <c:out value="${schoolClass.currentEnrollment}"/>
                                                            </h5>
                                                            <small class="text-muted">Students</small>
                                                        </div>
                                                    </div>
                                                    <div class="col-6">
                                                        <h5 class="fw-bold text-info mb-1">
                                                            <c:out value="${schoolClass.capacity}"/>
                                                        </h5>
                                                        <small class="text-muted">Capacity</small>
                                                    </div>
                                                </div>

                                                <!-- Enrollment Progress -->
                                                <div class="mb-3">
                                                    <div class="d-flex justify-content-between align-items-center mb-1">
                                                        <small class="text-muted">Enrollment</small>
                                                        <small class="text-muted">
                                                            <c:choose>
                                                                <c:when test="${schoolClass.capacity > 0}">
                                                                    <fmt:formatNumber value="${(schoolClass.currentEnrollment / schoolClass.capacity) * 100}" maxFractionDigits="1"/>%
                                                                </c:when>
                                                                <c:otherwise>0%</c:otherwise>
                                                            </c:choose>
                                                        </small>
                                                    </div>
                                                    <div class="progress" style="height: 8px;">
                                                        <c:set var="percentage" value="${schoolClass.capacity > 0 ? (schoolClass.currentEnrollment / schoolClass.capacity) * 100 : 0}"/>
                                                        <div class="progress-bar
                                                             <c:choose>
                                                                 <c:when test="${percentage >= 90}">bg-danger</c:when>
                                                                 <c:when test="${percentage >= 75}">bg-warning</c:when>
                                                                 <c:otherwise>bg-success</c:otherwise>
                                                             </c:choose>"
                                                             role="progressbar" style="width: ${percentage}%">
                                                        </div>
                                                    </div>
                                                </div>

                                                <!-- Class Teacher -->
                                                <c:if test="${schoolClass.teacherId > 0}">
                                                    <div class="mb-3">
                                                        <small class="text-muted d-block">Class Teacher:</small>
                                                        <span class="badge bg-info">
                                                            <i class="fas fa-user-tie me-1"></i>Teacher ID: ${schoolClass.teacherId}
                                                        </span>
                                                    </div>
                                                </c:if>
                                            </div>
                                            <div class="card-footer bg-light">
                                                <div class="d-flex justify-content-between">
                                                    <div class="btn-group btn-group-sm" role="group">
                                                        <a href="${pageContext.request.contextPath}/admin/class/view?id=${schoolClass.classId}"
                                                           class="btn btn-outline-primary">
                                                            <i class="fas fa-eye"></i>
                                                        </a>
                                                        <a href="${pageContext.request.contextPath}/admin/class/edit?id=${schoolClass.classId}"
                                                           class="btn btn-outline-secondary">
                                                            <i class="fas fa-edit"></i>
                                                        </a>
                                                        <button type="button" class="btn btn-outline-danger"
                                                                onclick="confirmDelete(${schoolClass.classId}, '${schoolClass.className}')">
                                                            <i class="fas fa-trash"></i>
                                                        </button>
                                                    </div>
                                                    <a href="${pageContext.request.contextPath}/admin/students?classId=${schoolClass.classId}"
                                                       class="btn btn-sm btn-primary">
                                                        View Students
                                                    </a>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="text-center py-5">
                                <i class="fas fa-door-open fa-3x text-muted mb-3"></i>
                                <h5 class="text-muted">No Classes Found</h5>
                                <p class="text-muted">Start by creating your first class to organize students.</p>
                                <a href="${pageContext.request.contextPath}/admin/class/add" class="btn btn-primary">
                                    <i class="fas fa-plus me-2"></i>Create First Class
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
                <p>Are you sure you want to delete class <strong id="className"></strong>?</p>
                <p class="text-muted">This action will remove the class and unassign all students. This cannot be undone.</p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                <form method="post" style="display: inline;" id="deleteForm">
                    <input type="hidden" name="id" id="classIdToDelete">
                    <button type="submit" class="btn btn-danger">Delete Class</button>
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

    .class-card {
        transition: all 0.3s ease;
        border: 1px solid #dee2e6;
    }

    .class-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 8px 25px rgba(0,0,0,0.1);
        border-color: #007bff;
    }

    .class-icon {
        opacity: 0.8;
    }
</style>

<script>
function confirmDelete(classId, className) {
    document.getElementById('className').textContent = className;
    document.getElementById('classIdToDelete').value = classId;
    document.getElementById('deleteForm').action = '${pageContext.request.contextPath}/admin/class/delete';

    const modal = new bootstrap.Modal(document.getElementById('deleteModal'));
    modal.show();
}
</script>

<jsp:include page="/common/footer.jsp"/>
