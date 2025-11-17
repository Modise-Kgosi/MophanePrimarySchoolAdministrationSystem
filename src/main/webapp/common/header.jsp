<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${param.title} - Mophane Primary School</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome for icons -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <!-- Custom CSS for Mophane School Theme -->
    <style>
        :root {
            --primary-blue: #1e3c72;
            --secondary-blue: #2a5298;
            --light-blue: #e8f2ff;
            --white: #FFFFFF;
            --dark-gray: #2c3e50;
            --light-gray: #f8fafc;
            --accent-blue: #3b82f6;
            --success: #10b981;
            --warning: #f59e0b;
            --danger: #ef4444;
            --muted: #64748b;
        }

        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
            background-color: var(--light-gray);
            color: var(--dark-gray);
            line-height: 1.6;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }

        main {
            flex: 1 0 auto;
        }

        footer {
            flex-shrink: 0;
        }

        /* Navigation Styles */
        .navbar {
            background: linear-gradient(135deg, var(--primary-blue) 0%, var(--secondary-blue) 100%) !important;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
            padding: 0.5rem 0;
        }

        .navbar-brand {
            font-weight: 700;
            color: var(--white) !important;
            font-size: 1.5rem;
            display: flex;
            align-items: center;
        }

        .navbar-brand img {
            height: 45px;
            width: auto;
            margin-right: 12px;
        }

        .navbar-nav .nav-link {
            color: rgba(255,255,255,0.9) !important;
            font-weight: 500;
            padding: 0.5rem 1rem !important;
            border-radius: 6px;
            margin: 0 2px;
            transition: all 0.3s ease;
        }

        .navbar-nav .nav-link:hover,
        .navbar-nav .nav-link.active {
            color: var(--white) !important;
            background-color: rgba(255,255,255,0.15);
            transform: translateY(-1px);
        }

        .dropdown-menu {
            border: none;
            box-shadow: 0 10px 40px rgba(0,0,0,0.1);
            border-radius: 8px;
        }

        .dropdown-item {
            padding: 0.7rem 1.5rem;
            font-weight: 500;
            transition: all 0.2s ease;
        }

        .dropdown-item:hover {
            background-color: var(--light-blue);
            color: var(--primary-blue);
        }

        /* Button Styles */
        .btn-primary {
            background: linear-gradient(135deg, var(--primary-blue) 0%, var(--secondary-blue) 100%);
            border: none;
            border-radius: 8px;
            font-weight: 600;
            padding: 0.6rem 1.5rem;
            transition: all 0.3s ease;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(30, 60, 114, 0.3);
        }

        .btn-outline-primary {
            border-color: var(--primary-blue);
            color: var(--primary-blue);
            font-weight: 600;
            border-radius: 8px;
        }

        .btn-outline-primary:hover {
            background-color: var(--primary-blue);
            border-color: var(--primary-blue);
            transform: translateY(-2px);
        }

        /* Card Styles */
        .card {
            border: none;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
            transition: all 0.3s ease;
        }

        .card:hover {
            box-shadow: 0 8px 30px rgba(0,0,0,0.12);
            transform: translateY(-2px);
        }

        .card-header {
            border-bottom: 1px solid rgba(0,0,0,0.05);
            border-radius: 12px 12px 0 0 !important;
        }

        /* Custom Classes */
        .text-primary { color: var(--primary-blue) !important; }
        .bg-primary { background: linear-gradient(135deg, var(--primary-blue) 0%, var(--secondary-blue) 100%) !important; }

        .text-success { color: var(--success) !important; }
        .text-warning { color: var(--warning) !important; }
        .text-danger { color: var(--danger) !important; }
        .text-muted { color: var(--muted) !important; }

        /* Alert Styles */
        .alert {
            border: none;
            border-radius: 8px;
            font-weight: 500;
        }

        .alert-success {
            background-color: #dcfdf7;
            color: #065f46;
            border-left: 4px solid var(--success);
        }

        .alert-danger {
            background-color: #fef2f2;
            color: #991b1b;
            border-left: 4px solid var(--danger);
        }

        .alert-warning {
            background-color: #fffbeb;
            color: #92400e;
            border-left: 4px solid var(--warning);
        }

        .alert-info {
            background-color: var(--light-blue);
            color: var(--primary-blue);
            border-left: 4px solid var(--primary-blue);
        }

        /* Form Styles */
        .form-control, .form-select {
            border-radius: 8px;
            border: 2px solid #e2e8f0;
            padding: 0.75rem 1rem;
            transition: all 0.3s ease;
        }

        .form-control:focus, .form-select:focus {
            border-color: var(--primary-blue);
            box-shadow: 0 0 0 3px rgba(30, 60, 114, 0.1);
        }

        /* Utilities */
        .shadow-sm { box-shadow: 0 2px 8px rgba(0,0,0,0.05) !important; }
        .shadow { box-shadow: 0 4px 15px rgba(0,0,0,0.08) !important; }
        .shadow-lg { box-shadow: 0 10px 40px rgba(0,0,0,0.1) !important; }

        .rounded-lg { border-radius: 12px !important; }
        .rounded-xl { border-radius: 16px !important; }

        /* Badge Styles */
        .badge {
            font-weight: 600;
            padding: 0.5rem 0.75rem;
            border-radius: 6px;
        }

        .bg-success-subtle { background-color: #dcfdf7 !important; color: var(--success) !important; }
        .bg-warning-subtle { background-color: #fffbeb !important; color: var(--warning) !important; }
        .bg-danger-subtle { background-color: #fef2f2 !important; color: var(--danger) !important; }
        .bg-info-subtle { background-color: var(--light-blue) !important; color: var(--primary-blue) !important; }

        /* Animation */
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .fade-in-up {
            animation: fadeInUp 0.5s ease-out;
        }
    </style>
</head>
<body>

<script>
    // Prevent back button access to protected pages after logout
    (function() {
        // Check if this is a protected page (has user session check)
        var isProtectedPage = window.location.pathname.includes('/admin/') ||
                             window.location.pathname.includes('/teacher/') ||
                             window.location.pathname.includes('/parent/') ||
                             window.location.pathname.includes('dashboard');

        if (isProtectedPage) {
            // Prevent page from being cached
            window.onpageshow = function(event) {
                if (event.persisted) {
                    // Page was loaded from cache (back button)
                    // Force a reload to check session
                    window.location.reload();
                }
            };

            // Also handle browser back/forward button
            window.onload = function() {
                // Push a state to prevent back button
                if (typeof(history.pushState) != "undefined") {
                    var obj = { Title: document.title, Url: window.location.href };
                    history.pushState(obj, obj.Title, obj.Url);
                }
            };
        }
    })();
</script>

<!-- Navigation -->
<nav class="navbar navbar-expand-lg sticky-top">
    <div class="container">
        <!-- Brand -->
        <a class="navbar-brand" href="${pageContext.request.contextPath}/">
            <img src="${pageContext.request.contextPath}/assets/images/MophaneLogo.png"
                 alt="Mophane Primary School Logo">
            <span>Mophane Primary School</span>
        </a>

        <!-- Mobile toggle button -->
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
                data-bs-target="#navbarNav" style="border: none;">
            <i class="fas fa-bars text-white"></i>
        </button>

        <!-- Navigation items -->
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto">
                <c:if test="${not empty sessionScope.user}">
                    <c:choose>
                        <c:when test="${sessionScope.user.role == 'ADMIN'}">
                            <li class="nav-item">
                                <a class="nav-link" href="${pageContext.request.contextPath}/admin/dashboard">
                                    <i class="fas fa-tachometer-alt me-1"></i>Dashboard
                                </a>
                            </li>
                            <li class="nav-item dropdown">
                                <a class="nav-link dropdown-toggle" href="#" id="studentsDropdown"
                                   role="button" data-bs-toggle="dropdown">
                                    <i class="fas fa-user-graduate me-1"></i>Students
                                </a>
                                <ul class="dropdown-menu">
                                    <li><a class="dropdown-item" href="${pageContext.request.contextPath}/admin/students">
                                        <i class="fas fa-list me-2"></i>View All Students</a></li>
                                    <li><a class="dropdown-item" href="${pageContext.request.contextPath}/admin/student/add">
                                        <i class="fas fa-plus me-2"></i>Add New Student</a></li>
                                </ul>
                            </li>
                            <li class="nav-item dropdown">
                                <a class="nav-link dropdown-toggle" href="#" id="teachersDropdown"
                                   role="button" data-bs-toggle="dropdown">
                                    <i class="fas fa-chalkboard-teacher me-1"></i>Teachers
                                </a>
                                <ul class="dropdown-menu">
                                    <li><a class="dropdown-item" href="${pageContext.request.contextPath}/admin/teachers">
                                        <i class="fas fa-list me-2"></i>View All Teachers</a></li>
                                    <li><a class="dropdown-item" href="${pageContext.request.contextPath}/admin/teacher/add">
                                        <i class="fas fa-plus me-2"></i>Add New Teacher</a></li>
                                </ul>
                            </li>
                            <li class="nav-item dropdown">
                                <a class="nav-link dropdown-toggle" href="#" id="academicDropdown"
                                   role="button" data-bs-toggle="dropdown">
                                    <i class="fas fa-graduation-cap me-1"></i>Academic
                                </a>
                                <ul class="dropdown-menu">
                                    <li><a class="dropdown-item" href="${pageContext.request.contextPath}/admin/classes">
                                        <i class="fas fa-door-open me-2"></i>Classes</a></li>
                                    <li><a class="dropdown-item" href="${pageContext.request.contextPath}/admin/subjects">
                                        <i class="fas fa-book me-2"></i>Subjects</a></li>
                                    <li><a class="dropdown-item" href="${pageContext.request.contextPath}/admin/grades">
                                        <i class="fas fa-chart-line me-2"></i>Grades</a></li>
                                </ul>
                            </li>
                        </c:when>
                        <c:when test="${sessionScope.user.role == 'TEACHER'}">
                            <li class="nav-item">
                                <a class="nav-link" href="${pageContext.request.contextPath}/teacher/dashboard">
                                    <i class="fas fa-tachometer-alt me-1"></i>Dashboard
                                </a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link" href="${pageContext.request.contextPath}/teacher/classes">
                                    <i class="fas fa-door-open me-1"></i>My Classes
                                </a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link" href="${pageContext.request.contextPath}/teacher/students">
                                    <i class="fas fa-users me-1"></i>Students
                                </a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link" href="${pageContext.request.contextPath}/teacher/grades">
                                    <i class="fas fa-chart-line me-1"></i>Grades
                                </a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link" href="${pageContext.request.contextPath}/teacher/reports">
                                    <i class="fas fa-file-alt me-1"></i>Reports
                                </a>
                            </li>
                        </c:when>
                        <c:when test="${sessionScope.user.role == 'PARENT'}">
                            <li class="nav-item">
                                <a class="nav-link" href="${pageContext.request.contextPath}/parent/dashboard">
                                    <i class="fas fa-tachometer-alt me-1"></i>Dashboard
                                </a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link" href="${pageContext.request.contextPath}/parent/children">
                                    <i class="fas fa-child me-1"></i>My Children
                                </a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link" href="${pageContext.request.contextPath}/parent/student-progress">
                                    <i class="fas fa-chart-line me-1"></i>Progress
                                </a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link" href="${pageContext.request.contextPath}/parent/grades">
                                    <i class="fas fa-star me-1"></i>Grades
                                </a>
                            </li>
                        </c:when>
                    </c:choose>
                </c:if>
            </ul>

            <!-- User menu -->
            <ul class="navbar-nav">
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle d-flex align-items-center" href="#" id="userDropdown"
                               role="button" data-bs-toggle="dropdown" aria-expanded="false">
                                <i class="fas fa-user-circle me-2"></i>
                                <span><c:out value="${sessionScope.user.username}"/></span>
                            </a>
                            <ul class="dropdown-menu dropdown-menu-end" aria-labelledby="userDropdown">
                                <li><h6 class="dropdown-header">
                                    <i class="fas fa-id-badge me-2"></i>
                                    Role: <c:out value="${sessionScope.user.role}"/>
                                </h6></li>
                                <li><hr class="dropdown-divider"></li>
                                <li><a class="dropdown-item" href="${pageContext.request.contextPath}/profile">
                                    <i class="fas fa-user me-2"></i>Profile</a></li>
                                <li><a class="dropdown-item" href="${pageContext.request.contextPath}/settings">
                                    <i class="fas fa-cog me-2"></i>Settings</a></li>
                                <li><hr class="dropdown-divider"></li>
                                <li><a class="dropdown-item text-danger" href="${pageContext.request.contextPath}/logout">
                                    <i class="fas fa-sign-out-alt me-2"></i>Logout</a></li>
                            </ul>
                        </li>
                        <!-- Alternative logout button for mobile -->
                        <li class="nav-item d-lg-none">
                            <a class="nav-link text-danger" href="${pageContext.request.contextPath}/logout">
                                <i class="fas fa-sign-out-alt me-1"></i>Logout
                            </a>
                        </li>
                    </c:when>
                    <c:otherwise>
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/login.jsp">
                                <i class="fas fa-sign-in-alt me-1"></i>Login
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/register.jsp">
                                <i class="fas fa-user-plus me-1"></i>Register
                            </a>
                        </li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </div>
</nav>

<!-- Alert Messages -->
<c:if test="${not empty sessionScope.successMessage}">
    <div class="container mt-3">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="fas fa-check-circle me-2"></i>
            <c:out value="${sessionScope.successMessage}"/>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </div>
    <c:remove var="successMessage" scope="session"/>
</c:if>

<c:if test="${not empty sessionScope.errorMessage}">
    <div class="container mt-3">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <i class="fas fa-exclamation-circle me-2"></i>
            <c:out value="${sessionScope.errorMessage}"/>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </div>
    <c:remove var="errorMessage" scope="session"/>
</c:if>

<c:if test="${not empty sessionScope.warningMessage}">
    <div class="container mt-3">
        <div class="alert alert-warning alert-dismissible fade show" role="alert">
            <i class="fas fa-exclamation-triangle me-2"></i>
            <c:out value="${sessionScope.warningMessage}"/>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </div>
    <c:remove var="warningMessage" scope="session"/>
</c:if>

<!-- Main Content -->

