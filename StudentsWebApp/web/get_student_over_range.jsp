<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Mark Range Filter</title>
    <link rel="stylesheet" href="css/styles.css">
    <script src="js/script.js" defer></script>
</head>
<body>
<div class="container">
    <h1>Filter by Mark Range</h1>
    <p>Enter minimum and maximum mark (0–100):</p>
    <form action="GetMarkOverRangeServlet.do" method="POST">
        <table>
            <tr><td>Minimum Mark:</td><td><input type="text" name="minMark" required/></td></tr>
            <tr><td>Maximum Mark:</td><td><input type="text" name="maxMark" required/></td></tr>
            <tr><td></td><td><input type="submit" value="Get Details"/></td></tr>
        </table>
    </form>
    <ul><li><a href="lecturer_menu.jsp">Back to Lecturer Menu</a></li></ul>
</div>
</body>
</html>