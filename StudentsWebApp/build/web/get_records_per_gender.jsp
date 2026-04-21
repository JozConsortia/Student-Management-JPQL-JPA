<%-- 
    Document   : get_records_per_gender
    Created on : Apr 21, 2026, 1:09:28 AM
    Author     : Administrator
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Get Statistics Per Gender</title>
        <link rel="stylesheet" href="css/styles.css">
        <script src="js/script.js" defer></script>
    </head>
    <body>
        <div class="container">
            <h1>📊 Get Student Statistics per Gender</h1>
            <p>Select a gender to retrieve all student records for that gender:</p>
            <form action="GetGenderServlet.do" method="POST">
                <table>
                    <tr>
                        <td>Gender:</td>
                        <td>
                            <select name="gender">
                                <option value="F">Female</option>
                                <option value="M">Male</option>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <td></td>
                        <td><input type="submit" value="Get Stat Per Gender"/></td>
                    </tr>
                </table>
            </form>
            <ul>
                <li><a href="lecturer_menu.jsp">⬅ Back to Lecturer Menu</a></li>
                <li><a href="index.html">🏠 Home</a></li>
            </ul>
        </div>
    </body>
</html>