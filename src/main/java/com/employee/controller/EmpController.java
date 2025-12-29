package com.employee.controller;

import javax.servlet.http.HttpSession;
import javax.validation.Valid;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.employee.model.Employee;
import com.employee.service.EmpService;

@Controller
public class EmpController {

	@Autowired
	private EmpService empService;

	@Autowired
	private PasswordEncoder passwordEncoder;

	// View Home page
	@GetMapping("/home")
	public String homePage(HttpSession session) {
		if (session.getAttribute("loggedInEmp") != null) {
			return "redirect:/welcome";
		}
		return "home";
	}

	// View Registration page
	@GetMapping("/register")
	public String registerPage(HttpSession session, Model model) {
		if (session.getAttribute("loggedInEmp") != null) {
			return "redirect:/welcome";
		}
		model.addAttribute("employee", new Employee());
		return "register";
	}

	// View Login page
	@GetMapping("/login")
	public String loginPage(HttpSession session) {
		if (session.getAttribute("loggedInEmp") != null) {
			return "redirect:/welcome";
		}
		return "login";
	}

	// Handle Registration form submission
	@PostMapping("/registerForm")
	public String registerBackend(@Valid @ModelAttribute("employee") Employee employee, BindingResult result,
			Model model, RedirectAttributes redirectAttributes) {

		if (result.hasErrors()) {
			model.addAttribute("errors", result.getFieldErrors());
			return "register";
		}

		Employee existingEmp = empService.getEmpByLoginId(employee.getLoginId());
		if (existingEmp != null) {
			model.addAttribute("errorMsg", "LoginId already exists. Please choose another one.");
			return "register";
		}

		String encodedPassword = passwordEncoder.encode(employee.getPassword());
		employee.setPassword(encodedPassword);

		empService.createEmp(employee);

		redirectAttributes.addFlashAttribute("successMsg", "Registration successful! Please login.");

		return "redirect:/login";
	}

	// Handle Login form submission
	@PostMapping("/loginForm")
	public String loginBackend(@RequestParam("loginId") String loginId, @RequestParam("password") String password,
			HttpSession session, RedirectAttributes redirectAttributes) {

		Employee emp = empService.getEmpByLoginId(loginId);

		if (emp == null || !passwordEncoder.matches(password, emp.getPassword())) {

			redirectAttributes.addFlashAttribute("errorMsg", "Invalid LoginID or Password");
			return "redirect:/login";
		}

		session.setAttribute("loggedInEmp", emp);
		return "redirect:/welcome";
	}

	@GetMapping("/logout")
	public String logoutTab(HttpSession session, RedirectAttributes redirectAttributes) {

		session.invalidate();

		redirectAttributes.addFlashAttribute("logoutMsg", "You have logged out successfully.");

		return "redirect:/login";
	}

	@GetMapping("/welcome")
	public String welcomePage(HttpSession session) {

		if (session.getAttribute("loggedInEmp") == null) {
			return "redirect:/login";
		}

		return "welcome";
	}
}
