<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Student Outcome</title>
    <link rel="stylesheet" href="css/styles.css">
    <script src="js/script.js" defer></script>
</head>
<body>
<div class="container">
    <h1>✅ Student Added</h1>
    <%
        Long id = (Long) request.getAttribute("id");
        String name = (String) request.getAttribute("name");
    %>
    <div class="success-message">
        Student Number <strong><%=id%></strong> of <strong><%=name%></strong> has been successfully added to the list.
    </div>
    <ul>
        <li><a href="add_student.jsp">Add Another Student</a></li>
        <li><a href="tutor_menu.jsp">Tutor Menu</a></li>
        <li><a href="index.html">Home</a></li>
    </ul>
</div>
</body>
</html>