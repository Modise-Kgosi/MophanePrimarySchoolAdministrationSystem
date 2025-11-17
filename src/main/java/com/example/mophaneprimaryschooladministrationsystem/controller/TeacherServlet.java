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
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/teacher/*")
public class TeacherServlet extends HttpServlet {

    private StudentDAO studentDAO;
    private TeacherDAO teacherDAO;
    private ClassDAO classDAO;
    private SubjectDAO subjectDAO;
    private GradeDAO gradeDAO;

    @Override
    public void init() throws ServletException {
        studentDAO = new StudentDAO();
        teacherDAO = new TeacherDAO();
        classDAO = new ClassDAO();
        subjectDAO = new SubjectDAO();
        gradeDAO = new GradeDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Check if user is teacher
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;

        if (user == null || !"TEACHER".equals(user.getRole())) {
            // Not authenticated - prevent caching and redirect to login
            response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
            response.setHeader("Pragma", "no-cache");
            response.setDateHeader("Expires", 0);
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        // User is authenticated - allow normal browser caching for back button functionality
        response.setHeader("Cache-Control", "private, must-revalidate");

        // Get teacher details
        Teacher teacher = teacherDAO.getTeacherByUserId(user.getUserId());
        if (teacher == null) {
            // Teacher user exists but no teacher profile - show error message and redirect to admin
            session.setAttribute("errorMessage",
                "Your teacher profile is not set up yet. Please contact the administrator.");
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String pathInfo = request.getPathInfo();

        // Handle null or empty pathInfo - redirect to dashboard
        if (pathInfo == null || pathInfo.equals("/")) {
            showTeacherDashboard(request, response, teacher);
            return;
        }

        switch (pathInfo) {
            case "/dashboard":
                showTeacherDashboard(request, response, teacher);
                break;
            case "/classes":
                showMyClasses(request, response, teacher);
                break;
            case "/students":
                showMyStudents(request, response, teacher);
                break;
            case "/subjects":
                showMySubjects(request, response, teacher);
                break;
            case "/grades":
                showGradeManagement(request, response, teacher);
                break;
            case "/grade/add":
                showAddGradeForm(request, response, teacher);
                break;
            case "/grade/edit":
                showEditGradeForm(request, response, teacher);
                break;
            case "/reports":
                showReports(request, response, teacher);
                break;
            case "/student/enroll":
                showStudentEnrollmentForm(request, response, teacher);
                break;
            case "/student/profile":
                showStudentProfile(request, response, teacher);
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Check if user is teacher
        HttpSession session = request.getSession(false);

        User user = (session != null) ? (User) session.getAttribute("user") : null;

        if (user == null || !"TEACHER".equals(user.getRole())) {
            response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
            response.setHeader("Pragma", "no-cache");
            response.setDateHeader("Expires", 0);
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        // User is authenticated - allow normal caching
        response.setHeader("Cache-Control", "private, must-revalidate");

        Teacher teacher = teacherDAO.getTeacherByUserId(user.getUserId());
        if (teacher == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String pathInfo = request.getPathInfo();

        switch (pathInfo) {
            case "/grade/add":
                addGrade(request, response, teacher);
                break;
            case "/grade/update":
                updateGrade(request, response, teacher);
                break;
            case "/grade/delete":
                deleteGrade(request, response, teacher);
                break;
            case "/student/enroll":
                enrollStudent(request, response, teacher);
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void showTeacherDashboard(HttpServletRequest request, HttpServletResponse response, Teacher teacher)
            throws ServletException, IOException {

        // Get teacher's classes
        List<SchoolClass> myClasses = classDAO.getClassesByTeacher(teacher.getTeacherId());

        // Get total students in teacher's classes
        int totalStudents = 0;
        for (SchoolClass schoolClass : myClasses) {
            totalStudents += schoolClass.getCurrentEnrollment();
        }

        // Get subjects taught by this teacher
        List<Subject> mySubjects = subjectDAO.getAllSubjects(); // You might want to create a method to get subjects by teacher

        // Get recent grades (last 10 grades from teacher's classes)
        List<Grade> recentGrades = new ArrayList<>();
        for (SchoolClass schoolClass : myClasses) {
            List<Grade> classGrades = gradeDAO.getGradesByClass(schoolClass.getClassId());
            recentGrades.addAll(classGrades);
        }
        // Sort by date and limit to 10 most recent
        recentGrades.sort((a, b) -> b.getDateRecorded().compareTo(a.getDateRecorded()));
        if (recentGrades.size() > 10) {
            recentGrades = recentGrades.subList(0, 10);
        }

        // Get top performers from current term
        List<Map<String, Object>> topPerformers = new ArrayList<>();
        String currentTerm = "TERM_1"; // You might want to determine this dynamically
        for (SchoolClass schoolClass : myClasses) {
            List<Map<String, Object>> classTopPerformers = gradeDAO.getTop5StudentsByClass(schoolClass.getClassId(), currentTerm);
            topPerformers.addAll(classTopPerformers);
        }
        // Sort by average grade and limit to top 6
        topPerformers.sort((a, b) -> Double.compare((Double)b.get("averageMark"), (Double)a.get("averageMark")));
        if (topPerformers.size() > 6) {
            topPerformers = topPerformers.subList(0, 6);
        }

        request.setAttribute("teacher", teacher);
        request.setAttribute("myClasses", myClasses);
        request.setAttribute("totalStudents", totalStudents);
        request.setAttribute("totalClasses", myClasses.size());
        request.setAttribute("mySubjects", mySubjects);
        request.setAttribute("recentGrades", recentGrades);
        request.setAttribute("topPerformers", topPerformers);

        request.getRequestDispatcher("/teacher-dashboard.jsp").forward(request, response);
    }

    private void showMyClasses(HttpServletRequest request, HttpServletResponse response, Teacher teacher)
            throws ServletException, IOException {

        List<SchoolClass> myClasses = classDAO.getClassesByTeacher(teacher.getTeacherId());
        request.setAttribute("classes", myClasses);
        request.setAttribute("teacher", teacher);

        request.getRequestDispatcher("/WEB-INF/views/teacher/classes.jsp").forward(request, response);
    }

    private void showMyStudents(HttpServletRequest request, HttpServletResponse response, Teacher teacher)
            throws ServletException, IOException {

        String classIdParam = request.getParameter("classId");
        List<Student> students;
        SchoolClass selectedClass = null;

        if (classIdParam != null && !classIdParam.isEmpty()) {
            int classId = Integer.parseInt(classIdParam);
            selectedClass = classDAO.getClassById(classId);

            // Verify this teacher teaches this class
            if (selectedClass != null && selectedClass.getTeacherId() == teacher.getTeacherId()) {
                students = studentDAO.getStudentsByClassWithDetails(classId);
            } else {
                students = List.of(); // Empty list if unauthorized access
            }
        } else {
            // Get all students from all classes taught by this teacher
            List<SchoolClass> myClasses = classDAO.getClassesByTeacher(teacher.getTeacherId());
            students = List.of(); // You'd need to implement a method to get students from multiple classes
        }

        List<SchoolClass> myClasses = classDAO.getClassesByTeacher(teacher.getTeacherId());

        request.setAttribute("students", students);
        request.setAttribute("myClasses", myClasses);
        request.setAttribute("selectedClass", selectedClass);
        request.setAttribute("teacher", teacher);

        request.getRequestDispatcher("/WEB-INF/views/teacher/students.jsp").forward(request, response);
    }

    private void showGradeManagement(HttpServletRequest request, HttpServletResponse response, Teacher teacher)
            throws ServletException, IOException {

        String classIdParam = request.getParameter("classId");
        String subjectIdParam = request.getParameter("subjectId");
        String term = request.getParameter("term");

        List<Grade> grades = List.of();
        SchoolClass selectedClass = null;
        Subject selectedSubject = null;

        if (classIdParam != null && !classIdParam.isEmpty()) {
            int classId = Integer.parseInt(classIdParam);
            selectedClass = classDAO.getClassById(classId);

            // Verify this teacher teaches this class
            if (selectedClass != null && selectedClass.getTeacherId() == teacher.getTeacherId()) {
                if (subjectIdParam != null && !subjectIdParam.isEmpty()) {
                    int subjectId = Integer.parseInt(subjectIdParam);
                    selectedSubject = subjectDAO.getSubjectById(subjectId);
                    grades = gradeDAO.getGradesByClassAndSubject(classId, subjectId);

                    if (term != null && !term.isEmpty()) {
                        grades = grades.stream()
                            .filter(g -> term.equals(g.getTerm()))
                            .collect(java.util.stream.Collectors.toList());
                    }
                } else {
                    grades = gradeDAO.getGradesByClass(classId);
                }
            }
        }

        List<SchoolClass> myClasses = classDAO.getClassesByTeacher(teacher.getTeacherId());
        List<Subject> subjects = subjectDAO.getAllSubjects();
        List<String> terms = gradeDAO.getAvailableTerms();

        request.setAttribute("grades", grades);
        request.setAttribute("myClasses", myClasses);
        request.setAttribute("subjects", subjects);
        request.setAttribute("terms", terms);
        request.setAttribute("selectedClass", selectedClass);
        request.setAttribute("selectedSubject", selectedSubject);
        request.setAttribute("selectedTerm", term);
        request.setAttribute("teacher", teacher);

        request.getRequestDispatcher("/WEB-INF/views/teacher/grades.jsp").forward(request, response);
    }

    private void showAddGradeForm(HttpServletRequest request, HttpServletResponse response, Teacher teacher)
            throws ServletException, IOException {

        String classIdParam = request.getParameter("classId");
        String studentIdParam = request.getParameter("studentId");

        List<SchoolClass> myClasses = classDAO.getClassesByTeacher(teacher.getTeacherId());
        List<Subject> subjects = subjectDAO.getAllSubjects(); // Get all subjects
        List<Student> students = new ArrayList<>();
        SchoolClass selectedClass = null;
        Student selectedStudent = null;

        if (classIdParam != null && !classIdParam.isEmpty()) {
            try {
                int classId = Integer.parseInt(classIdParam);
                selectedClass = classDAO.getClassById(classId);

                // Verify this teacher teaches this class
                if (selectedClass != null && selectedClass.getTeacherId() == teacher.getTeacherId()) {
                    students = studentDAO.getStudentsByClassWithDetails(classId);

                    if (studentIdParam != null && !studentIdParam.isEmpty()) {
                        try {
                            int studentId = Integer.parseInt(studentIdParam);
                            selectedStudent = studentDAO.getStudentById(studentId);

                            // Verify student is in this class
                            if (selectedStudent != null && selectedStudent.getClassId() != classId) {
                                selectedStudent = null;
                                request.getSession().setAttribute("errorMessage", "Student is not in the selected class.");
                            }
                        } catch (NumberFormatException e) {
                            request.getSession().setAttribute("errorMessage", "Invalid student ID.");
                        }
                    }
                } else {
                    request.getSession().setAttribute("errorMessage", "You are not authorized to add grades for this class.");
                    response.sendRedirect(request.getContextPath() + "/teacher/grades");
                    return;
                }
            } catch (NumberFormatException e) {
                request.getSession().setAttribute("errorMessage", "Invalid class ID.");
                response.sendRedirect(request.getContextPath() + "/teacher/grades");
                return;
            }
        }

        // Set attributes for the form
        request.setAttribute("myClasses", myClasses);
        request.setAttribute("subjects", subjects);
        request.setAttribute("students", students);
        request.setAttribute("selectedClass", selectedClass);
        request.setAttribute("selectedStudent", selectedStudent);
        request.setAttribute("teacher", teacher);

        request.getRequestDispatcher("/WEB-INF/views/teacher/add-grade.jsp").forward(request, response);
    }

    private void showEditGradeForm(HttpServletRequest request, HttpServletResponse response, Teacher teacher)
            throws ServletException, IOException {

        // Clear any existing output
        response.resetBuffer();

        String gradeIdParam = request.getParameter("id");
        if (gradeIdParam != null && !gradeIdParam.isEmpty()) {
            try {
                int gradeId = Integer.parseInt(gradeIdParam);
                Grade grade = gradeDAO.getGradeById(gradeId);

                if (grade != null) {
                    SchoolClass schoolClass = classDAO.getClassById(grade.getClassId());

                    // Verify this teacher teaches this class
                    if (schoolClass != null && schoolClass.getTeacherId() == teacher.getTeacherId()) {
                        Student student = studentDAO.getStudentById(grade.getStudentId());
                        Subject subject = subjectDAO.getSubjectById(grade.getSubjectId());

                        // Ensure all required objects are found
                        if (student == null) {
                            request.getSession().setAttribute("errorMessage", "Student not found for this grade.");
                            response.sendRedirect(request.getContextPath() + "/teacher/grades");
                            return;
                        }
                        if (subject == null) {
                            request.getSession().setAttribute("errorMessage", "Subject not found for this grade.");
                            response.sendRedirect(request.getContextPath() + "/teacher/grades");
                            return;
                        }

                        // Clear response again before setting attributes
                        response.resetBuffer();

                        // Ensure all objects are properly set before forwarding
                        if (grade == null || student == null || subject == null || schoolClass == null) {
                            request.getSession().setAttribute("errorMessage", "Required data not found for editing this grade.");
                            response.sendRedirect(request.getContextPath() + "/teacher/grades");
                            return;
                        }

                        // Suppress any accidental output
                        request.removeAttribute("grade");  // Clear any existing grade attribute

                        request.setAttribute("grade", grade);
                        request.setAttribute("student", student);
                        request.setAttribute("subject", subject);
                        request.setAttribute("schoolClass", schoolClass);
                        request.setAttribute("teacher", teacher);

                        request.getRequestDispatcher("/WEB-INF/views/teacher/edit-grade.jsp").forward(request, response);
                        return;
                    } else {
                        request.getSession().setAttribute("errorMessage", "You are not authorized to edit this grade.");
                    }
                } else {
                    request.getSession().setAttribute("errorMessage", "Grade not found.");
                }
            } catch (NumberFormatException e) {
                request.getSession().setAttribute("errorMessage", "Invalid grade ID.");
            } catch (Exception e) {
                request.getSession().setAttribute("errorMessage", "Error retrieving grade information: " + e.getMessage());
                // Prevent any accidental output
                e.printStackTrace(); // Only to server logs, not response
            }
        } else {
            request.getSession().setAttribute("errorMessage", "Grade ID is required.");
        }

        response.sendRedirect(request.getContextPath() + "/teacher/grades");
    }

    private void showReports(HttpServletRequest request, HttpServletResponse response, Teacher teacher)
            throws ServletException, IOException {

        String classIdParam = request.getParameter("classId");
        String term = request.getParameter("term");

        if (classIdParam != null && !classIdParam.isEmpty() && term != null && !term.isEmpty()) {
            int classId = Integer.parseInt(classIdParam);
            SchoolClass schoolClass = classDAO.getClassById(classId);

            // Verify this teacher teaches this class
            if (schoolClass != null && schoolClass.getTeacherId() == teacher.getTeacherId()) {
                // Get top 5 students
                List<Map<String, Object>> topStudents = gradeDAO.getTop5StudentsByClass(classId, term);

                // Get class averages by subject
                Map<String, Double> classAverages = gradeDAO.getClassAveragesBySubject(classId, term);

                request.setAttribute("topStudents", topStudents);
                request.setAttribute("classAverages", classAverages);
                request.setAttribute("selectedClass", schoolClass);
                request.setAttribute("selectedTerm", term);
            }
        }

        List<SchoolClass> myClasses = classDAO.getClassesByTeacher(teacher.getTeacherId());
        List<String> terms = gradeDAO.getAvailableTerms();

        request.setAttribute("myClasses", myClasses);
        request.setAttribute("terms", terms);
        request.setAttribute("teacher", teacher);

        request.getRequestDispatcher("/WEB-INF/views/teacher/reports.jsp").forward(request, response);
    }

    private void addGrade(HttpServletRequest request, HttpServletResponse response, Teacher teacher)
            throws ServletException, IOException {

        try {
            int studentId = Integer.parseInt(request.getParameter("studentId"));
            int subjectId = Integer.parseInt(request.getParameter("subjectId"));
            int classId = Integer.parseInt(request.getParameter("classId"));
            double marks = Double.parseDouble(request.getParameter("marks"));
            double totalMarks = Double.parseDouble(request.getParameter("totalMarks"));
            String examType = request.getParameter("examType");
            String term = request.getParameter("term");
            String comments = request.getParameter("comments");

            // Verify teacher teaches this class
            SchoolClass schoolClass = classDAO.getClassById(classId);
            if (schoolClass != null && schoolClass.getTeacherId() == teacher.getTeacherId()) {
                Grade grade = new Grade(studentId, subjectId, classId, marks, totalMarks,
                                      examType, term, comments);

                boolean success = gradeDAO.addGrade(grade);

                if (success) {
                    request.getSession().setAttribute("successMessage", "Grade added successfully!");
                } else {
                    request.getSession().setAttribute("errorMessage", "Failed to add grade.");
                }
            } else {
                request.getSession().setAttribute("errorMessage", "Unauthorized access.");
            }
        } catch (Exception e) {
            request.getSession().setAttribute("errorMessage", "Invalid input data.");
        }

        response.sendRedirect(request.getContextPath() + "/teacher/grades");
    }

    private void updateGrade(HttpServletRequest request, HttpServletResponse response, Teacher teacher)
            throws ServletException, IOException {

        try {
            int gradeId = Integer.parseInt(request.getParameter("gradeId"));
            double marks = Double.parseDouble(request.getParameter("marks"));
            double totalMarks = Double.parseDouble(request.getParameter("totalMarks"));
            String examType = request.getParameter("examType");
            String term = request.getParameter("term");
            String comments = request.getParameter("comments");

            Grade existingGrade = gradeDAO.getGradeById(gradeId);
            if (existingGrade != null) {
                SchoolClass schoolClass = classDAO.getClassById(existingGrade.getClassId());

                // Verify teacher teaches this class
                if (schoolClass != null && schoolClass.getTeacherId() == teacher.getTeacherId()) {
                    existingGrade.setMarks(marks);
                    existingGrade.setTotalMarks(totalMarks);
                    existingGrade.setExamType(examType);
                    existingGrade.setTerm(term);
                    existingGrade.setComments(comments);

                    boolean success = gradeDAO.updateGrade(existingGrade);

                    if (success) {
                        request.getSession().setAttribute("successMessage", "Grade updated successfully!");
                    } else {
                        request.getSession().setAttribute("errorMessage", "Failed to update grade.");
                    }
                } else {
                    request.getSession().setAttribute("errorMessage", "Unauthorized access.");
                }
            } else {
                request.getSession().setAttribute("errorMessage", "Grade not found.");
            }
        } catch (Exception e) {
            request.getSession().setAttribute("errorMessage", "Invalid input data.");
        }

        response.sendRedirect(request.getContextPath() + "/teacher/grades");
    }

    private void deleteGrade(HttpServletRequest request, HttpServletResponse response, Teacher teacher)
            throws ServletException, IOException {

        try {
            int gradeId = Integer.parseInt(request.getParameter("id"));
            Grade existingGrade = gradeDAO.getGradeById(gradeId);

            if (existingGrade != null) {
                SchoolClass schoolClass = classDAO.getClassById(existingGrade.getClassId());

                // Verify teacher teaches this class
                if (schoolClass != null && schoolClass.getTeacherId() == teacher.getTeacherId()) {
                    boolean success = gradeDAO.deleteGrade(gradeId);

                    if (success) {
                        request.getSession().setAttribute("successMessage", "Grade deleted successfully!");
                    } else {
                        request.getSession().setAttribute("errorMessage", "Failed to delete grade.");
                    }
                } else {
                    request.getSession().setAttribute("errorMessage", "Unauthorized access.");
                }
            } else {
                request.getSession().setAttribute("errorMessage", "Grade not found.");
            }
        } catch (Exception e) {
            request.getSession().setAttribute("errorMessage", "Invalid grade ID.");
        }

        response.sendRedirect(request.getContextPath() + "/teacher/grades");
    }

    private void showStudentEnrollmentForm(HttpServletRequest request, HttpServletResponse response, Teacher teacher)
            throws ServletException, IOException {

        String classIdParam = request.getParameter("classId");

        // Get teacher's classes
        List<SchoolClass> myClasses = classDAO.getClassesByTeacher(teacher.getTeacherId());

        SchoolClass selectedClass = null;
        if (classIdParam != null && !classIdParam.isEmpty()) {
            int classId = Integer.parseInt(classIdParam);
            selectedClass = classDAO.getClassById(classId);

            // Verify this teacher teaches this class
            if (selectedClass == null || selectedClass.getTeacherId() != teacher.getTeacherId()) {
                request.getSession().setAttribute("errorMessage", "Unauthorized access to class.");
                response.sendRedirect(request.getContextPath() + "/teacher/classes");
                return;
            }
        }

        // Get all students not enrolled in any class (or optionally all students)
        List<Student> availableStudents = studentDAO.getStudentsNotInClass();

        request.setAttribute("myClasses", myClasses);
        request.setAttribute("selectedClass", selectedClass);
        request.setAttribute("availableStudents", availableStudents);
        request.setAttribute("teacher", teacher);

        request.getRequestDispatcher("/WEB-INF/views/teacher/enroll-student.jsp").forward(request, response);
    }

    private void enrollStudent(HttpServletRequest request, HttpServletResponse response, Teacher teacher)
            throws ServletException, IOException {

        try {
            int studentId = Integer.parseInt(request.getParameter("studentId"));
            int classId = Integer.parseInt(request.getParameter("classId"));

            // Verify teacher teaches this class
            SchoolClass schoolClass = classDAO.getClassById(classId);
            if (schoolClass != null && schoolClass.getTeacherId() == teacher.getTeacherId()) {

                // Check if class has capacity
                if (schoolClass.getCurrentEnrollment() < schoolClass.getCapacity()) {
                    boolean success = studentDAO.enrollStudentInClass(studentId, classId);

                    if (success) {
                        request.getSession().setAttribute("successMessage", "Student enrolled successfully!");
                    } else {
                        request.getSession().setAttribute("errorMessage", "Failed to enroll student. Student may already be enrolled in this class.");
                    }
                } else {
                    request.getSession().setAttribute("errorMessage", "Class is at full capacity. Cannot enroll more students.");
                }
            } else {
                request.getSession().setAttribute("errorMessage", "Unauthorized access.");
            }
        } catch (Exception e) {
            request.getSession().setAttribute("errorMessage", "Invalid input data.");
        }

        response.sendRedirect(request.getContextPath() + "/teacher/classes");
    }

    private void showStudentProfile(HttpServletRequest request, HttpServletResponse response, Teacher teacher)
            throws ServletException, IOException {

        String studentIdParam = request.getParameter("id");
        if (studentIdParam != null && !studentIdParam.isEmpty()) {
            try {
                int studentId = Integer.parseInt(studentIdParam);
                Student student = studentDAO.getStudentById(studentId);

                if (student != null) {
                    // Verify this teacher teaches this student's class
                    SchoolClass studentClass = classDAO.getClassById(student.getClassId());
                    if (studentClass != null && studentClass.getTeacherId() == teacher.getTeacherId()) {

                        // Get student's grades
                        List<Grade> studentGrades = gradeDAO.getGradesByStudent(studentId);

                        // Get student's average by subject
                        Map<String, Double> subjectAverages = new HashMap<>();
                        for (Grade grade : studentGrades) {
                            String subjectName = grade.getSubjectName();
                            if (subjectName != null) {
                                subjectAverages.put(subjectName,
                                    gradeDAO.getStudentAverageBySubject(studentId, grade.getSubjectId(), "TERM_1"));
                            }
                        }

                        request.setAttribute("student", student);
                        request.setAttribute("studentClass", studentClass);
                        request.setAttribute("studentGrades", studentGrades);
                        request.setAttribute("subjectAverages", subjectAverages);
                        request.setAttribute("teacher", teacher);

                        request.getRequestDispatcher("/WEB-INF/views/teacher/student-profile.jsp").forward(request, response);
                        return;
                    } else {
                        request.getSession().setAttribute("errorMessage", "You are not authorized to view this student's profile.");
                    }
                } else {
                    request.getSession().setAttribute("errorMessage", "Student not found.");
                }
            } catch (NumberFormatException e) {
                request.getSession().setAttribute("errorMessage", "Invalid student ID.");
            }
        } else {
            request.getSession().setAttribute("errorMessage", "Student ID is required.");
        }

        response.sendRedirect(request.getContextPath() + "/teacher/students");
    }

    private void showMySubjects(HttpServletRequest request, HttpServletResponse response, Teacher teacher)
            throws ServletException, IOException {

        // Get teacher's classes first
        List<SchoolClass> myClasses = classDAO.getClassesByTeacher(teacher.getTeacherId());

        // Get all subjects (teachers might teach multiple subjects)
        List<Subject> allSubjects = subjectDAO.getAllSubjects();

        // Get subjects specifically taught by this teacher (based on their classes)
        List<Subject> mySubjects = new ArrayList<>();
        if (myClasses != null && !myClasses.isEmpty()) {
            for (SchoolClass schoolClass : myClasses) {
                List<Subject> classSubjects = subjectDAO.getSubjectsByClass(schoolClass.getClassId());
                for (Subject subject : classSubjects) {
                    // Avoid duplicates
                    if (!mySubjects.stream().anyMatch(s -> s.getSubjectId() == subject.getSubjectId())) {
                        mySubjects.add(subject);
                    }
                }
            }
        }

        // If no specific subjects found, teacher might teach all subjects
        if (mySubjects.isEmpty()) {
            mySubjects = allSubjects;
        }

        // Get subject statistics for this teacher
        Map<String, Object> subjectStats = new HashMap<>();
        for (Subject subject : mySubjects) {
            Map<String, Object> stats = new HashMap<>();

            // Count classes teaching this subject
            int classCount = 0;
            int totalStudents = 0;
            for (SchoolClass schoolClass : myClasses) {
                List<Subject> classSubjects = subjectDAO.getSubjectsByClass(schoolClass.getClassId());
                if (classSubjects.stream().anyMatch(s -> s.getSubjectId() == subject.getSubjectId())) {
                    classCount++;
                    totalStudents += schoolClass.getCurrentEnrollment();
                }
            }

            // Get average grade for this subject
            double averageGrade = 0.0;
            try {
                averageGrade = gradeDAO.getTeacherSubjectAverage(teacher.getTeacherId(), subject.getSubjectId());
            } catch (Exception e) {
                // If method doesn't exist, calculate manually or default to 0
                averageGrade = 0.0;
            }

            stats.put("classCount", classCount);
            stats.put("studentCount", totalStudents);
            stats.put("averageGrade", averageGrade);

            subjectStats.put(subject.getSubjectName(), stats);
        }

        request.setAttribute("teacher", teacher);
        request.setAttribute("myClasses", myClasses);
        request.setAttribute("mySubjects", mySubjects);
        request.setAttribute("allSubjects", allSubjects);
        request.setAttribute("subjectStats", subjectStats);

        request.getRequestDispatcher("/WEB-INF/views/teacher/subjects.jsp").forward(request, response);
    }
}
