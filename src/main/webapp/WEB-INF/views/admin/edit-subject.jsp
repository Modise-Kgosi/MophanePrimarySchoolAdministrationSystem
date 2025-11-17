<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Subject - Mophane Primary School</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
</head>
<body>
    <div class="container-fluid py-4">
        <div class="row">
            <!-- Breadcrumb -->
            <div class="col-12 mb-4">
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb">
                        <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a></li>
                        <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/admin/subjects">Subjects</a></li>
                        <li class="breadcrumb-item active">Edit Subject</li>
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
                            <i class="bi bi-pencil-square me-2"></i>Edit Subject
                        </h2>
                        <p class="text-muted mb-0">Update subject information</p>
                    </div>
                    <a href="${pageContext.request.contextPath}/admin/subjects" class="btn btn-outline-secondary">
                        <i class="bi bi-arrow-left me-2"></i>Back to Subjects
                    </a>
                </div>

                <!-- Edit Subject Form -->
                <div class="card shadow-sm">
                    <div class="card-header bg-primary text-white">
                        <h5 class="card-title mb-0">
                            <i class="bi bi-info-circle me-2"></i>Subject Information
                        </h5>
                    </div>
                    <div class="card-body p-4">
                        <form action="${pageContext.request.contextPath}/admin/subject/update" method="post" id="editSubjectForm">
                            <input type="hidden" name="subjectId" value="${subject.subjectId}">

                            <!-- Basic Information -->
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <label for="subjectName" class="form-label fw-semibold">
                                        Subject Name <span class="text-danger">*</span>
                                    </label>
                                    <input type="text" class="form-control" id="subjectName" name="subjectName"
                                           value="${subject.subjectName}" required maxlength="50">
                                </div>
                                <div class="col-md-6">
                                    <label for="subjectCode" class="form-label fw-semibold">
                                        Subject Code <span class="text-danger">*</span>
                                    </label>
                                    <input type="text" class="form-control" id="subjectCode" name="subjectCode"
                                           value="${subject.subjectCode}" required maxlength="10" style="text-transform: uppercase;">
                                </div>
                            </div>

                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <label for="grade" class="form-label fw-semibold">
                                        Grade Level
                                    </label>
                                    <select class="form-select" id="grade" name="grade">
                                        <option value="">Select Grade Level (Optional)</option>
                                        <option value="All Grades" ${subject.grade == 'All Grades' ? 'selected' : ''}>All Grades</option>
                                        <option value="Grade 1" ${subject.grade == 'Grade 1' ? 'selected' : ''}>Grade 1</option>
                                        <option value="Grade 2" ${subject.grade == 'Grade 2' ? 'selected' : ''}>Grade 2</option>
                                        <option value="Grade 3" ${subject.grade == 'Grade 3' ? 'selected' : ''}>Grade 3</option>
                                        <option value="Grade 4" ${subject.grade == 'Grade 4' ? 'selected' : ''}>Grade 4</option>
                                        <option value="Grade 5" ${subject.grade == 'Grade 5' ? 'selected' : ''}>Grade 5</option>
                                        <option value="Grade 6" ${subject.grade == 'Grade 6' ? 'selected' : ''}>Grade 6</option>
                                        <option value="Grade 7" ${subject.grade == 'Grade 7' ? 'selected' : ''}>Grade 7</option>
                                    </select>
                                </div>
                                <div class="col-md-6">
                                    <label for="credits" class="form-label fw-semibold">
                                        Credit Points
                                    </label>
                                    <select class="form-select" id="credits" name="credits">
                                        <option value="1" ${subject.credits == 1 ? 'selected' : ''}>1 Credit</option>
                                        <option value="2" ${subject.credits == 2 ? 'selected' : ''}>2 Credits</option>
                                        <option value="3" ${subject.credits == 3 ? 'selected' : ''}>3 Credits</option>
                                        <option value="4" ${subject.credits == 4 ? 'selected' : ''}>4 Credits</option>
                                    </select>
                                </div>
                            </div>

                            <div class="row mb-4">
                                <div class="col-12">
                                    <label for="description" class="form-label fw-semibold">
                                        Description
                                    </label>
                                    <textarea class="form-control" id="description" name="description"
                                              rows="4" maxlength="255">${subject.description}</textarea>
                                </div>
                            </div>

                            <!-- Form Actions -->
                            <div class="d-flex justify-content-end gap-2">
                                <a href="${pageContext.request.contextPath}/admin/subjects" class="btn btn-secondary">
                                    <i class="bi bi-x-circle me-2"></i>Cancel
                                </a>
                                <button type="submit" class="btn btn-primary">
                                    <i class="bi bi-check-circle me-2"></i>Update Subject
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

