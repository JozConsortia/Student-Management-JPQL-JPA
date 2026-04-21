<%-- 
    Document   : get_test_stats
    Created on : Apr 20, 2026, 11:59:44 PM
    Author     : Administrator
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Get Stats Page</title>
    </head>
    <body>
        <h1>Get Test Statistics</h1>
        <p>
            Please press the button below to get the stats.
        </p>
        <form action="GetStatisticsServlet.do" method="GET">
            <table>
                <tr>
                    <td></td>
                    <td><input type="submit" value="GET STATS"/></td>
                </tr>
            </table>
        </form>
    </body>
</html>
