<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="title" value="Subject Details" scope="request"/>
<jsp:include page="/common/header.jsp">
    <jsp:param name="title" value="Subject Details"/>
</jsp:include>

<div class="container-fluid py-4">
    <!-- Breadcrumb -->
    <div class="row mb-4">
        <div class="col-12">
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/admin/subjects">Subjects</a></li>
                    <li class="breadcrumb-item active">Subject Details</li>
                </ol>
            </nav>
        </div>
    </div>

    <c:if test="${not empty subject}">
        <!-- Header -->
        <div class="row mb-4">
            <div class="col-12">
                <div class="card border-0 shadow-sm">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-start">
                            <div>
                                <div class="mb-3">
                                    <span class="badge bg-primary fs-5">
                                        <c:out value="${subject.subjectCode}"/>
                                    </span>
                                    <c:choose>
                                        <c:when test="${subject.active}">
                                            <span class="badge bg-success ms-2">Active</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-secondary ms-2">Inactive</span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                                <h2 class="fw-bold text-primary mb-2">
                                    <i class="fas fa-book me-2"></i><c:out value="${subject.subjectName}"/>
                                </h2>
                                <c:if test="${not empty subject.description}">
                                    <p class="text-muted mb-0"><c:out value="${subject.description}"/></p>
                                </c:if>
                            </div>
                            <div>
                                <a href="${pageContext.request.contextPath}/admin/subject/edit?id=${subject.subjectId}"
                                   class="btn btn-primary me-2">
                                    <i class="fas fa-edit me-1"></i>Edit Subject
                                </a>
                                <a href="${pageContext.request.contextPath}/admin/subjects" class="btn btn-secondary">
                                    <i class="fas fa-arrow-left me-1"></i>Back to Subjects
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Subject Information -->
        <div class="row mb-4">
            <div class="col-md-6">
                <div class="card border-0 shadow-sm h-100">
                    <div class="card-header bg-white">
                        <h5 class="card-title mb-0">
                            <i class="fas fa-info-circle me-2"></i>Subject Information
                        </h5>
                    </div>
                    <div class="card-body">
                        <table class="table table-borderless">
                            <tbody>
                                <tr>
                                    <th width="40%">Subject Name:</th>
                                    <td><c:out value="${subject.subjectName}"/></td>
                                </tr>
                                <tr>
                                    <th>Subject Code:</th>
                                    <td>
                                        <span class="badge bg-primary">
                                            <c:out value="${subject.subjectCode}"/>
                                        </span>
                                    </td>
                                </tr>
                                <tr>
                                    <th>Credits:</th>
                                    <td>
                                        <strong class="text-success">${subject.credits}</strong> credits
                                    </td>
                                </tr>
                                <tr>
                                    <th>Grade Level:</th>
                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty subject.grade}">
                                                <span class="badge bg-info"><c:out value="${subject.grade}"/></span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="text-muted">All Grades</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                                <tr>
                                    <th>Subject Type:</th>
                                    <td>
                                        <c:choose>
                                            <c:when test="${subject.credits >= 2}">
                                                <span class="badge bg-warning">
                                                    <i class="fas fa-star me-1"></i>Core Subject
                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-info">
                                                    <i class="fas fa-heart me-1"></i>Elective
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                                <tr>
                                    <th>Status:</th>
                                    <td>
                                        <c:choose>
                                            <c:when test="${subject.active}">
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
                            <i class="fas fa-chart-line me-2"></i>Quick Stats
                        </h5>
                    </div>
                    <div class="card-body">
                        <div class="text-center py-4">
                            <div class="subject-icon mb-3">
                                <c:choose>
                                    <c:when test="${subject.subjectName.toLowerCase().contains('math')}">
                                        <i class="fas fa-calculator fa-5x text-primary"></i>
                                    </c:when>
                                    <c:when test="${subject.subjectName.toLowerCase().contains('english')}">
                                        <i class="fas fa-book-open fa-5x text-success"></i>
                                    </c:when>
                                    <c:when test="${subject.subjectName.toLowerCase().contains('science')}">
                                        <i class="fas fa-flask fa-5x text-info"></i>
                                    </c:when>
                                    <c:when test="${subject.subjectName.toLowerCase().contains('social')}">
                                        <i class="fas fa-globe fa-5x text-warning"></i>
                                    </c:when>
                                    <c:when test="${subject.subjectName.toLowerCase().contains('physical')}">
                                        <i class="fas fa-running fa-5x text-danger"></i>
                                    </c:when>
                                    <c:otherwise>
                                        <i class="fas fa-book fa-5x text-secondary"></i>
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <div class="mt-4">
                                <a href="${pageContext.request.contextPath}/admin/grades?subjectId=${subject.subjectId}"
                                   class="btn btn-primary">
                                    <i class="fas fa-clipboard-list me-2"></i>View Grades for this Subject
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Description -->
        <c:if test="${not empty subject.description}">
            <div class="row mb-4">
                <div class="col-12">
                    <div class="card border-0 shadow-sm">
                        <div class="card-header bg-white">
                            <h5 class="card-title mb-0">
                                <i class="fas fa-align-left me-2"></i>Description
                            </h5>
                        </div>
                        <div class="card-body">
                            <p class="mb-0"><c:out value="${subject.description}"/></p>
                        </div>
                    </div>
                </div>
            </div>
        </c:if>

        <!-- Actions -->
        <div class="row">
            <div class="col-12">
                <div class="card border-0 shadow-sm">
                    <div class="card-header bg-white">
                        <h5 class="card-title mb-0">
                            <i class="fas fa-cogs me-2"></i>Actions
                        </h5>
                    </div>
                    <div class="card-body">
                        <div class="d-flex gap-2">
                            <a href="${pageContext.request.contextPath}/admin/subject/edit?id=${subject.subjectId}"
                               class="btn btn-primary">
                                <i class="fas fa-edit me-2"></i>Edit Subject
                            </a>
                            <a href="${pageContext.request.contextPath}/admin/grades?subjectId=${subject.subjectId}"
                               class="btn btn-info">
                                <i class="fas fa-clipboard-list me-2"></i>View Grades
                            </a>
                            <a href="${pageContext.request.contextPath}/admin/grade/add?subjectId=${subject.subjectId}"
                               class="btn btn-success">
                                <i class="fas fa-plus me-2"></i>Add New Grade
                            </a>
                            <button type="button" class="btn btn-danger"
                                    onclick="confirmDelete(${subject.subjectId}, '${subject.subjectName}')">
                                <i class="fas fa-trash me-2"></i>Delete Subject
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </c:if>

    <c:if test="${empty subject}">
        <div class="row">
            <div class="col-12">
                <div class="card border-0 shadow-sm">
                    <div class="card-body text-center py-5">
                        <i class="fas fa-exclamation-triangle fa-3x text-warning mb-3"></i>
                        <h3>Subject Not Found</h3>
                        <p class="text-muted">The requested subject could not be found.</p>
                        <a href="${pageContext.request.contextPath}/admin/subjects" class="btn btn-primary">
                            Back to Subjects
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </c:if>
</div>

<!-- Delete Confirmation Modal -->
<div class="modal fade" id="deleteModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title text-danger">
                    <i class="fas fa-exclamation-triangle me-2"></i>Confirm Delete
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <p>Are you sure you want to delete subject <strong id="subjectName"></strong>?</p>
                <p class="text-muted">This action will remove the subject and all associated grades. This cannot be undone.</p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                <form method="post" style="display: inline;" id="deleteForm">
                    <input type="hidden" name="id" id="subjectIdToDelete">
                    <button type="submit" class="btn btn-danger">
                        <i class="fas fa-trash me-1"></i>Delete Subject
                    </button>
                </form>
            </div>
        </div>
    </div>
</div>

<style>
    .subject-icon {
        opacity: 0.7;
    }
</style>

<script>
function confirmDelete(subjectId, subjectName) {
    document.getElementById('subjectName').textContent = subjectName;
    document.getElementById('subjectIdToDelete').value = subjectId;
    document.getElementById('deleteForm').action = '${pageContext.request.contextPath}/admin/subject/delete';

    const modal = new bootstrap.Modal(document.getElementById('deleteModal'));
    modal.show();
}
</script>

<jsp:include page="/common/footer.jsp"/>

