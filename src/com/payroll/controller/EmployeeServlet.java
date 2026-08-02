package com.payroll.controller;

import com.payroll.dao.EmployeeDAO;
import com.payroll.model.Employee;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Date;
import java.util.List;

public class EmployeeServlet extends HttpServlet {
    private final EmployeeDAO employeeDAO = new EmployeeDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "view":
                viewEmployee(request, response);
                break;
            case "delete":
                deleteEmployee(request, response);
                break;
            case "list":
            default:
                listEmployees(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null || action.trim().isEmpty()) {
            action = request.getParameter("formAction");
        }
        
        if ("add".equals(action)) {
            addEmployee(request, response);
        } else if ("edit".equals(action)) {
            editEmployee(request, response);
        } else {
            String isEdit = request.getParameter("isEdit");
            if ("true".equals(isEdit)) {
                editEmployee(request, response);
            } else {
                addEmployee(request, response);
            }
        }
    }

    private void listEmployees(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String search = request.getParameter("search");
        String department = request.getParameter("department");
        String status = request.getParameter("status");
        
        int page = 1;
        int limit = 5;
        if (request.getParameter("page") != null) {
            page = Integer.parseInt(request.getParameter("page"));
        }

        List<Employee> list = employeeDAO.getEmployeesList(search, department, status, page, limit);
        int totalCount = employeeDAO.getEmployeesCount(search, department, status);
        int totalPages = (int) Math.ceil((double) totalCount / limit);

        request.setAttribute("employees", list);
        request.setAttribute("page", page);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("totalEmployees", totalCount);

        request.getRequestDispatcher("admin/employees.jsp").forward(request, response);
    }

    private void viewEmployee(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String id = request.getParameter("id");
        Employee emp = employeeDAO.getEmployeeById(id);
        if (emp != null) {
            request.setAttribute("employee", emp);
            request.getRequestDispatcher("admin/employee-details.jsp").forward(request, response);
        } else {
            response.sendRedirect("employees?action=list");
        }
    }

    private void deleteEmployee(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        String id = request.getParameter("id");
        employeeDAO.deleteEmployee(id);
        response.sendRedirect("employees?action=list");
    }

    private void addEmployee(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        Employee emp = mapRequestToEmployee(request);
        boolean saved = employeeDAO.addEmployee(emp);
        if (saved) {
            response.sendRedirect("employees?action=list&success=true");
        } else {
            request.setAttribute("error", "Error creating employee file.");
            request.getRequestDispatcher("admin/add-employee.jsp").forward(request, response);
        }
    }

    private void editEmployee(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        Employee emp = mapRequestToEmployee(request);
        boolean updated = employeeDAO.updateEmployee(emp);
        if (updated) {
            response.sendRedirect("employees?action=list&updated=true");
        } else {
            request.setAttribute("error", "Error updating employee details.");
            request.getRequestDispatcher("admin/edit-employee.jsp").forward(request, response);
        }
    }

    private Employee mapRequestToEmployee(HttpServletRequest request) {
        Employee emp = new Employee();
        emp.setEmpId(request.getParameter("employeeId"));
        emp.setName(request.getParameter("name"));
        emp.setGender(request.getParameter("gender"));
        
        try {
            emp.setDob(Date.valueOf(request.getParameter("dob")));
        } catch (Exception e) {
            emp.setDob(new Date(System.currentTimeMillis()));
        }
        
        emp.setEmail(request.getParameter("email"));
        emp.setPhone(request.getParameter("phone"));
        emp.setAddress(request.getParameter("address"));
        emp.setDepartment(request.getParameter("department"));
        emp.setDesignation(request.getParameter("designation"));
        
        try {
            emp.setJoiningDate(Date.valueOf(request.getParameter("joiningDate")));
        } catch (Exception e) {
            emp.setJoiningDate(new Date(System.currentTimeMillis()));
        }

        try {
            emp.setBasicSalary(Double.parseDouble(request.getParameter("salary")));
        } catch (Exception e) {
            emp.setBasicSalary(0.0);
        }

        emp.setBankName(request.getParameter("bankName"));
        emp.setAccountNumber(request.getParameter("accountNumber"));
        emp.setIfscCode(request.getParameter("ifscCode"));
        emp.setStatus(request.getParameter("status") != null ? request.getParameter("status") : "Active");
        emp.setPhoto("");
        emp.setProfilePhoto("");
        return emp;
    }
}
