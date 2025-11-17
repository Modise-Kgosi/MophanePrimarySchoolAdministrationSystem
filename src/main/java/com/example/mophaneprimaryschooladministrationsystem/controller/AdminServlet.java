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
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/admin/*")
public class AdminServlet extends HttpServlet {

    private StudentDAO studentDAO;
    private TeacherDAO teacherDAO;
    private ClassDAO classDAO;
    private SubjectDAO subjectDAO;
    private GradeDAO gradeDAO;
    private UserDAO userDAO;
    private ParentDAO parentDAO;

    @Override
    public void init() throws ServletException {
        studentDAO = new StudentDAO();
        teacherDAO = new TeacherDAO();
        classDAO = new ClassDAO();
        subjectDAO = new SubjectDAO();
        gradeDAO = new GradeDAO();
        userDAO = new UserDAO();
        parentDAO = new ParentDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // Check if user is admin
            HttpSession session = request.getSession(false);
            User user = (session != null) ? (User) session.getAttribute("user") : null;

            if (user == null || !"ADMIN".equals(user.getRole())) {
                // Not authenticated - prevent caching and redirect to login
                response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
                response.setHeader("Pragma", "no-cache");
                response.setDateHeader("Expires", 0);
                response.sendRedirect(request.getContextPath() + "/login.jsp");
                return;
            }

            // User is authenticated - allow normal browser caching for back button functionality
            response.setHeader("Cache-Control", "private, must-revalidate");

            String pathInfo = request.getPathInfo();

            // Debug logging
            System.out.println("AdminServlet - pathInfo: " + pathInfo);
            System.out.println("AdminServlet - requestURI: " + request.getRequestURI());
            System.out.println("AdminServlet - contextPath: " + request.getContextPath());
            System.out.println("AdminServlet - servletPath: " + request.getServletPath());

            // Handle null or empty pathInfo - redirect to dashboard
            if (pathInfo == null || pathInfo.equals("/")) {
                showAdminDashboard(request, response);
                return;
            }

            switch (pathInfo) {
                case "/dashboard":
                    showAdminDashboard(request, response);
                    break;
                case "/students":
                case "/students.jsp":  // Handle direct .jsp access
                    showStudents(request, response);
                    break;
                case "/teachers":
                case "/teachers.jsp":  // Handle direct .jsp access
                    showTeachers(request, response);
                    break;
                case "/classes":
                case "/classes.jsp":  // Handle direct .jsp access
                    showClasses(request, response);
                    break;
                case "/subjects":
                case "/subjects.jsp":  // Handle direct .jsp access
                    showSubjects(request, response);
                    break;
                case "/grades":
                case "/grades.jsp":  // Handle direct .jsp access
                    showGrades(request, response);
                    break;
                case "/student/add":
                case "/add-student.jsp":  // Handle direct .jsp access
                    showAddStudentForm(request, response);
                    break;
                case "/teacher/add":
                case "/add-teacher.jsp":  // Handle direct .jsp access
                    showAddTeacherForm(request, response);
                    break;
                case "/class/add":
                case "/add-class.jsp":  // Handle direct .jsp access
                    showAddClassForm(request, response);
                    break;
                case "/subject/add":
                case "/add-subject.jsp":  // Handle direct .jsp access
                    showAddSubjectForm(request, response);
                    break;
                case "/student/edit":
                    showEditStudentForm(request, response);
                    break;
                case "/student/view":
                    showStudentDetails(request, response);
                    break;
                case "/teacher/edit":
                    showEditTeacherForm(request, response);
                    break;
                case "/teacher/view":
                    showTeacherDetails(request, response);
                    break;
                case "/class/edit":
                    showEditClassForm(request, response);
                    break;
                case "/class/view":
                    showClassDetails(request, response);
                    break;
                case "/subject/edit":
                    showEditSubjectForm(request, response);
                    break;
                case "/subject/view":
                    showSubjectDetails(request, response);
                    break;
                case "/student/progress":
                case "/student-progress":  // Handle both paths
                    showStudentProgress(request, response);
                    break;
                case "/grade/add":
                case "/add-grade.jsp":
                    showAddGradeForm(request, response);
                    break;
                case "/grade/edit":
                    showEditGradeForm(request, response);
                    break;
                case "/search":
                    handleSearch(request, response);
                    break;
                default:
                    System.err.println("AdminServlet - 404: Unmatched pathInfo: " + pathInfo);
                    System.err.println("AdminServlet - Full URI: " + request.getRequestURI());
                    response.sendError(HttpServletResponse.SC_NOT_FOUND, "Page not found: " + pathInfo);
            }
        } catch (Exception e) {
            handleException(e, request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // Check if user is admin
            HttpSession session = request.getSession(false);
            User user = (session != null) ? (User) session.getAttribute("user") : null;

            if (user == null || !"ADMIN".equals(user.getRole())) {
                response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
                response.setHeader("Pragma", "no-cache");
                response.setDateHeader("Expires", 0);
                response.sendRedirect(request.getContextPath() + "/login.jsp");
                return;
            }

            // User is authenticated - allow normal caching
            response.setHeader("Cache-Control", "private, must-revalidate");


            String pathInfo = request.getPathInfo();

            switch (pathInfo) {
                case "/student/add":
                    addStudent(request, response);
                    break;
                case "/teacher/add":
                    addTeacher(request, response);
                    break;
                case "/class/add":
                    addClass(request, response);
                    break;
                case "/subject/add":
                    addSubject(request, response);
                    break;
                case "/student/update":
                    updateStudent(request, response);
                    break;
                case "/teacher/update":
                    updateTeacher(request, response);
                    break;
                case "/class/update":
                    updateClass(request, response);
                    break;
                case "/subject/update":
                    updateSubject(request, response);
                    break;
                case "/student/delete":
                    deleteStudent(request, response);
                    break;
                case "/teacher/delete":
                    deleteTeacher(request, response);
                    break;
                case "/class/delete":
                    deleteClass(request, response);
                    break;
                case "/subject/delete":
                    deleteSubject(request, response);
                    break;
                case "/grade/add":
                    addGrade(request, response);
                    break;
                case "/grade/update":
                    updateGrade(request, response);
                    break;
                case "/grade/delete":
                    deleteGrade(request, response);
                    break;
                default:
                    response.sendError(HttpServletResponse.SC_NOT_FOUND);
            }
        } catch (Exception e) {
            handleException(e, request, response);
        }
    }

    private void showAdminDashboard(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get dashboard statistics
        List<Student> allStudents = studentDAO.getAllStudents();
        List<Teacher> allTeachers = teacherDAO.getAllTeachers();
        List<SchoolClass> allClasses = classDAO.getAllClasses();
        List<Subject> allSubjects = subjectDAO.getAllSubjects();

        request.setAttribute("totalStudents", allStudents.size());
        request.setAttribute("totalTeachers", allTeachers.size());
        request.setAttribute("totalClasses", allClasses.size());
        request.setAttribute("totalSubjects", allSubjects.size());

        // Calculate top performing students per class (top 5 students)
        List<Map<String, Object>> topPerformers = new ArrayList<>();

        for (SchoolClass schoolClass : allClasses) {
            List<Student> classStudents = studentDAO.getStudentsByClass(schoolClass.getClassId());

            for (Student student : classStudents) {
                List<Grade> grades = gradeDAO.getGradesByStudent(student.getStudentId());

                if (!grades.isEmpty()) {
                    double totalPercentage = 0;
                    int gradeCount = 0;

                    for (Grade grade : grades) {
                        if (grade.getTotalMarks() > 0) {
                            double percentage = (grade.getMarks() / grade.getTotalMarks()) * 100;
                            totalPercentage += percentage;
                            gradeCount++;
                        }
                    }

                    if (gradeCount > 0) {
                        double average = totalPercentage / gradeCount;
                        Map<String, Object> performerData = new HashMap<>();
                        performerData.put("student", student);
                        performerData.put("className", schoolClass.getClassName());
                        performerData.put("average", average);
                        performerData.put("subjectCount", gradeCount);
                        topPerformers.add(performerData);
                    }
                }
            }
        }

        // Sort by average descending and get top 5
        topPerformers.sort((a, b) -> Double.compare((Double) b.get("average"), (Double) a.get("average")));
        List<Map<String, Object>> top5Performers = topPerformers.subList(0, Math.min(5, topPerformers.size()));

        request.setAttribute("topPerformers", top5Performers);
        request.setAttribute("classes", allClasses);


        request.getRequestDispatcher("/admin-dashboard.jsp").forward(request, response);
    }

    private void showStudents(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String classIdParam = request.getParameter("classId");
            String searchQuery = request.getParameter("search");
            List<Student> students;

            // Check if search query is present
            if (searchQuery != null && !searchQuery.trim().isEmpty()) {
                students = studentDAO.searchStudents(searchQuery);
                request.setAttribute("searchQuery", searchQuery);
            } else if (classIdParam != null && !classIdParam.isEmpty()) {
                int classId = Integer.parseInt(classIdParam);
                students = studentDAO.getStudentsByClass(classId);
            } else {
                students = studentDAO.getAllStudents();
            }

            List<SchoolClass> classes = classDAO.getAllClasses();

            request.setAttribute("students", students);
            request.setAttribute("classes", classes);
            request.getRequestDispatcher("/WEB-INF/views/admin/students.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Error loading students: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/admin/students.jsp").forward(request, response);
        }
    }

    private void showTeachers(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String searchQuery = request.getParameter("search");
        List<Teacher> teachers;

        if (searchQuery != null && !searchQuery.trim().isEmpty()) {
            teachers = teacherDAO.searchTeachers(searchQuery);
            request.setAttribute("searchQuery", searchQuery);
        } else {
            teachers = teacherDAO.getAllTeachers();
        }

        request.setAttribute("teachers", teachers);
        request.getRequestDispatcher("/WEB-INF/views/admin/teachers.jsp").forward(request, response);
    }

    private void showClasses(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<SchoolClass> classes = classDAO.getAllClasses();
        request.setAttribute("classes", classes);
        request.getRequestDispatcher("/WEB-INF/views/admin/classes.jsp").forward(request, response);
    }

    private void showSubjects(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String searchQuery = request.getParameter("search");
        List<Subject> subjects;

        if (searchQuery != null && !searchQuery.trim().isEmpty()) {
            subjects = subjectDAO.searchSubjects(searchQuery);
            request.setAttribute("searchQuery", searchQuery);
        } else {
            subjects = subjectDAO.getAllSubjects();
        }

        request.setAttribute("subjects", subjects);
        request.getRequestDispatcher("/WEB-INF/views/admin/subjects.jsp").forward(request, response);
    }

    private void showGrades(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String classIdParam = request.getParameter("classId");
        String term = request.getParameter("term");

        if (classIdParam != null && !classIdParam.isEmpty()) {
            int classId = Integer.parseInt(classIdParam);
            List<Grade> grades = gradeDAO.getGradesByClass(classId);

            if (term != null && !term.isEmpty()) {
                // Filter by term if specified
                grades = grades.stream()
                    .filter(g -> term.equals(g.getTerm()))
                    .collect(java.util.stream.Collectors.toList());

                // Get top 5 students for this class and term
                List<Map<String, Object>> topStudents = gradeDAO.getTop5StudentsByClass(classId, term);
                request.setAttribute("topStudents", topStudents);

                // Get class averages by subject
                Map<String, Double> classAverages = gradeDAO.getClassAveragesBySubject(classId, term);
                request.setAttribute("classAverages", classAverages);
            }

            request.setAttribute("grades", grades);
        }

        List<SchoolClass> classes = classDAO.getAllClasses();
        List<String> terms = gradeDAO.getAvailableTerms();

        request.setAttribute("classes", classes);
        request.setAttribute("terms", terms);
        request.getRequestDispatcher("/WEB-INF/views/admin/grades.jsp").forward(request, response);
    }

    private void showAddStudentForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Load classes and parents for the form
        List<SchoolClass> classes = classDAO.getAllClasses();
        List<Parent> parents = parentDAO.getAllParents();

        request.setAttribute("classes", classes);
        request.setAttribute("parents", parents);
        request.getRequestDispatcher("/WEB-INF/views/admin/add-student.jsp").forward(request, response);
    }

    private void showAddTeacherForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("/WEB-INF/views/admin/add-teacher.jsp").forward(request, response);
    }

    private void showAddClassForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Teacher> teachers = teacherDAO.getAllTeachers();
        request.setAttribute("teachers", teachers);
        request.getRequestDispatcher("/WEB-INF/views/admin/add-class.jsp").forward(request, response);
    }

    private void showAddSubjectForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("/WEB-INF/views/admin/add-subject.jsp").forward(request, response);
    }

    private void showEditStudentForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String studentIdParam = request.getParameter("id");
        if (studentIdParam != null) {
            int studentId = Integer.parseInt(studentIdParam);
            Student student = studentDAO.getStudentById(studentId);

            if (student != null) {
                List<SchoolClass> classes = classDAO.getAllClasses();
                List<Parent> parents = parentDAO.getAllParents();

                request.setAttribute("student", student);
                request.setAttribute("classes", classes);
                request.setAttribute("parents", parents);
                request.getRequestDispatcher("/WEB-INF/views/admin/edit-student.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/admin/students");
            }
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/students");
        }
    }

    private void showEditTeacherForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String teacherIdParam = request.getParameter("id");
        if (teacherIdParam != null) {
            int teacherId = Integer.parseInt(teacherIdParam);
            Teacher teacher = teacherDAO.getTeacherById(teacherId);

            if (teacher != null) {
                request.setAttribute("teacher", teacher);
                request.getRequestDispatcher("/WEB-INF/views/admin/edit-teacher.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/admin/teachers");
            }
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/teachers");
        }
    }

    private void showEditClassForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String classIdParam = request.getParameter("id");
        if (classIdParam != null) {
            int classId = Integer.parseInt(classIdParam);
            SchoolClass schoolClass = classDAO.getClassById(classId);

            if (schoolClass != null) {
                List<Teacher> teachers = teacherDAO.getAllTeachers();
                request.setAttribute("schoolClass", schoolClass);
                request.setAttribute("teachers", teachers);
                request.getRequestDispatcher("/WEB-INF/views/admin/edit-class.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/admin/classes");
            }
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/classes");
        }
    }

    private void showEditSubjectForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String subjectIdParam = request.getParameter("id");
        if (subjectIdParam != null) {
            int subjectId = Integer.parseInt(subjectIdParam);
            Subject subject = subjectDAO.getSubjectById(subjectId);

            if (subject != null) {
                request.setAttribute("subject", subject);
                request.getRequestDispatcher("/WEB-INF/views/admin/edit-subject.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/admin/subjects");
            }
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/subjects");
        }
    }

    private void showStudentDetails(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String studentIdParam = request.getParameter("id");
        if (studentIdParam != null && !studentIdParam.trim().isEmpty()) {
            int studentId = Integer.parseInt(studentIdParam);
            Student student = studentDAO.getStudentById(studentId);

            if (student != null) {
                request.setAttribute("student", student);
                request.getRequestDispatcher("/WEB-INF/views/admin/student-details.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/admin/students");
            }
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/students");
        }
    }

    private void showTeacherDetails(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String teacherIdParam = request.getParameter("id");
        if (teacherIdParam != null && !teacherIdParam.trim().isEmpty()) {
            int teacherId = Integer.parseInt(teacherIdParam);
            Teacher teacher = teacherDAO.getTeacherById(teacherId);

            if (teacher != null) {
                request.setAttribute("teacher", teacher);
                request.getRequestDispatcher("/WEB-INF/views/admin/teacher-details.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/admin/teachers");
            }
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/teachers");
        }
    }

    private void showClassDetails(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String classIdParam = request.getParameter("id");
        if (classIdParam != null && !classIdParam.trim().isEmpty()) {
            int classId = Integer.parseInt(classIdParam);
            SchoolClass schoolClass = classDAO.getClassById(classId);

            if (schoolClass != null) {
                List<Student> students = studentDAO.getStudentsByClass(classId);
                request.setAttribute("schoolClass", schoolClass);
                request.setAttribute("students", students);
                request.getRequestDispatcher("/WEB-INF/views/admin/class-details.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/admin/classes");
            }
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/classes");
        }
    }

    private void showSubjectDetails(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String subjectIdParam = request.getParameter("id");
        if (subjectIdParam != null && !subjectIdParam.trim().isEmpty()) {
            int subjectId = Integer.parseInt(subjectIdParam);
            Subject subject = subjectDAO.getSubjectById(subjectId);

            if (subject != null) {
                request.setAttribute("subject", subject);
                request.getRequestDispatcher("/WEB-INF/views/admin/subject-details.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/admin/subjects");
            }
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/subjects");
        }
    }

    private void handleSearch(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String query = request.getParameter("q");
        String type = request.getParameter("type");

        if (query != null && !query.trim().isEmpty()) {
            switch (type) {
                case "students":
                    List<Student> students = studentDAO.searchStudents(query);
                    request.setAttribute("students", students);
                    request.setAttribute("searchQuery", query);
                    request.getRequestDispatcher("/WEB-INF/views/admin/students.jsp").forward(request, response);
                    break;
                case "teachers":
                    List<Teacher> teachers = teacherDAO.searchTeachers(query);
                    request.setAttribute("teachers", teachers);
                    request.setAttribute("searchQuery", query);
                    request.getRequestDispatcher("/WEB-INF/views/admin/teachers.jsp").forward(request, response);
                    break;
                case "subjects":
                    List<Subject> subjects = subjectDAO.searchSubjects(query);
                    request.setAttribute("subjects", subjects);
                    request.setAttribute("searchQuery", query);
                    request.getRequestDispatcher("/WEB-INF/views/admin/subjects.jsp").forward(request, response);
                    break;
                default:
                    response.sendRedirect(request.getContextPath() + "/admin/dashboard");
            }
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/dashboard");
        }
    }

    // Add methods for POST operations (addStudent, addTeacher, etc.)
    // These would handle form submissions and redirect back to appropriate pages

    private void addStudent(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // Parse form parameters
            String firstName = request.getParameter("firstName");
            String lastName = request.getParameter("lastName");
            String dateOfBirthStr = request.getParameter("dateOfBirth");
            String gender = request.getParameter("gender");
            String address = request.getParameter("address");
            String emergencyContact = request.getParameter("emergencyContact");
            String emergencyPhone = request.getParameter("emergencyPhone");
            String classIdStr = request.getParameter("classId");
            String parentIdStr = request.getParameter("parentId");

            // Validate required fields
            if (firstName == null || lastName == null || dateOfBirthStr == null || gender == null) {
                request.getSession().setAttribute("errorMessage", "Required fields are missing.");
                response.sendRedirect(request.getContextPath() + "/admin/student/add");
                return;
            }

            // Parse optional numeric fields
            int classId = (classIdStr != null && !classIdStr.isEmpty()) ? Integer.parseInt(classIdStr) : 0;
            int parentId = (parentIdStr != null && !parentIdStr.isEmpty()) ? Integer.parseInt(parentIdStr) : 0;

            // Parse date
            java.sql.Date dateOfBirth = java.sql.Date.valueOf(dateOfBirthStr);

            // Create student object
            Student student = new Student(firstName, lastName, dateOfBirth, gender,
                                        address, emergencyContact, emergencyPhone, classId, parentId);

            // Save to database
            boolean success = studentDAO.addStudent(student);

            if (success) {
                request.getSession().setAttribute("successMessage",
                    "Student " + firstName + " " + lastName + " has been successfully added!");
                response.sendRedirect(request.getContextPath() + "/admin/students");
            } else {
                request.getSession().setAttribute("errorMessage", "Failed to add student. Please try again.");
                response.sendRedirect(request.getContextPath() + "/admin/student/add");
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("errorMessage", "An error occurred: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/admin/student/add");
        }
    }

    private void addTeacher(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // Parse form parameters
            String firstName = request.getParameter("firstName");
            String lastName = request.getParameter("lastName");
            String phone = request.getParameter("phone");
            String email = request.getParameter("email");
            String qualification = request.getParameter("qualification");
            String department = request.getParameter("department");
            String salaryStr = request.getParameter("salary");
            String username = request.getParameter("username");
            String password = request.getParameter("password");

            // Validate required fields
            if (firstName == null || lastName == null || email == null ||
                qualification == null || department == null || username == null || password == null) {
                request.getSession().setAttribute("errorMessage", "Required fields are missing.");
                response.sendRedirect(request.getContextPath() + "/admin/teacher/add");
                return;
            }

            // Parse salary
            double salary = 0.0;
            if (salaryStr != null && !salaryStr.isEmpty()) {
                salary = Double.parseDouble(salaryStr);
            }

            // First create user account
            String hashedPassword = org.mindrot.jbcrypt.BCrypt.hashpw(password, org.mindrot.jbcrypt.BCrypt.gensalt());
            User user = new User(username, email, hashedPassword, "TEACHER");

            boolean userCreated = userDAO.createUser(user);

            if (userCreated) {
                // Then create teacher profile
                Teacher teacher = new Teacher(user.getUserId(), firstName, lastName, phone, email,
                                            qualification, department, salary);

                boolean teacherCreated = teacherDAO.addTeacher(teacher);

                if (teacherCreated) {
                    request.getSession().setAttribute("successMessage",
                        "Teacher " + firstName + " " + lastName + " has been successfully added!");
                    response.sendRedirect(request.getContextPath() + "/admin/teachers");
                } else {
                    // Rollback user creation if teacher creation fails
                    // userDAO.deleteUser(user.getUserId()); // Implement if needed
                    request.getSession().setAttribute("errorMessage", "Failed to create teacher profile.");
                    response.sendRedirect(request.getContextPath() + "/admin/teacher/add");
                }
            } else {
                request.getSession().setAttribute("errorMessage", "Failed to create user account. Username or email may already exist.");
                response.sendRedirect(request.getContextPath() + "/admin/teacher/add");
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("errorMessage", "An error occurred: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/admin/teacher/add");
        }
    }

    private void addClass(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // Parse form parameters
            String className = request.getParameter("className");
            String grade = request.getParameter("grade");
            String teacherIdStr = request.getParameter("teacherId");
            String capacityStr = request.getParameter("capacity");
            String description = request.getParameter("description");

            // Validate required fields
            if (className == null || grade == null) {
                request.getSession().setAttribute("errorMessage", "Class name and grade are required.");
                response.sendRedirect(request.getContextPath() + "/admin/class/add");
                return;
            }

            // Parse optional numeric fields
            int teacherId = (teacherIdStr != null && !teacherIdStr.isEmpty()) ? Integer.parseInt(teacherIdStr) : 0;
            int capacity = (capacityStr != null && !capacityStr.isEmpty()) ? Integer.parseInt(capacityStr) : 30;

            // Create class object
            SchoolClass schoolClass = new SchoolClass();
            schoolClass.setClassName(className);
            schoolClass.setGrade(grade);
            if (teacherId > 0) {
                schoolClass.setTeacherId(teacherId);
            }
            schoolClass.setCapacity(capacity);
            schoolClass.setDescription(description);
            schoolClass.setActive(true);

            // Save to database
            boolean success = classDAO.addClass(schoolClass);

            if (success) {
                request.getSession().setAttribute("successMessage",
                    "Class " + className + " has been successfully created!");
                response.sendRedirect(request.getContextPath() + "/admin/classes");
            } else {
                request.getSession().setAttribute("errorMessage", "Failed to create class. Please try again.");
                response.sendRedirect(request.getContextPath() + "/admin/class/add");
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("errorMessage", "An error occurred: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/admin/class/add");
        }
    }

    private void addSubject(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // Parse form parameters
            String subjectName = request.getParameter("subjectName");
            String subjectCode = request.getParameter("subjectCode");
            String description = request.getParameter("description");
            String creditsStr = request.getParameter("credits");
            String grade = request.getParameter("grade");

            // Validate required fields
            if (subjectName == null || subjectCode == null) {
                request.getSession().setAttribute("errorMessage", "Subject name and code are required.");
                response.sendRedirect(request.getContextPath() + "/admin/subject/add");
                return;
            }

            // Parse optional numeric fields
            int credits = (creditsStr != null && !creditsStr.isEmpty()) ? Integer.parseInt(creditsStr) : 1;

            // Create subject object
            Subject subject = new Subject();
            subject.setSubjectName(subjectName);
            subject.setSubjectCode(subjectCode.toUpperCase()); // Store in uppercase for consistency
            subject.setDescription(description);
            subject.setCredits(credits);
            subject.setGrade(grade);
            subject.setActive(true);

            // Save to database
            boolean success = subjectDAO.addSubject(subject);

            if (success) {
                request.getSession().setAttribute("successMessage",
                    "Subject " + subjectName + " has been successfully created!");
                response.sendRedirect(request.getContextPath() + "/admin/subjects");
            } else {
                request.getSession().setAttribute("errorMessage", "Failed to create subject. Subject code may already exist.");
                response.sendRedirect(request.getContextPath() + "/admin/subject/add");
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("errorMessage", "An error occurred: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/admin/subject/add");
        }
    }

    private void updateStudent(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // Parse form parameters
            String studentIdStr = request.getParameter("studentId");
            String firstName = request.getParameter("firstName");
            String lastName = request.getParameter("lastName");
            String dateOfBirthStr = request.getParameter("dateOfBirth");
            String gender = request.getParameter("gender");
            String address = request.getParameter("address");
            String emergencyContact = request.getParameter("emergencyContact");
            String emergencyPhone = request.getParameter("emergencyPhone");
            String classIdStr = request.getParameter("classId");
            String parentIdStr = request.getParameter("parentId");

            // Validate required fields
            if (studentIdStr == null || firstName == null || lastName == null ||
                dateOfBirthStr == null || gender == null) {
                request.getSession().setAttribute("errorMessage", "Required fields are missing.");
                response.sendRedirect(request.getContextPath() + "/admin/students");
                return;
            }

            int studentId = Integer.parseInt(studentIdStr);

            // Get existing student
            Student student = studentDAO.getStudentById(studentId);
            if (student == null) {
                request.getSession().setAttribute("errorMessage", "Student not found.");
                response.sendRedirect(request.getContextPath() + "/admin/students");
                return;
            }

            // Update student object
            student.setFirstName(firstName);
            student.setLastName(lastName);
            student.setDateOfBirth(java.sql.Date.valueOf(dateOfBirthStr));
            student.setGender(gender);
            student.setAddress(address);
            student.setEmergencyContact(emergencyContact);
            student.setEmergencyPhone(emergencyPhone);

            // Parse optional numeric fields
            if (classIdStr != null && !classIdStr.isEmpty()) {
                student.setClassId(Integer.parseInt(classIdStr));
            } else {
                student.setClassId(0);
            }

            if (parentIdStr != null && !parentIdStr.isEmpty()) {
                student.setParentId(Integer.parseInt(parentIdStr));
            } else {
                student.setParentId(0);
            }

            // Update in database
            boolean success = studentDAO.updateStudent(student);

            if (success) {
                request.getSession().setAttribute("successMessage",
                    "Student " + firstName + " " + lastName + " has been successfully updated!");
            } else {
                request.getSession().setAttribute("errorMessage", "Failed to update student. Please try again.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("errorMessage", "An error occurred: " + e.getMessage());
        }

        response.sendRedirect(request.getContextPath() + "/admin/students");
    }

    private void updateTeacher(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // Parse form parameters
            String teacherIdStr = request.getParameter("teacherId");
            String firstName = request.getParameter("firstName");
            String lastName = request.getParameter("lastName");
            String phone = request.getParameter("phone");
            String email = request.getParameter("email");
            String qualification = request.getParameter("qualification");
            String department = request.getParameter("department");
            String salaryStr = request.getParameter("salary");

            // Validate required fields
            if (teacherIdStr == null || firstName == null || lastName == null ||
                email == null || qualification == null || department == null) {
                request.getSession().setAttribute("errorMessage", "Required fields are missing.");
                response.sendRedirect(request.getContextPath() + "/admin/teachers");
                return;
            }

            int teacherId = Integer.parseInt(teacherIdStr);

            // Get existing teacher
            Teacher teacher = teacherDAO.getTeacherById(teacherId);
            if (teacher == null) {
                request.getSession().setAttribute("errorMessage", "Teacher not found.");
                response.sendRedirect(request.getContextPath() + "/admin/teachers");
                return;
            }

            // Update teacher object
            teacher.setFirstName(firstName);
            teacher.setLastName(lastName);
            teacher.setPhone(phone);
            teacher.setEmail(email);
            teacher.setQualification(qualification);
            teacher.setDepartment(department);

            // Parse salary
            if (salaryStr != null && !salaryStr.isEmpty()) {
                teacher.setSalary(Double.parseDouble(salaryStr));
            }

            // Update in database
            boolean success = teacherDAO.updateTeacher(teacher);

            if (success) {
                request.getSession().setAttribute("successMessage",
                    "Teacher " + firstName + " " + lastName + " has been successfully updated!");
            } else {
                request.getSession().setAttribute("errorMessage", "Failed to update teacher. Please try again.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("errorMessage", "An error occurred: " + e.getMessage());
        }

        response.sendRedirect(request.getContextPath() + "/admin/teachers");
    }

    private void deleteStudent(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String studentIdParam = request.getParameter("id");
            if (studentIdParam != null && !studentIdParam.trim().isEmpty()) {
                int studentId = Integer.parseInt(studentIdParam);
                boolean success = studentDAO.deleteStudent(studentId);

                if (success) {
                    request.getSession().setAttribute("successMessage", "Student deleted successfully!");
                } else {
                    request.getSession().setAttribute("errorMessage", "Failed to delete student.");
                }
            } else {
                request.getSession().setAttribute("errorMessage", "Invalid student ID.");
            }
        } catch (NumberFormatException e) {
            request.getSession().setAttribute("errorMessage", "Invalid student ID format.");
        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("errorMessage", "Error deleting student: " + e.getMessage());
        }
        response.sendRedirect(request.getContextPath() + "/admin/students");
    }

    private void deleteTeacher(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String teacherIdParam = request.getParameter("id");
            if (teacherIdParam != null && !teacherIdParam.trim().isEmpty()) {
                int teacherId = Integer.parseInt(teacherIdParam);
                boolean success = teacherDAO.deleteTeacher(teacherId);

                if (success) {
                    request.getSession().setAttribute("successMessage", "Teacher deleted successfully!");
                } else {
                    request.getSession().setAttribute("errorMessage", "Failed to delete teacher.");
                }
            } else {
                request.getSession().setAttribute("errorMessage", "Invalid teacher ID.");
            }
        } catch (NumberFormatException e) {
            request.getSession().setAttribute("errorMessage", "Invalid teacher ID format.");
        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("errorMessage", "Error deleting teacher: " + e.getMessage());
        }
        response.sendRedirect(request.getContextPath() + "/admin/teachers");
    }


    private void showStudentProgress(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String studentIdParam = request.getParameter("id");
        if (studentIdParam != null && !studentIdParam.trim().isEmpty()) {
            int studentId = Integer.parseInt(studentIdParam);
            Student student = studentDAO.getStudentById(studentId);

            if (student != null) {
                // Get student's grades
                List<Grade> grades = gradeDAO.getGradesByStudent(studentId);

                request.setAttribute("student", student);
                request.setAttribute("grades", grades);
                request.getRequestDispatcher("/WEB-INF/views/admin/student-progress.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/admin/students");
            }
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/students");
        }
    }

    private void updateClass(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String classIdStr = request.getParameter("classId");
            String className = request.getParameter("className");
            String grade = request.getParameter("grade");
            String teacherIdStr = request.getParameter("teacherId");
            String capacityStr = request.getParameter("capacity");
            String description = request.getParameter("description");

            if (classIdStr == null || className == null || grade == null) {
                request.getSession().setAttribute("errorMessage", "Required fields are missing.");
                response.sendRedirect(request.getContextPath() + "/admin/classes");
                return;
            }

            int classId = Integer.parseInt(classIdStr);
            SchoolClass schoolClass = classDAO.getClassById(classId);

            if (schoolClass == null) {
                request.getSession().setAttribute("errorMessage", "Class not found.");
                response.sendRedirect(request.getContextPath() + "/admin/classes");
                return;
            }

            schoolClass.setClassName(className);
            schoolClass.setGrade(grade);

            if (teacherIdStr != null && !teacherIdStr.isEmpty()) {
                schoolClass.setTeacherId(Integer.parseInt(teacherIdStr));
            }

            if (capacityStr != null && !capacityStr.isEmpty()) {
                schoolClass.setCapacity(Integer.parseInt(capacityStr));
            }

            schoolClass.setDescription(description);

            boolean success = classDAO.updateClass(schoolClass);

            if (success) {
                request.getSession().setAttribute("successMessage", "Class updated successfully!");
            } else {
                request.getSession().setAttribute("errorMessage", "Failed to update class.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("errorMessage", "Error updating class: " + e.getMessage());
        }
        response.sendRedirect(request.getContextPath() + "/admin/classes");
    }

    private void updateSubject(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String subjectIdStr = request.getParameter("subjectId");
            String subjectName = request.getParameter("subjectName");
            String subjectCode = request.getParameter("subjectCode");
            String description = request.getParameter("description");
            String creditsStr = request.getParameter("credits");
            String grade = request.getParameter("grade");

            if (subjectIdStr == null || subjectName == null || subjectCode == null) {
                request.getSession().setAttribute("errorMessage", "Required fields are missing.");
                response.sendRedirect(request.getContextPath() + "/admin/subjects");
                return;
            }

            int subjectId = Integer.parseInt(subjectIdStr);
            Subject subject = subjectDAO.getSubjectById(subjectId);

            if (subject == null) {
                request.getSession().setAttribute("errorMessage", "Subject not found.");
                response.sendRedirect(request.getContextPath() + "/admin/subjects");
                return;
            }

            subject.setSubjectName(subjectName);
            subject.setSubjectCode(subjectCode.toUpperCase());
            subject.setDescription(description);
            subject.setGrade(grade);

            if (creditsStr != null && !creditsStr.isEmpty()) {
                subject.setCredits(Integer.parseInt(creditsStr));
            }

            boolean success = subjectDAO.updateSubject(subject);

            if (success) {
                request.getSession().setAttribute("successMessage", "Subject updated successfully!");
            } else {
                request.getSession().setAttribute("errorMessage", "Failed to update subject.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("errorMessage", "Error updating subject: " + e.getMessage());
        }
        response.sendRedirect(request.getContextPath() + "/admin/subjects");
    }

    private void deleteClass(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String classIdParam = request.getParameter("id");
            if (classIdParam != null && !classIdParam.trim().isEmpty()) {
                int classId = Integer.parseInt(classIdParam);
                boolean success = classDAO.deleteClass(classId);

                if (success) {
                    request.getSession().setAttribute("successMessage", "Class deleted successfully!");
                } else {
                    request.getSession().setAttribute("errorMessage", "Failed to delete class.");
                }
            } else {
                request.getSession().setAttribute("errorMessage", "Invalid class ID.");
            }
        } catch (NumberFormatException e) {
            request.getSession().setAttribute("errorMessage", "Invalid class ID format.");
        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("errorMessage", "Error deleting class: " + e.getMessage());
        }
        response.sendRedirect(request.getContextPath() + "/admin/classes");
    }

    private void deleteSubject(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String subjectIdParam = request.getParameter("id");
            if (subjectIdParam != null && !subjectIdParam.trim().isEmpty()) {
                int subjectId = Integer.parseInt(subjectIdParam);
                boolean success = subjectDAO.deleteSubject(subjectId);

                if (success) {
                    request.getSession().setAttribute("successMessage", "Subject deleted successfully!");
                } else {
                    request.getSession().setAttribute("errorMessage", "Failed to delete subject.");
                }
            } else {
                request.getSession().setAttribute("errorMessage", "Invalid subject ID.");
            }
        } catch (NumberFormatException e) {
            request.getSession().setAttribute("errorMessage", "Invalid subject ID format.");
        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("errorMessage", "Error deleting subject: " + e.getMessage());
        }
        response.sendRedirect(request.getContextPath() + "/admin/subjects");
    }

    private void showAddGradeForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Load classes, subjects for the form
        List<SchoolClass> classes = classDAO.getAllClasses();
        List<Subject> subjects = subjectDAO.getAllSubjects();

        request.setAttribute("classes", classes);
        request.setAttribute("subjects", subjects);

        // If class is pre-selected, load its students
        String classIdParam = request.getParameter("classId");
        if (classIdParam != null && !classIdParam.isEmpty()) {
            int classId = Integer.parseInt(classIdParam);
            List<Student> students = studentDAO.getStudentsByClass(classId);
            request.setAttribute("students", students);
        }

        request.getRequestDispatcher("/WEB-INF/views/admin/add-grade.jsp").forward(request, response);
    }

    private void showEditGradeForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String gradeIdParam = request.getParameter("id");
        if (gradeIdParam != null && !gradeIdParam.trim().isEmpty()) {
            int gradeId = Integer.parseInt(gradeIdParam);
            Grade grade = gradeDAO.getGradeById(gradeId);

            if (grade != null) {
                List<SchoolClass> classes = classDAO.getAllClasses();
                List<Subject> subjects = subjectDAO.getAllSubjects();
                List<Student> students = studentDAO.getStudentsByClass(grade.getClassId());

                request.setAttribute("grade", grade);
                request.setAttribute("classes", classes);
                request.setAttribute("subjects", subjects);
                request.setAttribute("students", students);
                request.getRequestDispatcher("/WEB-INF/views/admin/edit-grade.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/admin/grades");
            }
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/grades");
        }
    }

    private void addGrade(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("========== ADD GRADE REQUEST ==========");

        try {
            // Step 1: Get all parameters
            String studentIdStr = request.getParameter("studentId");
            String subjectIdStr = request.getParameter("subjectId");
            String classIdStr = request.getParameter("classId");
            String marksStr = request.getParameter("marks");
            String totalMarksStr = request.getParameter("totalMarks");
            String examType = request.getParameter("examType");
            String term = request.getParameter("term");
            String comments = request.getParameter("comments");

            System.out.println("Parameters received:");
            System.out.println("  studentId: " + studentIdStr);
            System.out.println("  subjectId: " + subjectIdStr);
            System.out.println("  classId: " + classIdStr);
            System.out.println("  marks: " + marksStr);
            System.out.println("  totalMarks: " + totalMarksStr);
            System.out.println("  examType: " + examType);
            System.out.println("  term: " + term);

            // Step 2: Validate required fields
            if (studentIdStr == null || studentIdStr.isEmpty()) {
                String error = "ERROR: Student ID is missing";
                System.err.println(error);
                request.getSession().setAttribute("errorMessage", "Student is required. Please select a student.");
                response.sendRedirect(request.getContextPath() + "/admin/grade/add");
                return;
            }

            if (subjectIdStr == null || subjectIdStr.isEmpty()) {
                String error = "ERROR: Subject ID is missing";
                System.err.println(error);
                request.getSession().setAttribute("errorMessage", "Subject is required. Please select a subject.");
                response.sendRedirect(request.getContextPath() + "/admin/grade/add");
                return;
            }

            if (classIdStr == null || classIdStr.isEmpty()) {
                String error = "ERROR: Class ID is missing";
                System.err.println(error);
                request.getSession().setAttribute("errorMessage", "Class is required. Please select a class.");
                response.sendRedirect(request.getContextPath() + "/admin/grade/add");
                return;
            }

            if (marksStr == null || marksStr.isEmpty()) {
                String error = "ERROR: Marks are missing";
                System.err.println(error);
                request.getSession().setAttribute("errorMessage", "Marks are required.");
                response.sendRedirect(request.getContextPath() + "/admin/grade/add");
                return;
            }

            if (totalMarksStr == null || totalMarksStr.isEmpty()) {
                String error = "ERROR: Total marks are missing";
                System.err.println(error);
                request.getSession().setAttribute("errorMessage", "Total marks are required.");
                response.sendRedirect(request.getContextPath() + "/admin/grade/add");
                return;
            }

            if (examType == null || examType.isEmpty()) {
                String error = "ERROR: Exam type is missing";
                System.err.println(error);
                request.getSession().setAttribute("errorMessage", "Exam type is required.");
                response.sendRedirect(request.getContextPath() + "/admin/grade/add");
                return;
            }

            if (term == null || term.isEmpty()) {
                String error = "ERROR: Term is missing";
                System.err.println(error);
                request.getSession().setAttribute("errorMessage", "Term is required.");
                response.sendRedirect(request.getContextPath() + "/admin/grade/add");
                return;
            }

            // Step 3: Parse numeric values
            int studentId, subjectId, classId;
            double marks, totalMarks;

            try {
                studentId = Integer.parseInt(studentIdStr);
                System.out.println("Parsed studentId: " + studentId);
            } catch (NumberFormatException e) {
                String error = "ERROR: Invalid student ID format: " + studentIdStr;
                System.err.println(error);
                request.getSession().setAttribute("errorMessage", "Invalid student ID.");
                response.sendRedirect(request.getContextPath() + "/admin/grade/add");
                return;
            }

            try {
                subjectId = Integer.parseInt(subjectIdStr);
                System.out.println("Parsed subjectId: " + subjectId);
            } catch (NumberFormatException e) {
                String error = "ERROR: Invalid subject ID format: " + subjectIdStr;
                System.err.println(error);
                request.getSession().setAttribute("errorMessage", "Invalid subject ID.");
                response.sendRedirect(request.getContextPath() + "/admin/grade/add");
                return;
            }

            try {
                classId = Integer.parseInt(classIdStr);
                System.out.println("Parsed classId: " + classId);
            } catch (NumberFormatException e) {
                String error = "ERROR: Invalid class ID format: " + classIdStr;
                System.err.println(error);
                request.getSession().setAttribute("errorMessage", "Invalid class ID.");
                response.sendRedirect(request.getContextPath() + "/admin/grade/add");
                return;
            }

            try {
                marks = Double.parseDouble(marksStr);
                System.out.println("Parsed marks: " + marks);
            } catch (NumberFormatException e) {
                String error = "ERROR: Invalid marks format: " + marksStr;
                System.err.println(error);
                request.getSession().setAttribute("errorMessage", "Invalid marks value.");
                response.sendRedirect(request.getContextPath() + "/admin/grade/add");
                return;
            }

            try {
                totalMarks = Double.parseDouble(totalMarksStr);
                System.out.println("Parsed totalMarks: " + totalMarks);
            } catch (NumberFormatException e) {
                String error = "ERROR: Invalid total marks format: " + totalMarksStr;
                System.err.println(error);
                request.getSession().setAttribute("errorMessage", "Invalid total marks value.");
                response.sendRedirect(request.getContextPath() + "/admin/grade/add");
                return;
            }

            // Step 4: Validate marks range
            if (marks < 0) {
                String error = "ERROR: Marks cannot be negative: " + marks;
                System.err.println(error);
                request.getSession().setAttribute("errorMessage", "Marks cannot be negative.");
                response.sendRedirect(request.getContextPath() + "/admin/grade/add?classId=" + classId);
                return;
            }

            if (marks > totalMarks) {
                String error = "ERROR: Marks (" + marks + ") exceed total marks (" + totalMarks + ")";
                System.err.println(error);
                request.getSession().setAttribute("errorMessage",
                    "Marks obtained (" + marks + ") cannot exceed total marks (" + totalMarks + ").");
                response.sendRedirect(request.getContextPath() + "/admin/grade/add?classId=" + classId);
                return;
            }

            System.out.println("All validations passed. Creating grade object...");

            // Step 5: Create grade object
            Grade grade = new Grade();
            grade.setStudentId(studentId);
            grade.setSubjectId(subjectId);
            grade.setClassId(classId);
            grade.setMarks(marks);
            grade.setTotalMarks(totalMarks);
            grade.setExamType(examType);
            grade.setTerm(term);
            grade.setComments(comments != null ? comments : "");

            System.out.println("Grade object created: " + grade);

            // Step 6: Save to database
            System.out.println("Attempting to save grade to database...");
            try {
                boolean success = gradeDAO.addGrade(grade);
                System.out.println("Database save result: " + success);

                if (success) {
                    System.out.println("SUCCESS: Grade added successfully!");
                    request.getSession().setAttribute("successMessage", "Grade added successfully!");
                    response.sendRedirect(request.getContextPath() + "/admin/grades?classId=" + classId);
                } else {
                    String error = "ERROR: Database returned false - Grade was not saved.";
                    System.err.println(error);
                    request.getSession().setAttribute("errorMessage",
                        "Failed to save grade. The database operation did not complete. Please try again or contact support.");
                    response.sendRedirect(request.getContextPath() + "/admin/grade/add?classId=" + classId);
                }
            } catch (SQLException sqlEx) {
                // SQL Exception from database with user-friendly message
                String error = "SQL EXCEPTION while saving grade: " + sqlEx.getMessage();
                System.err.println(error);
                System.err.println("SQL State: " + sqlEx.getSQLState());
                System.err.println("Error Code: " + sqlEx.getErrorCode());

                request.getSession().setAttribute("errorMessage",
                    "Database Error: " + sqlEx.getMessage());
                response.sendRedirect(request.getContextPath() + "/admin/grade/add?classId=" + classId);
            }

        } catch (NumberFormatException e) {
            String error = "ERROR: Number format exception: " + e.getMessage();
            System.err.println(error);
            e.printStackTrace();
            request.getSession().setAttribute("errorMessage",
                "Invalid number format: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/admin/grade/add");

        } catch (Exception e) {
            String error = "ERROR: Unexpected exception: " + e.getClass().getName() + " - " + e.getMessage();
            System.err.println(error);
            e.printStackTrace();
            request.getSession().setAttribute("errorMessage",
                "System error while adding grade: " + e.getMessage() + ". Check server logs for details.");
            response.sendRedirect(request.getContextPath() + "/admin/grade/add");
        }

        System.out.println("========== END ADD GRADE REQUEST ==========");
    }

    private void updateGrade(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String gradeIdStr = request.getParameter("gradeId");
            String studentIdStr = request.getParameter("studentId");
            String subjectIdStr = request.getParameter("subjectId");
            String classIdStr = request.getParameter("classId");
            String marksStr = request.getParameter("marks");
            String totalMarksStr = request.getParameter("totalMarks");
            String examType = request.getParameter("examType");
            String term = request.getParameter("term");
            String comments = request.getParameter("comments");

            if (gradeIdStr == null || studentIdStr == null || subjectIdStr == null ||
                classIdStr == null || marksStr == null || totalMarksStr == null ||
                examType == null || term == null) {
                request.getSession().setAttribute("errorMessage", "Required fields are missing.");
                response.sendRedirect(request.getContextPath() + "/admin/grades");
                return;
            }

            int gradeId = Integer.parseInt(gradeIdStr);
            Grade grade = gradeDAO.getGradeById(gradeId);

            if (grade == null) {
                request.getSession().setAttribute("errorMessage", "Grade not found.");
                response.sendRedirect(request.getContextPath() + "/admin/grades");
                return;
            }

            int studentId = Integer.parseInt(studentIdStr);
            int subjectId = Integer.parseInt(subjectIdStr);
            int classId = Integer.parseInt(classIdStr);
            double marks = Double.parseDouble(marksStr);
            double totalMarks = Double.parseDouble(totalMarksStr);

            // Validate marks are within range
            if (marks < 0 || marks > totalMarks) {
                request.getSession().setAttribute("errorMessage",
                    "Invalid marks: Marks obtained cannot be negative or exceed total marks.");
                response.sendRedirect(request.getContextPath() + "/admin/grade/edit?id=" + gradeId);
                return;
            }

            // GRADE LEVEL VALIDATION
            // Get the student to find their class
            Student student = studentDAO.getStudentById(studentId);
            if (student == null) {
                request.getSession().setAttribute("errorMessage", "Student not found.");
                response.sendRedirect(request.getContextPath() + "/admin/grades");
                return;
            }

            // Get the subject to check its grade level
            Subject subject = subjectDAO.getSubjectById(subjectId);
            if (subject == null) {
                request.getSession().setAttribute("errorMessage", "Subject not found.");
                response.sendRedirect(request.getContextPath() + "/admin/grades");
                return;
            }

            // Only validate grade level if both student has a class AND subject has a specific grade
            if (student.getClassId() > 0 && subject.getGrade() != null && !subject.getGrade().trim().isEmpty()) {
                // Get the student's class to find their grade level
                SchoolClass studentClass = classDAO.getClassById(student.getClassId());
                if (studentClass != null) {
                    String studentGrade = studentClass.getGrade();
                    String subjectGrade = subject.getGrade();

                    if (!subjectGrade.equalsIgnoreCase(studentGrade)) {
                        request.getSession().setAttribute("errorMessage",
                            String.format("Grade level mismatch: Student %s %s is in grade '%s', but subject '%s' is for grade '%s'. " +
                                         "You can only assign grades for subjects that match the student's grade level.",
                                         student.getFirstName(), student.getLastName(),
                                         studentGrade, subject.getSubjectName(), subjectGrade));
                        response.sendRedirect(request.getContextPath() + "/admin/grade/edit?id=" + gradeId);
                        return;
                    }
                }
            }

            grade.setStudentId(studentId);
            grade.setSubjectId(subjectId);
            grade.setClassId(classId);
            grade.setMarks(marks);
            grade.setTotalMarks(totalMarks);
            grade.setExamType(examType);
            grade.setTerm(term);
            grade.setComments(comments);

            boolean success = gradeDAO.updateGrade(grade);

            if (success) {
                request.getSession().setAttribute("successMessage", "Grade updated successfully!");
            } else {
                request.getSession().setAttribute("errorMessage", "Failed to update grade.");
            }

            response.sendRedirect(request.getContextPath() + "/admin/grades?classId=" + grade.getClassId());
        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("errorMessage", "Error updating grade: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/admin/grades");
        }
    }

    private void deleteGrade(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String gradeIdParam = request.getParameter("id");
            String classIdParam = request.getParameter("classId");

            if (gradeIdParam != null && !gradeIdParam.trim().isEmpty()) {
                int gradeId = Integer.parseInt(gradeIdParam);
                boolean success = gradeDAO.deleteGrade(gradeId);

                if (success) {
                    request.getSession().setAttribute("successMessage", "Grade deleted successfully!");
                } else {
                    request.getSession().setAttribute("errorMessage", "Failed to delete grade.");
                }
            } else {
                request.getSession().setAttribute("errorMessage", "Invalid grade ID.");
            }

            String redirectUrl = request.getContextPath() + "/admin/grades";
            if (classIdParam != null && !classIdParam.trim().isEmpty()) {
                redirectUrl += "?classId=" + classIdParam;
            }
            response.sendRedirect(redirectUrl);
        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("errorMessage", "Error deleting grade: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/admin/grades");
        }
    }

    private void handleException(Exception e, HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Print full stack trace to server/IDE console for debugging
        System.err.println("===============================================");
        System.err.println("ERROR in AdminServlet:");
        System.err.println("Request URI: " + request.getRequestURI());
        System.err.println("PathInfo: " + request.getPathInfo());
        System.err.println("Method: " + request.getMethod());
        e.printStackTrace();
        System.err.println("===============================================");

        // Attach a friendly message for the UI
        request.setAttribute("errorMessage", "Internal server error: " + e.getMessage());
        request.setAttribute("errorDetails", e.getClass().getName());

        // Try forwarding to an error JSP
        try {
            request.getRequestDispatcher("/error/500.jsp").forward(request, response);
        } catch (Exception ex) {
            // If forwarding fails, send a simple error response
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                "Internal server error: " + e.getMessage());
        }
    }
}
