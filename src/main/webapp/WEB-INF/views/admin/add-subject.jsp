<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="title" value="Add Subject" scope="request"/>
<jsp:include page="/common/header.jsp">
    <jsp:param name="title" value="Add Subject"/>
</jsp:include>

<div class="container-fluid py-4">
    <div class="row">
        <!-- Breadcrumb -->
        <div class="col-12 mb-4">
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/admin/subjects">Subjects</a></li>
                    <li class="breadcrumb-item active">Add Subject</li>
                </ol>
            </nav>
        </div>
    </div>

    <div class="row justify-content-center">
        <div class="col-xl-6 col-lg-8 col-md-10">
            <!-- Header -->
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h2 class="fw-bold text-primary mb-1">
                        <i class="fas fa-book me-2"></i>Add New Subject
                    </h2>
                    <p class="text-muted mb-0">Create a new subject for the curriculum</p>
                </div>
                <a href="${pageContext.request.contextPath}/admin/subjects" class="btn btn-outline-secondary">
                    <i class="fas fa-arrow-left me-2"></i>Back to Subjects
                </a>
            </div>

            <!-- Add Subject Form -->
            <div class="card shadow-sm">
                <div class="card-header bg-primary text-white">
                    <h5 class="card-title mb-0">
                        <i class="fas fa-info-circle me-2"></i>Subject Information
                    </h5>
                </div>
                <div class="card-body p-4">
                    <form action="${pageContext.request.contextPath}/admin/subject/add" method="post" id="addSubjectForm">

                        <!-- Basic Information -->
                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="subjectName" class="form-label fw-semibold">
                                    Subject Name <span class="text-danger">*</span>
                                </label>
                                <input type="text" class="form-control" id="subjectName" name="subjectName"
                                       required maxlength="50" placeholder="e.g., Mathematics, English">
                                <div class="invalid-feedback">
                                    Please provide a valid subject name.
                                </div>
                            </div>
                            <div class="col-md-6">
                                <label for="subjectCode" class="form-label fw-semibold">
                                    Subject Code <span class="text-danger">*</span>
                                </label>
                                <input type="text" class="form-control" id="subjectCode" name="subjectCode"
                                       required maxlength="10" placeholder="e.g., MATH1, ENG1" style="text-transform: uppercase;">
                                <div class="form-text">Unique identifier for the subject</div>
                                <div class="invalid-feedback">
                                    Please provide a valid subject code.
                                </div>
                            </div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="grade" class="form-label fw-semibold">
                                    Grade Level
                                </label>
                                <select class="form-select" id="grade" name="grade">
                                    <option value="">Select Grade Level (Optional)</option>
                                    <option value="All Grades">All Grades</option>
                                    <option value="Grade 1">Grade 1</option>
                                    <option value="Grade 2">Grade 2</option>
                                    <option value="Grade 3">Grade 3</option>
                                    <option value="Grade 4">Grade 4</option>
                                    <option value="Grade 5">Grade 5</option>
                                    <option value="Grade 6">Grade 6</option>
                                    <option value="Grade 7">Grade 7</option>
                                </select>
                                <div class="form-text">Grade level for this subject</div>
                            </div>
                            <div class="col-md-6">
                                <label for="credits" class="form-label fw-semibold">
                                    Credit Points
                                </label>
                                <select class="form-select" id="credits" name="credits">
                                    <option value="1">1 Credit</option>
                                    <option value="2" selected>2 Credits</option>
                                    <option value="3">3 Credits</option>
                                    <option value="4">4 Credits</option>
                                </select>
                                <div class="form-text">Academic weight of the subject</div>
                            </div>
                        </div>

                        <div class="row mb-4">
                            <div class="col-12">
                                <label for="description" class="form-label fw-semibold">
                                    Description
                                </label>
                                <textarea class="form-control" id="description" name="description"
                                          rows="4" maxlength="255" placeholder="Enter subject description, curriculum details, learning objectives..."></textarea>
                                <div class="form-text">Brief description of the subject and its objectives</div>
                            </div>
                        </div>

                        <!-- Subject Categories -->
                        <div class="row mb-4">
                            <div class="col-12">
                                <label class="form-label fw-semibold">Subject Category</label>
                                <div class="row">
                                    <div class="col-md-4">
                                        <div class="form-check">
                                            <input class="form-check-input" type="radio" name="category" id="core" value="Core" checked>
                                            <label class="form-check-label" for="core">
                                                <i class="fas fa-star text-warning me-1"></i>Core Subject
                                            </label>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-check">
                                            <input class="form-check-input" type="radio" name="category" id="elective" value="Elective">
                                            <label class="form-check-label" for="elective">
                                                <i class="fas fa-heart text-info me-1"></i>Elective
                                            </label>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-check">
                                            <input class="form-check-input" type="radio" name="category" id="extracurricular" value="Extra-curricular">
                                            <label class="form-check-label" for="extracurricular">
                                                <i class="fas fa-play text-success me-1"></i>Extra-curricular
                                            </label>
                                        </div>
                                    </div>
                                </div>
                                <div class="form-text">Select the type of subject</div>
                            </div>
                        </div>

                        <!-- Form Actions -->
                        <div class="row">
                            <div class="col-12">
                                <hr class="my-4">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div class="form-text text-muted">
                                        <i class="fas fa-info-circle me-1"></i>
                                        Fields marked with <span class="text-danger">*</span> are required
                                    </div>
                                    <div>
                                        <button type="reset" class="btn btn-outline-secondary me-2">
                                            <i class="fas fa-undo me-2"></i>Reset
                                        </button>
                                        <button type="submit" class="btn btn-primary">
                                            <i class="fas fa-save me-2"></i>Create Subject
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </form>
                </div>
            </div>

            <!-- Quick Subject Templates -->
            <div class="card shadow-sm mt-4">
                <div class="card-header bg-light">
                    <h6 class="card-title mb-0">
                        <i class="fas fa-lightbulb me-2"></i>Quick Templates
                    </h6>
                </div>
                <div class="card-body p-3">
                    <p class="text-muted small mb-3">Click on a template to quickly fill the form:</p>
                    <div class="row g-2">
                        <div class="col-md-6">
                            <button type="button" class="btn btn-outline-primary btn-sm w-100" onclick="fillTemplate('Mathematics', 'MATH', 'Core mathematics skills including arithmetic, geometry, and problem solving')">
                                <i class="fas fa-calculator me-1"></i>Mathematics
                            </button>
                        </div>
                        <div class="col-md-6">
                            <button type="button" class="btn btn-outline-primary btn-sm w-100" onclick="fillTemplate('English Language', 'ENG', 'English language skills including reading, writing, speaking, and listening')">
                                <i class="fas fa-book-open me-1"></i>English
                            </button>
                        </div>
                        <div class="col-md-6">
                            <button type="button" class="btn btn-outline-primary btn-sm w-100" onclick="fillTemplate('General Science', 'SCI', 'Basic scientific principles, nature studies, and scientific inquiry')">
                                <i class="fas fa-flask me-1"></i>Science
                            </button>
                        </div>
                        <div class="col-md-6">
                            <button type="button" class="btn btn-outline-primary btn-sm w-100" onclick="fillTemplate('Social Studies', 'SOC', 'Geography, history, citizenship, and social awareness')">
                                <i class="fas fa-globe me-1"></i>Social Studies
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Custom JavaScript for form validation and templates -->
<script>
document.addEventListener('DOMContentLoaded', function() {
    const form = document.getElementById('addSubjectForm');
    const subjectCode = document.getElementById('subjectCode');

    // Automatically uppercase subject code
    subjectCode.addEventListener('input', function() {
        this.value = this.value.toUpperCase();
    });

    // Form validation
    form.addEventListener('submit', function(event) {
        let isValid = true;

        // Validate required fields
        const requiredFields = form.querySelectorAll('[required]');
        requiredFields.forEach(function(field) {
            if (!field.value.trim()) {
                field.classList.add('is-invalid');
                isValid = false;
            } else {
                field.classList.remove('is-invalid');
                field.classList.add('is-valid');
            }
        });

        // Validate subject code format (alphanumeric only)
        const codePattern = /^[A-Z0-9]+$/;
        if (subjectCode.value && !codePattern.test(subjectCode.value)) {
            subjectCode.classList.add('is-invalid');
            isValid = false;
        }

        if (!isValid) {
            event.preventDefault();
            event.stopPropagation();

            // Show first invalid field
            const firstInvalid = form.querySelector('.is-invalid');
            if (firstInvalid) {
                firstInvalid.focus();
                firstInvalid.scrollIntoView({ behavior: 'smooth', block: 'center' });
            }
        }
    });

    // Real-time validation
    const inputs = form.querySelectorAll('input, select, textarea');
    inputs.forEach(function(input) {
        input.addEventListener('blur', function() {
            if (this.hasAttribute('required') && !this.value.trim()) {
                this.classList.add('is-invalid');
                this.classList.remove('is-valid');
            } else if (this.value.trim()) {
                this.classList.remove('is-invalid');
                this.classList.add('is-valid');
            }
        });

        input.addEventListener('input', function() {
            if (this.classList.contains('is-invalid') && this.value.trim()) {
                this.classList.remove('is-invalid');
                this.classList.add('is-valid');
            }
        });
    });
});

// Quick template function
function fillTemplate(name, code, description) {
    document.getElementById('subjectName').value = name;
    document.getElementById('subjectCode').value = code;
    document.getElementById('description').value = description;

    // Add visual feedback
    const nameField = document.getElementById('subjectName');
    nameField.classList.add('is-valid');
    nameField.focus();
}
</script>

<jsp:include page="/common/footer.jsp"/>
