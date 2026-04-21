/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package za.ac.tut.web;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import javax.ejb.EJB;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import za.ac.tut.model.bl.StudentFacadeLocal;
import za.ac.tut.model.entity.Student;

/**
 *
 * @author Administrator
 */
public class GetMarkOverRangeServlet extends HttpServlet {

    @EJB StudentFacadeLocal sfl;
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        int minMark = Integer.parseInt(request.getParameter("minMark"));
        int maxMark = Integer.parseInt(request.getParameter("maxMark"));
        List<Student> students = sfl.getStudentsOverMarkRange(minMark, maxMark);
        request.setAttribute("minMark", minMark);
        request.setAttribute("maxMark", maxMark);
        request.setAttribute("students", students);
        RequestDispatcher disp = request.getRequestDispatcher("get_over_range.jsp");
        disp.forward(request, response);
    }
}
