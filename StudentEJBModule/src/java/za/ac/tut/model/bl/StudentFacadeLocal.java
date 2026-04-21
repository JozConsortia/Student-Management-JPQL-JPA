/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package za.ac.tut.model.bl;

import java.util.List;
import javax.ejb.Local;
import za.ac.tut.model.entity.Student;

/**
 *
 * @author Administrator
 */
@Local
public interface StudentFacadeLocal {

    void create(Student student);

    void edit(Student student);

    void remove(Student student);

    Student find(Object id);

    List<Student> findAll();

    List<Student> findRange(int[] range);

    int count();
    
    
    //JPQL - methods
    
    Long getStudentsCount();
    
    Long getTotalPassed();
    
    Long getTotalFailed();
    
    Double getAverageMark();
    
    Integer getMinimumMark();
    
    Integer getMaximumMark();
    
    List<Student> getAll();
    
    List<Student> getAllPerGender(Character gendet);
    
    List<Student> getAllWhoPassed();
    
    List<Student> getAllWhoFailed();
    
    List<Student> getStudentsOverMarkRange(Integer minMark, Integer maxMark);
    
}
