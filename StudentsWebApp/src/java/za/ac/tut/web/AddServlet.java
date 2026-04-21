/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package za.ac.tut.web;

import java.io.IOException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.ejb.EJB;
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
public class AddServlet extends HttpServlet {
    
    @EJB StudentFacadeLocal sfl;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            Long id = Long.parseLong(request.getParameter("id"));
            String name = request.getParameter("name");
            Integer age = Integer.parseInt(request.getParameter("age"));
            Character gender = request.getParameter("gender").charAt(0);
            Integer markObtained = Integer.parseInt(request.getParameter("markObtained"));
            
            //formating date
            String datOfBirth = request.getParameter("dob");
            SimpleDateFormat format = new SimpleDateFormat("yyyy-mm-dd");
            Date dob = format.parse(datOfBirth);
            
            Student student = createStudent(id, name, age, gender, markObtained, dob);
            sfl.create(student);
            request.setAttribute("id", id);
            request.setAttribute("name", name);
            
            request.getRequestDispatcher("add_Student_outcome.jsp").forward(request, response);
            
        } catch (ParseException e) {
            Logger.getLogger(AddServlet.class.getName()).log(Level.SEVERE, null, e);
        }
    }

    private Student createStudent(Long id, String name, Integer age, Character gender, Integer markObtained, Date dob) {
        Student s = new Student();
        
        s.setId(id);
        s.setName(name);
        s.setAge(age);
        s.setGender(gender);
        s.setMarkObtained(markObtained);
        s.setDob(dob);
        s.setCreationDate(new Date());
        
        return s;
    }
}
