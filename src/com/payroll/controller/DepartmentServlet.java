package com.payroll.controller;

import com.payroll.dao.DepartmentDAO;
import com.payroll.model.Department;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

public class DepartmentServlet extends HttpServlet {
    private final DepartmentDAO departmentDAO = new DepartmentDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("delete".equals(action)) {
            String id = request.getParameter("id");
            departmentDAO.deleteDepartment(id);
            response.sendRedirect("departments");
        } else {
            List<Department> list = departmentDAO.getDepartmentsList();
            request.setAttribute("departments", list);
            request.getRequestDispatcher("admin/departments.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String name = request.getParameter("departmentName");
        String code = request.getParameter("departmentCode");
        String manager = request.getParameter("managerName");

        List<Department> list = departmentDAO.getDepartmentsList();
        String id = "DEP-" + String.format("%03d", list.size() + 1);

        Department dept = new Department(id, name, code, manager, 0);
        boolean saved = departmentDAO.addDepartment(dept);

        if (saved) {
            response.sendRedirect("departments");
        } else {
            request.setAttribute("error", "Error creating department division.");
            request.getRequestDispatcher("admin/add-department.jsp").forward(request, response);
        }
    }
}
