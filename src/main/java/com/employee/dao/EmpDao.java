package com.employee.dao;

import java.util.List;

import javax.transaction.Transactional;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Repository;
import com.employee.model.Employee;

@Repository
public class EmpDao {

	@Autowired
	private HibernateTemplate hibernateTemplate;
	
	@Transactional
	public int saveEmp(Employee emp) {
		int res = (Integer) this.hibernateTemplate.save(emp);
		return res;
	}
	
	public Employee getEmpByLoginIdAndPassword(String loginId, String password) {
	    String query = "from Employee where loginId = ?0 and password = ?1";

	    List<Employee> list = (List<Employee>) hibernateTemplate.find(query, loginId, password);

	    if (list != null && !list.isEmpty()) {
	        return list.get(0); 
	    }
	    return null;          
	}

	public Employee getEmpByLoginId(String loginId) {
		String query = "from Employee where loginId = ?0";

		List<Employee> list = (List<Employee>) hibernateTemplate.find(query, loginId);

		if (list != null && !list.isEmpty()) {
			return list.get(0);
		}
		return null;
	}

}
