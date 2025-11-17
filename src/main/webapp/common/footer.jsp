<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

</main>

<!-- Footer -->
<footer class="bg-dark text-white">
    <div class="container py-4">
        <div class="row">
            <div class="col-md-4 mb-3">
                <div class="d-flex align-items-center mb-3">
                    <img src="${pageContext.request.contextPath}/assets/images/MophaneLogo.png"
                         alt="Mophane Primary School" style="height: 40px; width: auto;" class="me-3">
                    <h5 class="mb-0">Mophane Primary School</h5>
                </div>
                <p class="text-muted">Nurturing young minds with excellence in education since 1985. Building a brighter future, one student at a time.</p>
                <div class="social-links">
                    <a href="#" class="text-white me-3"><i class="fab fa-facebook-f"></i></a>
                    <a href="#" class="text-white me-3"><i class="fab fa-twitter"></i></a>
                    <a href="#" class="text-white me-3"><i class="fab fa-instagram"></i></a>
                    <a href="#" class="text-white"><i class="fab fa-linkedin-in"></i></a>
                </div>
            </div>
            <div class="col-md-2 mb-3">
                <h6 class="fw-bold">Quick Links</h6>
                <ul class="list-unstyled footer-links">
                    <li><a href="${pageContext.request.contextPath}/" class="text-muted">Home</a></li>
                    <li><a href="${pageContext.request.contextPath}/about" class="text-muted">About Us</a></li>
                    <li><a href="${pageContext.request.contextPath}/admissions" class="text-muted">Admissions</a></li>
                    <li><a href="${pageContext.request.contextPath}/academic" class="text-muted">Academic Programs</a></li>
                    <li><a href="${pageContext.request.contextPath}/events" class="text-muted">Events</a></li>
                </ul>
            </div>
            <div class="col-md-2 mb-3">
                <h6 class="fw-bold">For Parents</h6>
                <ul class="list-unstyled footer-links">
                    <li><a href="${pageContext.request.contextPath}/parent/dashboard" class="text-muted">Parent Portal</a></li>
                    <li><a href="${pageContext.request.contextPath}/parent/student-progress" class="text-muted">Student Progress</a></li>
                    <li><a href="${pageContext.request.contextPath}/calendar" class="text-muted">School Calendar</a></li>
                    <li><a href="${pageContext.request.contextPath}/resources" class="text-muted">Resources</a></li>
                    <li><a href="${pageContext.request.contextPath}/support" class="text-muted">Support</a></li>
                </ul>
            </div>
            <div class="col-md-4 mb-3">
                <h6 class="fw-bold">Contact Information</h6>
                <div class="contact-info">
                    <div class="mb-2">
                        <i class="fas fa-map-marker-alt me-2 text-primary"></i>
                        <span>Mophane Village, Block 5, Gaborone, Botswana</span>
                    </div>
                    <div class="mb-2">
                        <i class="fas fa-phone me-2 text-primary"></i>
                        <a href="tel:+2673168746" class="text-muted">+267 316 8746</a>
                    </div>
                    <div class="mb-2">
                        <i class="fas fa-envelope me-2 text-primary"></i>
                        <a href="mailto:info@mophaneschool.bw" class="text-muted">info@mophaneschool.bw</a>
                    </div>
                    <div class="mb-2">
                        <i class="fas fa-clock me-2 text-primary"></i>
                        <span>Mon - Fri: 7:30 AM - 3:30 PM</span>
                    </div>
                </div>
            </div>
        </div>
        <hr class="my-4 border-secondary">
        <div class="row align-items-center">
            <div class="col-md-6">
                <p class="mb-0 text-muted small">
                    © 2024 Mophane Primary School. All rights reserved.
                </p>
            </div>
            <div class="col-md-6 text-md-end">
                <div class="footer-legal">
                    <a href="${pageContext.request.contextPath}/privacy" class="text-muted small me-3">Privacy Policy</a>
                    <a href="${pageContext.request.contextPath}/terms" class="text-muted small me-3">Terms of Service</a>
                    <a href="${pageContext.request.contextPath}/accessibility" class="text-muted small">Accessibility</a>
                </div>
            </div>
        </div>
    </div>
</footer>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<!-- Custom JavaScript -->
<script>
    // Initialize tooltips
    var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
    var tooltipList = tooltipTriggerList.map(function (tooltipTriggerEl) {
        return new bootstrap.Tooltip(tooltipTriggerEl);
    });

    // Auto-hide alerts after 5 seconds
    setTimeout(function() {
        var alerts = document.querySelectorAll('.alert-dismissible');
        alerts.forEach(function(alert) {
            var bsAlert = new bootstrap.Alert(alert);
            bsAlert.close();
        });
    }, 5000);

    // Add fade-in animation to cards
    document.addEventListener('DOMContentLoaded', function() {
        var cards = document.querySelectorAll('.card');
        cards.forEach(function(card, index) {
            setTimeout(function() {
                card.classList.add('fade-in-up');
            }, index * 100);
        });
    });
</script>

<!-- Custom Styles for Footer -->
<style>
    .footer-links a {
        transition: color 0.3s ease;
        display: block;
        padding: 0.25rem 0;
    }

    .footer-links a:hover {
        color: #ffffff !important;
        text-decoration: none;
    }

    .social-links a {
        width: 35px;
        height: 35px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        background-color: rgba(255,255,255,0.1);
        border-radius: 50%;
        transition: all 0.3s ease;
    }

    .social-links a:hover {
        background-color: var(--primary-blue);
        transform: translateY(-2px);
    }

    .contact-info span, .contact-info a {
        font-size: 0.9rem;
    }

    .footer-legal a:hover {
        color: #ffffff !important;
    }
</style>

</body>
</html>
