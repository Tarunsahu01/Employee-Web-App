package com.employee.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.employee.dao.EmpDao;
import com.employee.model.Employee;

@Service
public class EmpService {
	
	@Autowired
	private EmpDao empDao;
	
	public int createEmp(Employee emp) {
		return this.empDao.saveEmp(emp);
	}
	
	public Employee getEmpByLoginIdAndPassword(String loginId, String password) {
		return this.empDao.getEmpByLoginIdAndPassword(loginId, password);
	}
	
	public Employee getEmpByLoginId(String loginId) {
		return this.empDao.getEmpByLoginId(loginId);
	}
}
