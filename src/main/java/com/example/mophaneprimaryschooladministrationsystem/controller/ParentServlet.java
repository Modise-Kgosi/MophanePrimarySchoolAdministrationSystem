package com.example.mophaneprimaryschooladministrationsystem.controller;

import com.example.mophaneprimaryschooladministrationsystem.dao.*;
import com.example.mophaneprimaryschooladministrationsystem.model.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet("/parent/*")
public class ParentServlet extends HttpServlet {

    private StudentDAO studentDAO;
    private ParentDAO parentDAO;
    private GradeDAO gradeDAO;
    private SubjectDAO subjectDAO;
    private ClassDAO classDAO;

    @Override
    public void init() throws ServletException {
        studentDAO = new StudentDAO();
        parentDAO = new ParentDAO();
        gradeDAO = new GradeDAO();
        subjectDAO = new SubjectDAO();
        classDAO = new ClassDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Check if user is parent
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;

        if (user == null || !"PARENT".equals(user.getRole())) {
            // Not authenticated - prevent caching and redirect to login
            response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
            response.setHeader("Pragma", "no-cache");
            response.setDateHeader("Expires", 0);
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        // User is authenticated - allow normal browser caching for back button functionality
        response.setHeader("Cache-Control", "private, must-revalidate");

        // Get parent details
        Parent parent = parentDAO.getParentByUserId(user.getUserId());
        if (parent == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String pathInfo = request.getPathInfo();

        // Handle null or empty pathInfo - redirect to dashboard
        if (pathInfo == null || pathInfo.equals("/")) {
            showParentDashboard(request, response, parent);
            return;
        }

        switch (pathInfo) {
            case "/dashboard":
                showParentDashboard(request, response, parent);
                break;
            case "/children":
                showMyChildren(request, response, parent);
                break;
            case "/student-progress":
                showStudentProgress(request, response, parent);
                break;
            case "/grades":
                showStudentGrades(request, response, parent);
                break;
            case "/grades/download-pdf":
                downloadGradesPDF(request, response, parent);
                break;
            case "/reports":
                showStudentReports(request, response, parent);
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void showParentDashboard(HttpServletRequest request, HttpServletResponse response, Parent parent)
            throws ServletException, IOException {

        // Get parent's children
        List<Student> myChildren = studentDAO.getStudentsByParent(parent.getParentId());

        // Get recent grades for all children
        for (Student student : myChildren) {
            List<Grade> recentGrades = gradeDAO.getGradesByStudent(student.getStudentId());
            // You might want to limit this to recent grades only
            student.setCreatedAt(null); // Using this field temporarily to store grades count
        }

        request.setAttribute("parent", parent);
        request.setAttribute("myChildren", myChildren);
        request.setAttribute("totalChildren", myChildren.size());

        request.getRequestDispatcher("/parent-dashboard.jsp").forward(request, response);
    }

    private void showMyChildren(HttpServletRequest request, HttpServletResponse response, Parent parent)
            throws ServletException, IOException {

        List<Student> myChildren = studentDAO.getStudentsByParent(parent.getParentId());

        // Add class information for each child
        for (Student student : myChildren) {
            if (student.getClassId() > 0) {
                SchoolClass studentClass = classDAO.getClassById(student.getClassId());
                // You might want to add a method to store class info in student or use a DTO
            }
        }

        request.setAttribute("parent", parent);
        request.setAttribute("myChildren", myChildren);

        request.getRequestDispatcher("/WEB-INF/views/parent/children.jsp").forward(request, response);
    }

    private void showStudentProgress(HttpServletRequest request, HttpServletResponse response, Parent parent)
            throws ServletException, IOException {

        String studentIdParam = request.getParameter("studentId");
        String term = request.getParameter("term");

        List<Student> myChildren = studentDAO.getStudentsByParent(parent.getParentId());
        Student selectedStudent = null;
        List<Grade> studentGrades = List.of();
        double overallAverage = 0.0;

        if (studentIdParam != null && !studentIdParam.isEmpty()) {
            int studentId = Integer.parseInt(studentIdParam);

            // Verify this student belongs to this parent
            selectedStudent = myChildren.stream()
                .filter(s -> s.getStudentId() == studentId)
                .findFirst()
                .orElse(null);

            if (selectedStudent != null) {
                if (term != null && !term.isEmpty()) {
                    studentGrades = gradeDAO.getGradesByStudentAndTerm(studentId, term);
                    overallAverage = gradeDAO.getStudentOverallAverage(studentId, term);
                } else {
                    studentGrades = gradeDAO.getGradesByStudent(studentId);
                }
            }
        }

        List<String> terms = gradeDAO.getAvailableTerms();

        request.setAttribute("parent", parent);
        request.setAttribute("myChildren", myChildren);
        request.setAttribute("selectedStudent", selectedStudent);
        request.setAttribute("studentGrades", studentGrades);
        request.setAttribute("overallAverage", overallAverage);
        request.setAttribute("terms", terms);
        request.setAttribute("selectedTerm", term);

        request.getRequestDispatcher("/WEB-INF/views/parent/student-progress.jsp").forward(request, response);
    }

    private void showStudentGrades(HttpServletRequest request, HttpServletResponse response, Parent parent)
            throws ServletException, IOException {

        String studentIdParam = request.getParameter("studentId");
        String subjectIdParam = request.getParameter("subjectId");
        String term = request.getParameter("term");

        List<Student> myChildren = studentDAO.getStudentsByParent(parent.getParentId());
        Student selectedStudent = null;
        Subject selectedSubject = null;
        List<Grade> grades = List.of();
        double subjectAverage = 0.0;

        if (studentIdParam != null && !studentIdParam.isEmpty()) {
            int studentId = Integer.parseInt(studentIdParam);

            // Verify this student belongs to this parent
            selectedStudent = myChildren.stream()
                .filter(s -> s.getStudentId() == studentId)
                .findFirst()
                .orElse(null);

            if (selectedStudent != null) {
                if (subjectIdParam != null && !subjectIdParam.isEmpty()) {
                    int subjectId = Integer.parseInt(subjectIdParam);
                    selectedSubject = subjectDAO.getSubjectById(subjectId);

                    if (term != null && !term.isEmpty()) {
                        subjectAverage = gradeDAO.getStudentAverageBySubject(studentId, subjectId, term);
                    }

                    // Get all grades for this student and subject
                    grades = gradeDAO.getGradesByStudent(studentId).stream()
                        .filter(g -> g.getSubjectId() == subjectId)
                        .filter(g -> term == null || term.isEmpty() || term.equals(g.getTerm()))
                        .collect(java.util.stream.Collectors.toList());
                } else {
                    if (term != null && !term.isEmpty()) {
                        grades = gradeDAO.getGradesByStudentAndTerm(studentId, term);
                    } else {
                        grades = gradeDAO.getGradesByStudent(studentId);
                    }
                }
            }
        }

        List<Subject> subjects = subjectDAO.getAllSubjects();
        List<String> terms = gradeDAO.getAvailableTerms();

        request.setAttribute("parent", parent);
        request.setAttribute("myChildren", myChildren);
        request.setAttribute("selectedStudent", selectedStudent);
        request.setAttribute("selectedSubject", selectedSubject);
        request.setAttribute("grades", grades);
        request.setAttribute("subjectAverage", subjectAverage);
        request.setAttribute("subjects", subjects);
        request.setAttribute("terms", terms);
        request.setAttribute("selectedTerm", term);

        request.getRequestDispatcher("/WEB-INF/views/parent/grades.jsp").forward(request, response);
    }

    private void showStudentReports(HttpServletRequest request, HttpServletResponse response, Parent parent)
            throws ServletException, IOException {

        String studentIdParam = request.getParameter("studentId");
        String term = request.getParameter("term");

        List<Student> myChildren = studentDAO.getStudentsByParent(parent.getParentId());
        Student selectedStudent = null;

        if (studentIdParam != null && !studentIdParam.isEmpty()) {
            int studentId = Integer.parseInt(studentIdParam);

            // Verify this student belongs to this parent
            selectedStudent = myChildren.stream()
                .filter(s -> s.getStudentId() == studentId)
                .findFirst()
                .orElse(null);

            if (selectedStudent != null && term != null && !term.isEmpty()) {
                // Get comprehensive report data
                List<Grade> termGrades = gradeDAO.getGradesByStudentAndTerm(studentId, term);
                double overallAverage = gradeDAO.getStudentOverallAverage(studentId, term);

                // Group grades by subject for better presentation
                java.util.Map<Integer, List<Grade>> gradesBySubject = termGrades.stream()
                    .collect(java.util.stream.Collectors.groupingBy(Grade::getSubjectId));

                // Calculate subject averages
                java.util.Map<Integer, Double> subjectAverages = new java.util.HashMap<>();
                for (java.util.Map.Entry<Integer, List<Grade>> entry : gradesBySubject.entrySet()) {
                    double avg = entry.getValue().stream()
                        .mapToDouble(Grade::getPercentage)
                        .average()
                        .orElse(0.0);
                    subjectAverages.put(entry.getKey(), avg);
                }

                request.setAttribute("termGrades", termGrades);
                request.setAttribute("gradesBySubject", gradesBySubject);
                request.setAttribute("subjectAverages", subjectAverages);
                request.setAttribute("overallAverage", overallAverage);

                // Get class position if available (this would require additional logic)
                if (selectedStudent.getClassId() > 0) {
                    // You could implement class ranking here
                }
            }
        }

        List<String> terms = gradeDAO.getAvailableTerms();

        request.setAttribute("parent", parent);
        request.setAttribute("myChildren", myChildren);
        request.setAttribute("selectedStudent", selectedStudent);
        request.setAttribute("terms", terms);
        request.setAttribute("selectedTerm", term);

        request.getRequestDispatcher("/WEB-INF/views/parent/reports.jsp").forward(request, response);
    }

    private void downloadGradesPDF(HttpServletRequest request, HttpServletResponse response, Parent parent)
            throws ServletException, IOException {

        String studentIdParam = request.getParameter("studentId");
        String subjectIdParam = request.getParameter("subjectId");
        String term = request.getParameter("term");

        if (studentIdParam == null || studentIdParam.isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Student ID is required");
            return;
        }

        int studentId = Integer.parseInt(studentIdParam);

        // Verify this student belongs to this parent
        List<Student> myChildren = studentDAO.getStudentsByParent(parent.getParentId());
        Student selectedStudent = myChildren.stream()
            .filter(s -> s.getStudentId() == studentId)
            .findFirst()
            .orElse(null);

        if (selectedStudent == null) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "You do not have access to this student's records");
            return;
        }

        // Get grades
        List<Grade> grades;
        Subject selectedSubject = null;

        if (subjectIdParam != null && !subjectIdParam.isEmpty()) {
            int subjectId = Integer.parseInt(subjectIdParam);
            selectedSubject = subjectDAO.getSubjectById(subjectId);

            grades = gradeDAO.getGradesByStudent(studentId).stream()
                .filter(g -> g.getSubjectId() == subjectId)
                .filter(g -> term == null || term.isEmpty() || term.equals(g.getTerm()))
                .collect(java.util.stream.Collectors.toList());
        } else {
            if (term != null && !term.isEmpty()) {
                grades = gradeDAO.getGradesByStudentAndTerm(studentId, term);
            } else {
                grades = gradeDAO.getGradesByStudent(studentId);
            }
        }

        // Generate PDF
        try {
            com.lowagie.text.Document document = new com.lowagie.text.Document(com.lowagie.text.PageSize.A4);
            response.setContentType("application/pdf");
            response.setHeader("Content-Disposition",
                "attachment; filename=grades_report_" + selectedStudent.getFirstName() + "_" +
                selectedStudent.getLastName() + ".pdf");

            com.lowagie.text.pdf.PdfWriter.getInstance(document, response.getOutputStream());
            document.open();

            // Add title
            com.lowagie.text.Font titleFont = new com.lowagie.text.Font(com.lowagie.text.Font.HELVETICA, 18, com.lowagie.text.Font.BOLD);
            com.lowagie.text.Paragraph title = new com.lowagie.text.Paragraph("Mophane Primary School", titleFont);
            title.setAlignment(com.lowagie.text.Element.ALIGN_CENTER);
            document.add(title);

            com.lowagie.text.Font subtitleFont = new com.lowagie.text.Font(com.lowagie.text.Font.HELVETICA, 14, com.lowagie.text.Font.BOLD);
            com.lowagie.text.Paragraph subtitle = new com.lowagie.text.Paragraph("Student Grade Report", subtitleFont);
            subtitle.setAlignment(com.lowagie.text.Element.ALIGN_CENTER);
            subtitle.setSpacingAfter(20);
            document.add(subtitle);

            // Student info
            document.add(new com.lowagie.text.Paragraph("Student: " + selectedStudent.getFirstName() + " " + selectedStudent.getLastName()));
            document.add(new com.lowagie.text.Paragraph("Student ID: " + selectedStudent.getStudentId()));
            if (selectedSubject != null) {
                document.add(new com.lowagie.text.Paragraph("Subject: " + selectedSubject.getSubjectName()));
            }
            if (term != null && !term.isEmpty()) {
                document.add(new com.lowagie.text.Paragraph("Term: " + term));
            }
            document.add(new com.lowagie.text.Paragraph("Generated: " + new java.text.SimpleDateFormat("MMMM dd, yyyy").format(new java.util.Date())));
            document.add(new com.lowagie.text.Paragraph(" "));

            // Create table
            com.lowagie.text.pdf.PdfPTable table = new com.lowagie.text.pdf.PdfPTable(6);
            table.setWidthPercentage(100);
            table.setSpacingBefore(10f);
            table.setSpacingAfter(10f);

            // Table headers
            com.lowagie.text.Font headerFont = new com.lowagie.text.Font(com.lowagie.text.Font.HELVETICA, 10, com.lowagie.text.Font.BOLD);
            String[] headers = {"Subject", "Exam Type", "Term", "Marks", "Percentage", "Performance"};
            for (String header : headers) {
                com.lowagie.text.pdf.PdfPCell cell = new com.lowagie.text.pdf.PdfPCell(new com.lowagie.text.Phrase(header, headerFont));
                cell.setHorizontalAlignment(com.lowagie.text.Element.ALIGN_CENTER);
                cell.setBackgroundColor(new java.awt.Color(200, 200, 200));
                table.addCell(cell);
            }

            // Table data
            double totalPercentage = 0;
            int gradeCount = 0;

            for (Grade grade : grades) {
                double percentage = (grade.getMarks() / grade.getTotalMarks()) * 100;
                totalPercentage += percentage;
                gradeCount++;

                table.addCell(grade.getSubjectName() != null ? grade.getSubjectName() : "N/A");
                table.addCell(grade.getExamType());
                table.addCell(grade.getTerm());
                table.addCell(String.format("%.0f / %.0f", grade.getMarks(), grade.getTotalMarks()));
                table.addCell(String.format("%.1f%%", percentage));

                String performance;
                if (percentage >= 80) performance = "Excellent";
                else if (percentage >= 60) performance = "Good";
                else if (percentage >= 50) performance = "Fair";
                else performance = "Needs Improvement";
                table.addCell(performance);
            }

            document.add(table);

            // Summary
            if (gradeCount > 0) {
                double average = totalPercentage / gradeCount;
                document.add(new com.lowagie.text.Paragraph(" "));
                com.lowagie.text.Font boldFont = new com.lowagie.text.Font(com.lowagie.text.Font.HELVETICA, 12, com.lowagie.text.Font.BOLD);
                document.add(new com.lowagie.text.Paragraph("Total Assessments: " + gradeCount, boldFont));
                document.add(new com.lowagie.text.Paragraph("Average Score: " + String.format("%.1f%%", average), boldFont));

                String overallPerformance;
                if (average >= 80) overallPerformance = "Excellent";
                else if (average >= 60) overallPerformance = "Good";
                else if (average >= 50) overallPerformance = "Fair";
                else overallPerformance = "Needs Improvement";
                document.add(new com.lowagie.text.Paragraph("Overall Performance: " + overallPerformance, boldFont));
            }

            document.close();
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error generating PDF: " + e.getMessage());
        }
    }
}
