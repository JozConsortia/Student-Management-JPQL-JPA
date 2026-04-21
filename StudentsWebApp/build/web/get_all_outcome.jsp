<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.Date"%>
<%@page import="java.util.List"%>
<%@page import="za.ac.tut.model.entity.Student"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>All Students</title>
    <link rel="stylesheet" href="css/styles.css">
    <script src="js/script.js" defer></script>
</head>
<body>
<div class="container">
    <h1>📋 All Students</h1>
    <%
        List<Student> students = (List<Student>) request.getAttribute("students");
    %>
    <p>Below are the details of all students:</p>
    <table class="data-table">
        <thead>
            <tr><th>ID</th><th>Name</th><th>DOB</th><th>Age</th><th>Gender</th><th>Mark</th><th>Creation Date</th></tr>
        </thead>
        <tbody>
        <%
            SimpleDateFormat format = new SimpleDateFormat("yyyy-MM-dd");
            for(Student s : students){
                Long id = s.getId();
                String name = s.getName();
                Integer age = s.getAge();
                Character gender = s.getGender();
                Integer mark = s.getMarkObtained();
                String dob = format.format(s.getDob());
                String created = format.format(s.getCreationDate());
        %>
            <tr>
                <td data-label="ID"><%=id%></td>
                <td data-label="Name"><%=name%></td>
                <td data-label="DOB"><%=dob%></td>
                <td data-label="Age"><%=age%></td>
                <td data-label="Gender"><%=gender%></td>
                <td data-label="Mark"><%=mark%></td>
                <td data-label="Created"><%=created%></td>
            </tr>
        <% } %>
        </tbody>
    </table>
    <ul><li><a href="tutor_menu.jsp">Tutor Menu</a></li><li><a href="index.html">Home</a></li></ul>
</div>
</body>
</html>