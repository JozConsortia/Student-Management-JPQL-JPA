<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Student</title>
    <link rel="stylesheet" href="css/styles.css">
    <script src="js/script.js" defer></script>
</head>
<body>
<div class="container">
    <h1>➕ Add Student</h1>
    <p>Add details of the student below:</p>
    <form action="AddServlet.do" method="POST">
        <table>
            <tr><td>ID:</td><td><input name="id" type="text" required/></td></tr>
            <tr><td>Name:</td><td><input name="name" type="text" required/></td></tr>
            <tr><td>Date Of birth:</td><td><input name="dob" type="date" required/></td></tr>
            <tr><td>Age:</td><td><input name="age" type="text" required/></td></tr>
            <tr><td>Gender:</td><td>
                <select name="gender">
                    <option value="F">Female</option>
                    <option value="M">Male</option>
                </select>
            </td></tr>
            <tr><td>Mark Obtained:</td><td><input type="text" name="markObtained" required/></td></tr>
            <tr><td></td><td><input type="submit" value="ADD STUDENT"/></td></tr>
        </table>
    </form>
    <ul><li><a href="tutor_menu.jsp">Back to Tutor Menu</a></li></ul>
</div>
</body>
</html>