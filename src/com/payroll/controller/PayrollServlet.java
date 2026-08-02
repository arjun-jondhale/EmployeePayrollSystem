package com.payroll.controller;

import com.payroll.dao.PayrollDAO;
import com.payroll.dao.EmployeeDAO;
import com.payroll.model.PayrollRecord;
import com.payroll.model.Employee;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Timestamp;
import java.util.List;

public class PayrollServlet extends HttpServlet {
    private final PayrollDAO payrollDAO = new PayrollDAO();
    private final EmployeeDAO employeeDAO = new EmployeeDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "history";

        switch (action) {
            case "view":
                viewSlip(request, response);
                break;
            case "calculator":
                showCalculator(request, response);
                break;
            case "history":
            default:
                showHistory(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String empId = request.getParameter("employeeId");
        Employee emp = employeeDAO.getEmployeeById(empId);
        
        if (emp == null) {
            response.sendRedirect("payroll?action=calculator&error=InvalidEmployee");
            return;
        }

        List<PayrollRecord> list = payrollDAO.getAllPayrolls();
        String id = "PAY-" + String.format("%03d", list.size() + 1);

        PayrollRecord record = new PayrollRecord();
        record.setPayId(id);
        record.setEmpId(emp.getEmpId());
        record.setEmployeeName(emp.getName());
        record.setDepartment(emp.getDepartment());
        record.setMonth(request.getParameter("month"));
        record.setYear(request.getParameter("year"));

        double basic = Double.parseDouble(request.getParameter("basicSalary"));
        double hra = parseDoubleOrDefault(request.getParameter("hra"));
        double da = parseDoubleOrDefault(request.getParameter("da"));
        double bonus = parseDoubleOrDefault(request.getParameter("bonus"));
        double overtime = parseDoubleOrDefault(request.getParameter("overtime"));

        double pf = parseDoubleOrDefault(request.getParameter("pf"));
        double profTax = parseDoubleOrDefault(request.getParameter("profTax"));
        double incomeTax = parseDoubleOrDefault(request.getParameter("incomeTax"));
        double otherDeductions = parseDoubleOrDefault(request.getParameter("otherDeductions"));

        double gross = basic + hra + da + bonus + overtime;
        double deductions = pf + profTax + incomeTax + otherDeductions;
        double net = gross - deductions;

        record.setBasic(basic);
        record.setHra(hra);
        record.setDa(da);
        record.setBonus(bonus);
        record.setOvertime(overtime);
        record.setPf(pf);
        record.setProfTax(profTax);
        record.setIncomeTax(incomeTax);
        record.setOtherDeductions(otherDeductions);
        record.setGross(gross);
        record.setDeductions(deductions);
        record.setNet(net);
        record.setStatus("Paid");
        record.setGeneratedAt(new Timestamp(System.currentTimeMillis()));

        boolean saved = payrollDAO.addPayrollRecord(record);
        if (saved) {
            response.sendRedirect("payroll?action=view&id=" + id);
        } else {
            response.sendRedirect("payroll?action=calculator&error=SaveFailed");
        }
    }

    private void showHistory(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String empId = request.getParameter("empId");
        String role = (String) request.getSession().getAttribute("role");
        String sessionEmpId = (String) request.getSession().getAttribute("empId");
        
        if ((empId == null || empId.trim().isEmpty()) && "employee".equals(role)) {
            empId = sessionEmpId;
        }

        if (empId != null && !empId.trim().isEmpty()) {
            // Retrieve history for specific employee
            List<PayrollRecord> list = payrollDAO.getPayrollHistoryByEmp(empId);
            request.setAttribute("payrolls", list);
            request.getRequestDispatcher("employee/salary-history.jsp").forward(request, response);
        } else {
            // Retrieve all payroll history
            List<PayrollRecord> list = payrollDAO.getAllPayrolls();
            request.setAttribute("payrolls", list);
            request.getRequestDispatcher("admin/salary-slips.jsp").forward(request, response);
        }
    }

    private void viewSlip(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String id = request.getParameter("id");
        PayrollRecord pr = payrollDAO.getPayrollById(id);
        if (pr != null) {
            request.setAttribute("payroll", pr);
            Employee emp = employeeDAO.getEmployeeById(pr.getEmpId());
            request.setAttribute("employee", emp);
            request.getRequestDispatcher("admin/salary-slip.jsp").forward(request, response);
        } else {
            response.sendRedirect("payroll?action=history");
        }
    }

    private void showCalculator(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        List<Employee> emps = employeeDAO.getEmployeesList("", "", "Active", 1, 100);
        request.setAttribute("employees", emps);
        request.getRequestDispatcher("admin/payroll.jsp").forward(request, response);
    }

    private double parseDoubleOrDefault(String val) {
        if (val == null || val.trim().isEmpty()) return 0.0;
        try {
            return Double.parseDouble(val);
        } catch (NumberFormatException e) {
            return 0.0;
        }
    }
}
