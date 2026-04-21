/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package za.ac.tut.model.bl;

import java.util.List;
import javax.ejb.Stateless;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;
import za.ac.tut.model.entity.Student;

/**
 *
 * @author Administrator
 */
@Stateless
public class StudentFacade extends AbstractFacade<Student> implements StudentFacadeLocal {

    @PersistenceContext(unitName = "StudentEJBModulePU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }

    public StudentFacade() {
        super(Student.class);
    }

    @Override
    public Long getStudentsCount() {
        String queryStr = "SELECT COUNT(s) FROM Student s";
        Query query = em.createQuery(queryStr);
        Long count = (Long)query.getSingleResult();
        return count;
    }

    @Override
    public Long getTotalPassed() {
        String queryStr = "SELECT COUNT(s) FROM Student s WHERE s.markObtained >= 50";
        Query query = em.createQuery(queryStr);
        Long totalPassed = (Long)query.getSingleResult();
        return totalPassed;
    }

    @Override
    public Long getTotalFailed() {
        String myString = "SELECT COUNT(s) FROM Student s WHERE s.markObtained <= 49";
        Query query = em.createQuery(myString);
        Long totFailed = (Long)query.getSingleResult();
        return totFailed;
    }

    @Override
    public Double getAverageMark() {
        String queryStr = "SELECT AVG(s.markObtained) FROM Student s";
        Query query = em.createQuery(queryStr);
        Double averageMark = (Double)query.getSingleResult();
        return averageMark;
    }

    @Override
    public Integer getMinimumMark() {
        String myQuery = "SELECT MIN(s.markObtained) FROM Student s";
        Query query = em.createQuery(myQuery);
        return (Integer)query.getSingleResult();
    }

    @Override
    public Integer getMaximumMark() {
        String myStr = "SELECT MAX(s.markObtained) FROM Student s";
        Query query = em.createQuery(myStr);
        Integer maxMark = (Integer) query.getSingleResult();
        return maxMark;
    }

    @Override
    public List<Student> getAll() {
        String myStr = "SELECT s FROM Student s";
        Query query = em.createQuery(myStr);
        List<Student> students = query.getResultList();
        return students;
    }

    @Override
    public List<Student> getAllPerGender(Character gender) {
        String queryStr = "SELECT s FROM Student s WHERE s.gender = ?1";
        Query query = em.createQuery(queryStr);
        query.setParameter(1, gender);
        List<Student> students = query.getResultList();
        return students;
    }

    @Override
    public List<Student> getAllWhoPassed() {
        String myQuery = "SELECT s FROM Student s WHERE s.markObtained > 49";
        Query query = em.createQuery(myQuery);
        List<Student> passedStudents = query.getResultList();
        return passedStudents;
    }

    @Override
    public List<Student> getAllWhoFailed() {
        String queryString = "SELECT s FROM Student s WHERE s.markObtained <= 49";
        Query query = em.createQuery(queryString);
        List<Student> failedStudents = query.getResultList();
        return failedStudents;
    }

    @Override
    public List<Student> getStudentsOverMarkRange(Integer minMark, Integer maxMark) {
        String myQuery = "SELECT s FROM Student s WHERE s.markObtained >= ?1 AND s.markObtained <= ?2";
        Query query = em.createQuery(myQuery);
        query.setParameter(1, minMark);
        query.setParameter(12, maxMark);
        List<Student> students = query.getResultList();
        return students;
    }
    
}
