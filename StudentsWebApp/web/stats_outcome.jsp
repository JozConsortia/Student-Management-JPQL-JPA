<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Test Statistics</title>
    <link rel="stylesheet" href="css/styles.css">
    <script src="js/script.js" defer></script>
</head>
<body>
<div class="container">
    <h1>📊 Test Statistics Outcome</h1>
    <%
        Long count = (Long)request.getAttribute("count");
        Integer maxMark = (Integer)request.getAttribute("maxMark");
        Integer minMark = (Integer)request.getAttribute("minMark");
        Long totFailed = (Long)request.getAttribute("totFailed");
        Long totPassed = (Long)request.getAttribute("totPassed");
        Double average = (Double)request.getAttribute("average");
    %>
    <table class="data-table">
        <tr><th>Metric</th><th>Value</th></tr>
        <tr><td>Total Students</td><td><%=count%></td></tr>
        <tr><td>Maximum Mark</td><td><%=maxMark%></td></tr>
        <tr><td>Minimum Mark</td><td><%=minMark%></td></tr>
        <tr><td>Passed</td><td><%=totPassed%></td></tr>
        <tr><td>Failed</td><td><%=totFailed%></td></tr>
        <tr><td>Average Mark</td><td><%=average%></td></tr>
    </table>
    <ul><li><a href="index.html">Home</a></li><li><a href="lecturer_menu.jsp">Lecturer Menu</a></li></ul>
</div>
</body>
</html>