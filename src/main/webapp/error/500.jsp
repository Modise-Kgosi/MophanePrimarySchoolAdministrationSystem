<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="title" value="Server Error" scope="request"/>
<jsp:include page="/common/header.jsp">
    <jsp:param name="title" value="500 - Server Error"/>
</jsp:include>

<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-lg-8 col-md-10">
            <div class="text-center">
                <div class="mb-4">
                    <i class="fas fa-exclamation-circle text-danger" style="font-size: 5rem;"></i>
                </div>

                <h1 class="display-4 fw-bold text-primary-custom mb-3">500</h1>
                <h2 class="mb-3">Internal Server Error</h2>
                <p class="lead mb-4 text-muted">
                    We're sorry, but something went wrong on our server. Our technical team has been notified
                    and is working to resolve the issue.
                </p>

                <div class="d-flex gap-3 justify-content-center flex-wrap mb-5">
                    <a href="<c:url value='/'/>" class="btn btn-primary btn-lg">
                        <i class="fas fa-home"></i> Go Home
                    </a>
                    <button onclick="window.location.reload()" class="btn btn-outline-primary btn-lg">
                        <i class="fas fa-redo"></i> Try Again
                    </button>
                </div>

                <!-- Error Details (only show in development) -->
                <c:if test="${not empty pageContext.errorData}">
                    <div class="card bg-light">
                        <div class="card-header">
                            <h5 class="mb-0">
                                <i class="fas fa-bug"></i> Error Details
                                <small class="text-muted">(Development Mode)</small>
                            </h5>
                        </div>
                        <div class="card-body text-start">
                            <div class="row">
                                <div class="col-md-6">
                                    <strong>Error Type:</strong><br>
                                    <code>${pageContext.errorData.throwable.class.simpleName}</code>
                                </div>
                                <div class="col-md-6">
                                    <strong>Request URI:</strong><br>
                                    <code>${pageContext.errorData.requestURI}</code>
                                </div>
                            </div>
                            <hr>
                            <div class="row">
                                <div class="col-12">
                                    <strong>Error Message:</strong><br>
                                    <code class="text-danger">
                                        <c:choose>
                                            <c:when test="${not empty pageContext.errorData.throwable.message}">
                                                ${pageContext.errorData.throwable.message}
                                            </c:when>
                                            <c:otherwise>
                                                No detailed message available
                                            </c:otherwise>
                                        </c:choose>
                                    </code>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:if>

                <hr class="my-5">

                <div class="card bg-light">
                    <div class="card-body">
                        <h5 class="card-title">
                            <i class="fas fa-life-ring"></i> Need Immediate Help?
                        </h5>
                        <p class="card-text mb-3">
                            If this error persists, please contact our technical support team with the
                            details of what you were trying to do when this error occurred.
                        </p>
                        <div class="row">
                            <div class="col-md-6">
                                <p class="mb-1">
                                    <i class="fas fa-envelope"></i>
                                    <strong>Email:</strong> support@mophaneschool.bw
                                </p>
                                <p class="mb-1">
                                    <i class="fas fa-clock"></i>
                                    <strong>Time:</strong> ${java.time.LocalDateTime.now()}
                                </p>
                            </div>
                            <div class="col-md-6">
                                <p class="mb-1">
                                    <i class="fas fa-phone"></i>
                                    <strong>Phone:</strong> +267 XXX XXXX
                                </p>
                                <p class="mb-1">
                                    <i class="fas fa-user"></i>
                                    <strong>User:</strong>
                                    <c:choose>
                                        <c:when test="${not empty sessionScope.user}">
                                            ${sessionScope.user.username}
                                        </c:when>
                                        <c:otherwise>
                                            Anonymous
                                        </c:otherwise>
                                    </c:choose>
                                </p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="/common/footer.jsp"/>
