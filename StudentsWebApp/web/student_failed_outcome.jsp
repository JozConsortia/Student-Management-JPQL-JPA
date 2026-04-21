<%-- 
    Document   : student_failed_outcome
    Created on : Apr 21, 2026, 1:42:51 AM
    Author     : Administrator
--%>

<%@page import="java.util.Date"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.List"%>
<%@page import="za.ac.tut.model.entity.Student"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Student Failed Page</title>
    </head>
    <body>
        <h1>Get Student who Failed</h1>
        <%
            List<Student> students = (List<Student>) request.getAttribute("students");
            Integer count = students.size();
        %>
         <table border="1">
                <th>ID</th>
                <th>Name</th>
                <th>Date Of Birth</th>
                <th>Gender</th>
                <th>Mark Obtained</th>
                <th>Creation Date</th>
                <%
                    for(int index = 0; index < students.size(); index++){
                        Student s = students.get(index);
                        Long id = s.getId();
                        String name = s.getName();
                        
                        Date dob = s.getDob();
                        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-mm-dd");
                        String dateOfBirth = sdf.format(dob);
                        
                        Character gender = s.getGender();
                        Integer markObtained = s.getMarkObtained();
                        
                        Date c = s.getCreationDate();
                        String creationDate = sdf.format(c);
                        %>
                <tr>
                    <td><%=id%></td>
                    <td><%=name%></td>
                    <td><%=dateOfBirth%></td>
                    <td><%=gender%></td>
                    <td><%=markObtained%></td>
                    <td><%=creationDate%></td>
                </tr>
                <%
                    }
                %>
        </table>
        <br>
        <ul>
            <li>
                <a href="index.html">Home</a>
            </li>
            <li>
                <a href="lecturer_menu.jsp">Lecturer</a>
            </li>
        </ul>
    </body>
</html>
