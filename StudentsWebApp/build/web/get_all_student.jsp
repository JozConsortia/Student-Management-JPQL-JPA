<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Get All Students</title>
    <link rel="stylesheet" href="css/styles.css">
    <script src="js/script.js" defer></script>
</head>
<body>
<div class="container">
    <h1>Get All Students</h1>
    <p>Press the button below to fetch all student records.</p>
    <form action="GetAllStudentServlet.do" method="GET">
        <input type="submit" value="Get Students"/>
    </form>
    <ul><li><a href="tutor_menu.jsp">Back</a></li></ul>
</div>
</body>
</html>