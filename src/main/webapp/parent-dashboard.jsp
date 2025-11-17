<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="title" value="Parent Dashboard" scope="request"/>
<jsp:include page="/common/header.jsp">
    <jsp:param name="title" value="Parent Dashboard"/>
</jsp:include>

<div class="container-fluid py-4">
    <!-- Welcome Section -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="card gradient-bg text-white shadow-lg">
                <div class="card-body">
                    <div class="d-flex align-items-center">
                        <div class="flex-grow-1">
                            <h2 class="mb-1 fw-bold">
                                <i class="fas fa-home me-2"></i>
                                Welcome, <c:choose><c:when test="${not empty parent}">${parent.firstName} ${parent.lastName}</c:when><c:otherwise>${sessionScope.user.username}</c:otherwise></c:choose>!
                            </h2>
                            <p class="mb-0 opacity-75">
                                <i class="fas fa-user-friends me-1"></i> Parent Portal |
                                <i class="fas fa-calendar me-1"></i> <fmt:formatDate value="<%=new java.util.Date()%>" pattern="EEEE, MMMM dd, yyyy"/>
                            </p>
                        </div>
                        <div>
                            <img src="${pageContext.request.contextPath}/assets/images/MophaneLogo.png"
                                 alt="Mophane Primary School" class="dashboard-logo">
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Quick Stats Cards -->
    <div class="row mb-4">
        <div class="col-lg-6 col-md-6 mb-3">
            <div class="card dashboard-card h-100 border-0 shadow-sm">
                <div class="card-body text-center">
                    <div class="stat-icon children-bg mb-3">
                        <i class="fas fa-child"></i>
                    </div>
                    <h3 class="card-title fw-bold text-primary">
                        <c:out value="${totalChildren}" default="0"/>
                    </h3>
                    <p class="card-text text-muted mb-3">My Children</p>
                    <a href="${pageContext.request.contextPath}/parent/children"
                       class="btn btn-sm btn-outline-primary">
                        <i class="fas fa-eye me-1"></i>View Children
                    </a>
                </div>
            </div>
        </div>

        <div class="col-lg-6 col-md-6 mb-3">
            <div class="card dashboard-card h-100 border-0 shadow-sm">
                <div class="card-body text-center">
                    <div class="stat-icon grades-bg mb-3">
                        <i class="fas fa-star"></i>
                    </div>
                    <h3 class="card-title fw-bold text-success">
                        <c:out value="${averageGrade}" default="N/A"/>
                    </h3>
                    <p class="card-text text-muted mb-3">Average Grade</p>
                    <a href="${pageContext.request.contextPath}/parent/grades"
                       class="btn btn-sm btn-outline-success">
                        <i class="fas fa-eye me-1"></i>View Grades
                    </a>
                </div>
            </div>
        </div>
    </div>

    <!-- My Children Section -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="card shadow-sm">
                <div class="card-header bg-light">
                    <h5 class="mb-0">
                        <i class="fas fa-users me-2"></i> My Children
                    </h5>
                </div>
                <div class="card-body">
                    <c:choose>
                        <c:when test="${empty myChildren}">
                            <!-- No children registered yet -->
                            <div class="text-center py-5">
                                <div class="text-muted mb-3">
                                    <i class="fas fa-user-plus fa-3x"></i>
                                </div>
                                <h5 class="text-muted mb-3">No Children Registered</h5>
                                <p class="text-muted mb-3">
                                    You haven't registered any children yet. Please contact the school administration
                                    to add your children to the system.
                                </p>
                                <div class="row justify-content-center">
                                    <div class="col-md-6">
                                        <div class="card bg-light contact-card shadow-sm">
                                            <div class="card-body">
                                                <h6 class="card-title text-center mb-3">
                                                    <i class="fas fa-phone text-primary me-2"></i> Contact Information
                                                </h6>
                                                <div class="text-center">
                                                    <p class="card-text mb-2">
                                                        <i class="fas fa-map-marker-alt text-danger me-2"></i>
                                                        <span class="fw-semibold">Mophane Village, Botswana</span>
                                                    </p>
                                                    <p class="card-text mb-2">
                                                        <i class="fas fa-phone text-success me-2"></i>
                                                        <span class="fw-semibold">+267 XXX XXXX</span>
                                                    </p>
                                                    <p class="card-text mb-0">
                                                        <i class="fas fa-envelope text-info me-2"></i>
                                                        <span class="fw-semibold">info@mophaneschool.bw</span>
                                                    </p>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <!-- Children list -->
                            <div class="row">
                                <c:forEach var="child" items="${myChildren}">
                                    <div class="col-md-6 col-lg-4 mb-3">
                                        <div class="card dashboard-card h-100">
                                            <div class="card-body">
                                                <div class="text-center mb-3">
                                                    <div class="bg-primary rounded-circle d-inline-flex align-items-center justify-content-center text-white child-avatar"
                                                         style="width: 60px; height: 60px; font-size: 1.5rem; font-weight: bold;">
                                                        ${child.firstName.substring(0,1)}${child.lastName.substring(0,1)}
                                                    </div>
                                                </div>
                                                <h5 class="card-title text-center">${child.firstName} ${child.lastName}</h5>
                                                <p class="card-text text-center text-muted">
                                                    Student ID: ${child.studentId}
                                                    <c:if test="${child.classId > 0}">
                                                        <br>Class: ${child.classId}
                                                    </c:if>
                                                </p>
                                                <div class="d-grid gap-2">
                                                    <a href="${pageContext.request.contextPath}/parent/student-progress?studentId=${child.studentId}"
                                                       class="btn btn-primary btn-sm">
                                                        <i class="fas fa-chart-line me-1"></i> View Progress
                                                    </a>
                                                    <a href="${pageContext.request.contextPath}/parent/grades?studentId=${child.studentId}"
                                                       class="btn btn-outline-primary btn-sm">
                                                        <i class="fas fa-star me-1"></i> View Grades
                                                    </a>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Custom Styles for Dashboard -->
<style>
    .gradient-bg {
        background: linear-gradient(135deg, var(--primary-blue) 0%, var(--secondary-blue) 100%);
    }

    .dashboard-logo {
        height: 60px;
        width: auto;
        filter: brightness(1.2);
    }

    .dashboard-card {
        transition: all 0.3s ease;
        border-radius: 12px;
    }

    .dashboard-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 10px 30px rgba(0,0,0,0.15) !important;
    }

    .stat-icon {
        width: 70px;
        height: 70px;
        display: flex;
        align-items: center;
        justify-content: center;
        border-radius: 50%;
        margin: 0 auto;
        font-size: 24px;
        color: white;
    }

    .children-bg {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    }

    .grades-bg {
        background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
    }


    /* Parent-specific styles */
    .contact-card {
        transition: all 0.3s ease;
    }

    .contact-card:hover {
        transform: translateY(-2px);
        box-shadow: 0 5px 20px rgba(0,0,0,0.1);
    }

    .child-avatar {
        transition: all 0.3s ease;
    }

    .child-avatar:hover {
        transform: scale(1.1);
    }

    /* Responsive adjustments for parent dashboard */
    @media (max-width: 768px) {
        .dashboard-logo {
            height: 40px;
        }

        .stat-icon {
            width: 50px;
            height: 50px;
            font-size: 18px;
        }

        h2.fw-bold {
            font-size: 1.5rem;
        }
    }
</style>

<jsp:include page="/common/footer.jsp"/>
