<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="title" value="Page Not Found" scope="request"/>
<jsp:include page="/common/header.jsp">
    <jsp:param name="title" value="404 - Page Not Found"/>
</jsp:include>

<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-lg-6 col-md-8">
            <div class="text-center">
                <div class="mb-4">
                    <i class="fas fa-exclamation-triangle text-warning" style="font-size: 5rem;"></i>
                </div>

                <h1 class="display-4 fw-bold text-primary-custom mb-3">404</h1>
                <h2 class="mb-3">Page Not Found</h2>
                <p class="lead mb-4 text-muted">
                    Sorry, the page you are looking for doesn't exist or has been moved.
                </p>

                <div class="d-flex gap-3 justify-content-center flex-wrap">
                    <a href="<c:url value='/'/>" class="btn btn-primary btn-lg">
                        <i class="fas fa-home"></i> Go Home
                    </a>
                    <button onclick="history.back()" class="btn btn-outline-primary btn-lg">
                        <i class="fas fa-arrow-left"></i> Go Back
                    </button>
                </div>

                <hr class="my-5">

                <div class="card bg-light">
                    <div class="card-body">
                        <h5 class="card-title">
                            <i class="fas fa-question-circle"></i> Need Help?
                        </h5>
                        <p class="card-text mb-3">
                            If you believe this is an error, please contact the school administration.
                        </p>
                        <div class="row">
                            <div class="col-md-6">
                                <p class="mb-1">
                                    <i class="fas fa-envelope"></i>
                                    <strong>Email:</strong> info@mophaneschool.bw
                                </p>
                            </div>
                            <div class="col-md-6">
                                <p class="mb-1">
                                    <i class="fas fa-phone"></i>
                                    <strong>Phone:</strong> +267 XXX XXXX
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
