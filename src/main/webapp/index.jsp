<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="title" value="Welcome" scope="request"/>
<jsp:include page="/common/header.jsp">
    <jsp:param name="title" value="Welcome"/>
</jsp:include>

<div class="container-fluid">
    <!-- Hero Section -->
    <div class="row min-vh-100 align-items-centegr" style="background: linear-gradient(135deg, var(--primary-blue) 0%, var(--light-blue) 100%);">
        <div class="col-12">
            <div class="container">
                <div class="row align-items-center">
                    <div class="col-lg-6 text-white">
                        <h1 class="display-4 fw-bold mb-4">
                            Welcome to Mophane Primary School
                        </h1>
                        <p class="lead mb-4">
                            Excellence in Education Since 1995. Nurturing young minds for a bright future
                            through innovative learning and dedicated teaching.
                        </p>
                        <div class="d-flex gap-3 flex-wrap">
                            <c:choose>
                                <c:when test="${sessionScope.user != null}">
                                    <a href="dashboard" class="btn btn-light btn-lg">
                                        <i class="fas fa-tachometer-alt"></i> Go to Dashboard
                                    </a>
                                </c:when>
                                <c:otherwise>
                                    <a href="login" class="btn btn-light btn-lg">
                                        <i class="fas fa-sign-in-alt"></i> Login
                                    </a>
                                    <a href="register" class="btn btn-outline-light btn-lg">
                                        <i class="fas fa-user-plus"></i> Register as Parent
                                    </a>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                    <div class="col-lg-6 text-center">
                        <img src="<c:url value='/assets/images/MophaneLogo.png'/>"
                             alt="Mophane Primary School Logo"
                             class="img-fluid"
                             style="max-width: 300px; filter: drop-shadow(0 10px 30px rgba(0,0,0,0.3));">
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Features Section -->
    <div class="py-5 bg-light">
        <div class="container">
            <div class="row">
                <div class="col-12 text-center mb-5">
                    <h2 class="display-5 fw-bold text-primary-custom">Our School Management System</h2>
                    <p class="lead text-muted">Modern technology for better education management</p>
                </div>
            </div>
            <div class="row">
                <div class="col-lg-4 col-md-6 mb-4">
                    <div class="card h-100 shadow-sm">
                        <div class="card-body text-center">
                            <div class="text-primary-custom mb-3">
                                <i class="fas fa-users fa-3x"></i>
                            </div>
                            <h5 class="card-title">Student Management</h5>
                            <p class="card-text">
                                Comprehensive student records, enrollment management, and academic tracking
                                for all students.
                            </p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6 mb-4">
                    <div class="card h-100 shadow-sm">
                        <div class="card-body text-center">
                            <div class="text-primary-custom mb-3">
                                <i class="fas fa-chart-line fa-3x"></i>
                            </div>
                            <h5 class="card-title">Grade Tracking</h5>
                            <p class="card-text">
                                Real-time grade updates, progress reports, and academic performance
                                analytics for students and parents.
                            </p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6 mb-4">
                    <div class="card h-100 shadow-sm">
                        <div class="card-body text-center">
                            <div class="text-primary-custom mb-3">
                                <i class="fas fa-user-friends fa-3x"></i>
                            </div>
                            <h5 class="card-title">Parent Portal</h5>
                            <p class="card-text">
                                Secure parent access to monitor their children's academic progress,
                                attendance, and school communications.
                            </p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6 mb-4">
                    <div class="card h-100 shadow-sm">
                        <div class="card-body text-center">
                            <div class="text-primary-custom mb-3">
                                <i class="fas fa-chalkboard-teacher fa-3x"></i>
                            </div>
                            <h5 class="card-title">Teacher Tools</h5>
                            <p class="card-text">
                                Powerful tools for teachers to manage classes, input grades,
                                and communicate with students and parents.
                            </p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6 mb-4">
                    <div class="card h-100 shadow-sm">
                        <div class="card-body text-center">
                            <div class="text-primary-custom mb-3">
                                <i class="fas fa-calendar-alt fa-3x"></i>
                            </div>
                            <h5 class="card-title">Attendance Tracking</h5>
                            <p class="card-text">
                                Digital attendance management with automated reporting and
                                notification systems for parents.
                            </p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6 mb-4">
                    <div class="card h-100 shadow-sm">
                        <div class="card-body text-center">
                            <div class="text-primary-custom mb-3">
                                <i class="fas fa-file-alt fa-3x"></i>
                            </div>
                            <h5 class="card-title">Reports & Analytics</h5>
                            <p class="card-text">
                                Comprehensive reporting system with detailed analytics for
                                administrators, teachers, and parents.
                            </p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Call to Action -->
    <div class="py-5 bg-primary-custom text-white">
        <div class="container text-center">
            <div class="row">
                <div class="col-lg-8 mx-auto">
                    <h2 class="display-6 fw-bold mb-4">Ready to Get Started?</h2>
                    <p class="lead mb-4">
                        Join our school community and experience modern education management.
                    </p>
                    <c:choose>
                        <c:when test="${sessionScope.user != null}">
                            <a href="dashboard" class="btn btn-light btn-lg">
                                <i class="fas fa-tachometer-alt"></i> Access Dashboard
                            </a>
                        </c:when>
                        <c:otherwise>
                            <div class="d-flex gap-3 justify-content-center flex-wrap">
                                <a href="register" class="btn btn-light btn-lg">
                                    <i class="fas fa-user-plus"></i> Register as Parent
                                </a>
                                <a href="login" class="btn btn-outline-light btn-lg">
                                    <i class="fas fa-sign-in-alt"></i> Staff Login
                                </a>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="/common/footer.jsp"/>

