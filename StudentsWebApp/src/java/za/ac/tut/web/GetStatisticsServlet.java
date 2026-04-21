/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package za.ac.tut.web;

import java.io.IOException;
import java.io.PrintWriter;
import javax.ejb.EJB;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import za.ac.tut.model.bl.StudentFacadeLocal;

/**
 *
 * @author Administrator
 */
public class GetStatisticsServlet extends HttpServlet {
    
    @EJB StudentFacadeLocal sfl;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        Long count = sfl.getStudentsCount();
        Integer maxMark = sfl.getMaximumMark();
        Integer minMark = sfl.getMinimumMark();
        Long totPassed = sfl.getTotalPassed();
        Long totFailed = sfl.getTotalFailed();
        Double average = sfl.getAverageMark();
        
        
        request.setAttribute("count", count);
        request.setAttribute("maxMark", maxMark);
        request.setAttribute("minMark", minMark);
        request.setAttribute("totFailed", totFailed);
        request.setAttribute("totPassed", totPassed);
        request.setAttribute("average", average);
        
        RequestDispatcher disp = request.getRequestDispatcher("stats_outcome.jsp");
        disp.forward(request, response);
    }
}
