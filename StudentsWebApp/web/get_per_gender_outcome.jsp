<%-- 
    Document   : get_per_gender_outcome
    Created on : Apr 21, 2026, 1:18:17 AM
    Author     : Administrator
--%>

<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.Date"%>
<%@page import="java.util.List"%>
<%@page import="za.ac.tut.model.entity.Student"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Students by Gender</title>
        <link rel="stylesheet" href="css/styles.css">
        <script src="js/script.js" defer></script>
    </head>
    <body>
        <div class="container">
            <h1>👥 Student Records by Gender</h1>
            <%
                List<Student> students = (List<Student>) request.getAttribute("students");
                if (students == null || students.isEmpty()) {
            %>
                <div class="error-message">No students found for the selected gender.</div>
            <%
                } else {
            %>
                <p>Below are the student details for the selected gender:</p>
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Date of Birth</th>
                            <th>Gender</th>
                            <th>Mark Obtained</th>
                            <th>Creation Date</th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                        for (Student s : students) {
                            Long id = s.getId();
                            String name = s.getName();
                            Date dob = s.getDob();
                            String dateOfBirth = sdf.format(dob);
                            Character gender = s.getGender();
                            Integer markObtained = s.getMarkObtained();
                            Date creationDate = s.getCreationDate();
                            String creationDateStr = sdf.format(creationDate);
                    %>
                        <tr>
                            <td data-label="ID"><%= id %></td>
                            <td data-label="Name"><%= name %></td>
                            <td data-label="Date of Birth"><%= dateOfBirth %></td>
                            <td data-label="Gender"><%= gender %></td>
                            <td data-label="Mark Obtained"><%= markObtained %></td>
                            <td data-label="Creation Date"><%= creationDateStr %></td>
                        </tr>
                    <%
                        }
                    %>
                    </tbody>
                </table>
            <%
                }
            %>
            <br>
            <ul>
                <li><a href="get_records_per_gender.jsp">🔁 Select another gender</a></li>
                <li><a href="lecturer_menu.jsp">👨‍🏫 Lecturer Menu</a></li>
                <li><a href="index.html">🏠 Home</a></li>
            </ul>
        </div>
    </body>
</html>