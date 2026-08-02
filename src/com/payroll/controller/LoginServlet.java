package com.payroll.controller;

import com.payroll.dao.UserDAO;
import com.payroll.dao.EmployeeDAO;
import com.payroll.model.User;
import com.payroll.model.Employee;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

public class LoginServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();
    private final EmployeeDAO employeeDAO = new EmployeeDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String username = request.getParameter("username");
        String employeeId = request.getParameter("employeeId");
        String password = request.getParameter("password");
        String roleType = request.getParameter("roleType"); // "admin" or "employee"

        HttpSession session = request.getSession();

        if ("admin".equals(roleType)) {
            User user = userDAO.authenticate(username, password);
            if (user != null && "admin".equals(user.getRole())) {
                session.setAttribute("user", user);
                session.setAttribute("role", "admin");
                session.setAttribute("username", user.getUsername());
                response.sendRedirect("admin/dashboard.jsp");
            } else {
                request.setAttribute("error", "Invalid Admin credentials.");
                request.getRequestDispatcher("admin/login.jsp").forward(request, response);
            }
        } else {
            // Employee Login
            User user = userDAO.authenticate(employeeId, password);
            if (user != null && "employee".equals(user.getRole())) {
                Employee emp = employeeDAO.getEmployeeById(user.getEmpId());
                session.setAttribute("user", user);
                session.setAttribute("employee", emp);
                session.setAttribute("role", "employee");
                session.setAttribute("empId", user.getEmpId());
                session.setAttribute("username", emp != null ? emp.getName() : user.getUsername());
                response.sendRedirect("employee/dashboard.jsp");
            } else {
                request.setAttribute("error", "Invalid Employee ID or Password.");
                request.getRequestDispatcher("employee/login.jsp").forward(request, response);
            }
        }
    }
}
