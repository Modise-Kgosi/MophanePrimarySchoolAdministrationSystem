<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Children - Mophane Primary School</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <jsp:include page="/common/header.jsp"/>

    <div class="container-fluid py-4">
        <!-- Breadcrumb -->
        <div class="row mb-4">
            <div class="col-12">
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb">
                        <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/parent/dashboard">Dashboard</a></li>
                        <li class="breadcrumb-item active">My Children</li>
                    </ol>
                </nav>
            </div>
        </div>

        <!-- Page Header -->
        <div class="row mb-4">
            <div class="col-12">
                <div class="card bg-primary text-white">
                    <div class="card-body">
                        <h2><i class="fas fa-children me-2"></i>My Children</h2>
                        <p class="mb-0">View and manage your children's information</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- Children List -->
        <div class="row">
            <c:choose>
                <c:when test="${not empty myChildren}">
                    <c:forEach var="child" items="${myChildren}">
                        <div class="col-lg-6 mb-4">
                            <div class="card h-100 shadow-sm">
                                <div class="card-body">
                                    <div class="d-flex align-items-center mb-3">
                                        <div class="avatar bg-primary text-white rounded-circle me-3" style="width: 60px; height: 60px; display: flex; align-items: center; justify-content: center; font-size: 1.5rem;">
                                            ${child.firstName.substring(0,1)}${child.lastName.substring(0,1)}
                                        </div>
                                        <div>
                                            <h4 class="mb-1">${child.firstName} ${child.lastName}</h4>
                                            <p class="text-muted mb-0">
                                                <i class="fas fa-venus-mars me-1"></i>
                                                ${child.gender == 'M' ? 'Male' : 'Female'}
                                            </p>
                                        </div>
                                    </div>

                                    <hr>

                                    <div class="row g-3">
                                        <div class="col-6">
                                            <small class="text-muted">Student ID</small>
                                            <p class="mb-0 fw-semibold">${child.studentId}</p>
                                        </div>
                                        <div class="col-6">
                                            <small class="text-muted">Date of Birth</small>
                                            <p class="mb-0 fw-semibold">
                                                <c:if test="${not empty child.dateOfBirth}">
                                                    <fmt:formatDate value="${child.dateOfBirth}" pattern="MMM dd, yyyy"/>
                                                </c:if>
                                                <c:if test="${empty child.dateOfBirth}">N/A</c:if>
                                            </p>
                                        </div>
                                        <div class="col-6">
                                            <small class="text-muted">Class</small>
                                            <p class="mb-0">
                                                <c:choose>
                                                    <c:when test="${child.classId > 0}">
                                                        <span class="badge bg-info">Class ${child.classId}</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge bg-secondary">No Class Assigned</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </p>
                                        </div>
                                        <div class="col-6">
                                            <small class="text-muted">Status</small>
                                            <p class="mb-0">
                                                <c:choose>
                                                    <c:when test="${child.active}">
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
                                            </p>
                                        </div>
                                    </div>

                                    <hr>

                                    <div class="d-grid gap-2">
                                        <a href="${pageContext.request.contextPath}/parent/student-progress?studentId=${child.studentId}"
                                           class="btn btn-primary">
                                            <i class="fas fa-chart-line me-2"></i>View Academic Progress
                                        </a>
                                        <a href="${pageContext.request.contextPath}/parent/grades?studentId=${child.studentId}"
                                           class="btn btn-outline-primary">
                                            <i class="fas fa-star me-2"></i>View Grades
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <div class="col-12">
                        <div class="card">
                            <div class="card-body text-center py-5">
                                <i class="fas fa-child fa-4x text-muted mb-3"></i>
                                <h4 class="text-muted">No Children Found</h4>
                                <p class="text-muted">No students are currently linked to your account.</p>
                                <p class="text-muted">Please contact the school administrator to link your children to your account.</p>
                            </div>
                        </div>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <jsp:include page="/common/footer.jsp"/>
</body>
</html>

