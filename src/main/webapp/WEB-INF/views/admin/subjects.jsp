<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="title" value="Subjects Management" scope="request"/>
<jsp:include page="/common/header.jsp">
    <jsp:param name="title" value="Subjects Management"/>
</jsp:include>

<div class="container-fluid py-4">
    <div class="row">
        <!-- Breadcrumb -->
        <div class="col-12 mb-4">
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a></li>
                    <li class="breadcrumb-item active">Subjects</li>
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
                        <i class="fas fa-book me-2"></i>Subjects Management
                    </h2>
                    <p class="text-muted mb-0">Manage curriculum subjects and academic programs</p>
                </div>
                <a href="${pageContext.request.contextPath}/admin/subject/add" class="btn btn-primary">
                    <i class="fas fa-plus me-2"></i>Add New Subject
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
                        <i class="fas fa-book"></i>
                    </div>
                    <h4 class="fw-bold">
                        <c:out value="${subjects != null ? subjects.size() : 0}"/>
                    </h4>
                    <p class="text-muted mb-0">Total Subjects</p>
                </div>
            </div>
        </div>
        <div class="col-xl-3 col-md-6 mb-3">
            <div class="card border-0 shadow-sm">
                <div class="card-body text-center">
                    <div class="stat-icon bg-success text-white mb-3">
                        <i class="fas fa-star"></i>
                    </div>
                    <h4 class="fw-bold">
                        <c:set var="coreCount" value="0"/>
                        <c:forEach var="subject" items="${subjects}">
                            <c:if test="${subject.credits >= 2}">
                                <c:set var="coreCount" value="${coreCount + 1}"/>
                            </c:if>
                        </c:forEach>
                        <c:out value="${coreCount}"/>
                    </h4>
                    <p class="text-muted mb-0">Core Subjects</p>
                </div>
            </div>
        </div>
        <div class="col-xl-3 col-md-6 mb-3">
            <div class="card border-0 shadow-sm">
                <div class="card-body text-center">
                    <div class="stat-icon bg-info text-white mb-3">
                        <i class="fas fa-graduation-cap"></i>
                    </div>
                    <h4 class="fw-bold">7</h4>
                    <p class="text-muted mb-0">Grade Levels</p>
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
                        <c:set var="activeSubjects" value="0"/>
                        <c:forEach var="subject" items="${subjects}">
                            <c:if test="${subject.active}">
                                <c:set var="activeSubjects" value="${activeSubjects + 1}"/>
                            </c:if>
                        </c:forEach>
                        <c:out value="${activeSubjects}"/>
                    </h4>
                    <p class="text-muted mb-0">Active Subjects</p>
                </div>
            </div>
        </div>
    </div>

    <!-- Subjects Grid -->
    <div class="row">
        <div class="col-12">
            <div class="card shadow-sm">
                <div class="card-header bg-white">
                    <div class="d-flex justify-content-between align-items-center">
                        <h5 class="card-title mb-0">
                            <i class="fas fa-list me-2"></i>All Subjects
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
                                <input type="text" name="search" class="form-control form-control-sm me-2"
                                       placeholder="Search subjects..." value="${param.search}">
                                <button type="submit" class="btn btn-outline-primary btn-sm">
                                    <i class="fas fa-search"></i>
                                </button>
                            </form>
                        </div>
                    </div>
                </div>
                <div class="card-body">
                    <c:choose>
                        <c:when test="${not empty subjects}">
                            <div class="row">
                                <c:forEach var="subject" items="${subjects}" varStatus="status">
                                    <div class="col-xl-4 col-lg-6 mb-4">
                                        <div class="card subject-card h-100 border">
                                            <div class="card-header bg-light">
                                                <div class="d-flex justify-content-between align-items-center">
                                                    <h6 class="card-title mb-0 fw-bold">
                                                        <c:out value="${subject.subjectName}"/>
                                                    </h6>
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
                                                </div>
                                            </div>
                                            <div class="card-body">
                                                <div class="text-center mb-3">
                                                    <div class="subject-icon mb-3">
                                                        <c:choose>
                                                            <c:when test="${subject.subjectName.toLowerCase().contains('math')}">
                                                                <i class="fas fa-calculator fa-3x text-primary"></i>
                                                            </c:when>
                                                            <c:when test="${subject.subjectName.toLowerCase().contains('english')}">
                                                                <i class="fas fa-book-open fa-3x text-success"></i>
                                                            </c:when>
                                                            <c:when test="${subject.subjectName.toLowerCase().contains('science')}">
                                                                <i class="fas fa-flask fa-3x text-info"></i>
                                                            </c:when>
                                                            <c:when test="${subject.subjectName.toLowerCase().contains('social')}">
                                                                <i class="fas fa-globe fa-3x text-warning"></i>
                                                            </c:when>
                                                            <c:when test="${subject.subjectName.toLowerCase().contains('physical')}">
                                                                <i class="fas fa-running fa-3x text-danger"></i>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <i class="fas fa-book fa-3x text-secondary"></i>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </div>

                                                    <div class="mb-3">
                                                        <span class="badge bg-primary fs-6">
                                                            <c:out value="${subject.subjectCode}"/>
                                                        </span>
                                                    </div>

                                                    <c:if test="${not empty subject.description}">
                                                        <p class="text-muted small">
                                                            <c:out value="${subject.description}"/>
                                                        </p>
                                                    </c:if>
                                                </div>

                                                <!-- Subject Details -->
                                                <div class="row text-center mb-3">
                                                    <div class="col-6">
                                                        <div class="border-end">
                                                            <h5 class="fw-bold text-success mb-1">
                                                                <c:out value="${subject.credits}"/>
                                                            </h5>
                                                            <small class="text-muted">Credits</small>
                                                        </div>
                                                    </div>
                                                    <div class="col-6">
                                                        <h6 class="fw-bold text-info mb-1">
                                                            <c:choose>
                                                                <c:when test="${not empty subject.grade}">
                                                                    <c:out value="${subject.grade}"/>
                                                                </c:when>
                                                                <c:otherwise>All Grades</c:otherwise>
                                                            </c:choose>
                                                        </h6>
                                                        <small class="text-muted">Grade Level</small>
                                                    </div>
                                                </div>

                                                <!-- Subject Type Badge -->
                                                <div class="text-center mb-3">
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
                                                </div>
                                            </div>
                                            <div class="card-footer bg-light">
                                                <div class="d-flex justify-content-between">
                                                    <div class="btn-group btn-group-sm" role="group">
                                                        <a href="${pageContext.request.contextPath}/admin/subject/view?id=${subject.subjectId}"
                                                           class="btn btn-outline-primary">
                                                            <i class="fas fa-eye"></i>
                                                        </a>
                                                        <a href="${pageContext.request.contextPath}/admin/subject/edit?id=${subject.subjectId}"
                                                           class="btn btn-outline-secondary">
                                                            <i class="fas fa-edit"></i>
                                                        </a>
                                                        <button type="button" class="btn btn-outline-danger"
                                                                onclick="confirmDelete(${subject.subjectId}, '${subject.subjectName}')">
                                                            <i class="fas fa-trash"></i>
                                                        </button>
                                                    </div>
                                                    <a href="${pageContext.request.contextPath}/admin/grades?subjectId=${subject.subjectId}"
                                                       class="btn btn-sm btn-primary">
                                                        View Grades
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
                                <i class="fas fa-book fa-3x text-muted mb-3"></i>
                                <h5 class="text-muted">No Subjects Found</h5>
                                <p class="text-muted">Start by creating curriculum subjects for your school.</p>
                                <a href="${pageContext.request.contextPath}/admin/subject/add" class="btn btn-primary">
                                    <i class="fas fa-plus me-2"></i>Add First Subject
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
                <p>Are you sure you want to delete subject <strong id="subjectName"></strong>?</p>
                <p class="text-muted">This action will remove the subject and all associated grades. This cannot be undone.</p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                <form method="post" style="display: inline;" id="deleteForm">
                    <input type="hidden" name="id" id="subjectIdToDelete">
                    <button type="submit" class="btn btn-danger">Delete Subject</button>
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

    .subject-card {
        transition: all 0.3s ease;
        border: 1px solid #dee2e6;
    }

    .subject-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 8px 25px rgba(0,0,0,0.1);
        border-color: #007bff;
    }

    .subject-icon {
        opacity: 0.8;
    }
</style>

<script>
function confirmDelete(subjectId, subjectName) {
    console.log('Delete subject - ID:', subjectId, 'Name:', subjectName);

    var subjectNameField = document.getElementById('subjectName');
    var subjectIdField = document.getElementById('subjectIdToDelete');
    var deleteForm = document.getElementById('deleteForm');

    if (subjectNameField) {
        subjectNameField.textContent = subjectName;
    }

    if (subjectIdField && subjectId) {
        subjectIdField.value = subjectId;
        console.log('Set subject ID field to:', subjectIdField.value);
    } else {
        console.error('Error: subjectIdToDelete field or subjectId not found');
        alert('Error: Unable to delete subject. Please refresh and try again.');
        return;
    }

    if (deleteForm) {
        deleteForm.action = '${pageContext.request.contextPath}/admin/subject/delete';
        console.log('Form action set to:', deleteForm.action);
    }

    const modal = new bootstrap.Modal(document.getElementById('deleteModal'));
    modal.show();
}

// Add form validation before submit
document.addEventListener('DOMContentLoaded', function() {
    var deleteForm = document.getElementById('deleteForm');
    if (deleteForm) {
        deleteForm.addEventListener('submit', function(e) {
            var idValue = document.getElementById('subjectIdToDelete').value;
            console.log('Form submitting with subject ID:', idValue);

            if (!idValue || idValue.trim() === '') {
                e.preventDefault();
                alert('Error: Subject ID is missing. Please try again.');
                console.error('Form submission blocked - no subject ID');
                return false;
            }
        });
    }
});
</script>

<jsp:include page="/common/footer.jsp"/>
