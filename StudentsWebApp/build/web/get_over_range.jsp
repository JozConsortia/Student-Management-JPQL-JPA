<%-- 
    Document   : get_over_range
    Created on : Apr 21, 2026, 1:56:59 AM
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
        <title>get over range outcome</title>
    </head>
    <body>
        <h1>Get Student over range outcome</h1>
        <%
            Integer minMark = (Integer) request.getAttribute("minMark");
            Integer maxMark = (Integer) request.getAttribute("maxMark");
            List<Student> students = (List<Student>)request.getAttribute("students");
            Integer count = students.size();
        %>
        <%
            if(count > 0){
                %>
                <p>
                    There are <b><%=count%></b> Students int the range of <b><%=minMark%></b> and <b><%=maxMark%></b>.<br>
                    Below are the details.
                </p>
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
            <%
                }else{
                %>
                <p>
                    There are no student in the range provided.
                </p>
                <%
                }
            %>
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
