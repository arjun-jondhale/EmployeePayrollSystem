<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
  // Fetch active employee list and HR settings if not already routed by servlet
  java.util.List<com.payroll.model.Employee> empsList = (java.util.List<com.payroll.model.Employee>) request.getAttribute("employees");
  if (empsList == null) {
      com.payroll.dao.EmployeeDAO empDAO = new com.payroll.dao.EmployeeDAO();
      empsList = empDAO.getEmployeesList("", "", "Active", 1, 100);
      request.setAttribute("employees", empsList);
  }
  com.payroll.model.Settings hrSettings = (com.payroll.model.Settings) request.getAttribute("settings");
  if (hrSettings == null) {
      com.payroll.dao.PayrollDAO payDAO = new com.payroll.dao.PayrollDAO();
      hrSettings = payDAO.getSettings();
      request.setAttribute("settings", hrSettings);
  }
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Payroll Generator - Employee Payroll System</title>
  <!-- Font Awesome CDN -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

  <div class="app-layout">
    <!-- Sidebar -->
    <aside class="sidebar">
      <div class="sidebar-header">
        <div class="logo-container">
          <div class="logo-icon"><i class="fa-solid fa-file-invoice-dollar"></i></div>
          <span class="logo-text">Vortex Payroll</span>
        </div>
        <button class="sidebar-toggle-btn"><i class="fa-solid fa-bars-staggered"></i></button>
      </div>

      <ul class="sidebar-menu">
        <li class="sidebar-menu-item">
          <a href="${pageContext.request.contextPath}/admin/dashboard.jsp"><i class="fa-solid fa-chart-line"></i><span>Dashboard</span></a>
        </li>
        <li class="sidebar-menu-item">
          <a href="${pageContext.request.contextPath}/employees?action=list"><i class="fa-solid fa-users"></i><span>Employees</span></a>
        </li>
        <li class="sidebar-menu-item">
          <a href="${pageContext.request.contextPath}/departments"><i class="fa-solid fa-folder-tree"></i><span>Departments</span></a>
        </li>
        <li class="sidebar-menu-item active">
          <a href="${pageContext.request.contextPath}/payroll?action=calculator"><i class="fa-solid fa-calculator"></i><span>Payroll</span></a>
        </li>
        <li class="sidebar-menu-item">
          <a href="${pageContext.request.contextPath}/payroll?action=history"><i class="fa-solid fa-file-invoice"></i><span>Salary Slips</span></a>
        </li>
        <li class="sidebar-menu-item">
          <a href="${pageContext.request.contextPath}/admin/reports.jsp"><i class="fa-solid fa-chart-pie"></i><span>Reports</span></a>
        </li>
        <li class="sidebar-menu-item">
          <a href="${pageContext.request.contextPath}/admin/settings.jsp"><i class="fa-solid fa-sliders"></i><span>Settings</span></a>
        </li>
        <li class="sidebar-menu-item">
          <a href="${pageContext.request.contextPath}/admin/profile.jsp"><i class="fa-solid fa-user-gear"></i><span>Profile</span></a>
        </li>
        <li class="sidebar-menu-item" style="margin-top: auto;">
          <a href="${pageContext.request.contextPath}/logout"><i class="fa-solid fa-right-from-bracket"></i><span>Logout</span></a>
        </li>
      </ul>

      <div class="sidebar-footer">
        <span>Version 1.0.0</span>
      </div>
    </aside>

    <!-- Main Content Area -->
    <main class="main-layout">
      <!-- Navbar -->
      <nav class="navbar">
        <div class="navbar-left">
          <button class="mobile-menu-toggle"><i class="fa-solid fa-bars"></i></button>
          <span class="navbar-title">Run Payroll Process</span>
        </div>

        <div class="navbar-right">
          <div class="user-dropdown">
            <button class="user-profile-trigger">
              <img class="user-avatar" src="https://api.dicebear.com/7.x/initials/svg?seed=Admin" alt="Admin Photo">
              <div class="user-info">
                <span class="user-name">${sessionScope.username}</span>
                <span class="user-role">HR Admin</span>
              </div>
            </button>
          </div>
        </div>
      </nav>

      <!-- Content Page -->
      <div class="content-wrapper">
        <!-- Breadcrumb Navigation -->
        <div class="breadcrumb-container">
          <span class="breadcrumb-item"><a href="${pageContext.request.contextPath}/admin/dashboard.jsp">Home</a></span>
          <span class="breadcrumb-item active">Payroll Calculator</span>
        </div>

        <div class="page-header-container">
          <div>
            <h1 class="page-title">Generate Employee Payroll</h1>
            <p class="page-subtitle">Select staff file, designate period, audit earnings/deductions, and file salary slip.</p>
          </div>
        </div>

        <!-- Calculator Form Card -->
        <div class="card">
          <!-- Pass dynamic settings variables down to scripting handlers -->
          <form id="payrollForm" method="POST" action="${pageContext.request.contextPath}/payroll" 
                data-hra-percent="${settings.hraPercent}" 
                data-da-percent="${settings.daPercent}" 
                data-pf-percent="${settings.pfPercent}">
            
            <!-- Part 1: Scope -->
            <div class="form-grid">
              <div class="form-group">
                <label class="form-label">Employee Target <span>*</span></label>
                <select name="employeeId" class="form-control" required>
                  <option value="">Select Employee</option>
                  <c:forEach var="emp" items="${employees}">
                    <option value="${emp.empId}" data-salary="${emp.basicSalary}">${emp.name} (${emp.empId})</option>
                  </c:forEach>
                </select>
              </div>

              <div class="form-group" style="display: grid; grid-template-columns: 1fr 1fr; gap: 12px;">
                <div>
                  <label class="form-label">Month <span>*</span></label>
                  <select name="month" class="form-control" required>
                    <option value="January">January</option>
                    <option value="February">February</option>
                    <option value="March">March</option>
                    <option value="April">April</option>
                    <option value="May">May</option>
                    <option value="June" selected>June</option>
                    <option value="July">July</option>
                    <option value="August">August</option>
                    <option value="September">September</option>
                    <option value="October">October</option>
                    <option value="November">November</option>
                    <option value="December">December</option>
                  </select>
                </div>
                <div>
                  <label class="form-label">Year <span>*</span></label>
                  <select name="year" class="form-control" required>
                    <option value="2025">2025</option>
                    <option value="2026" selected>2026</option>
                    <option value="2027">2027</option>
                  </select>
                </div>
              </div>
            </div>

            <hr>

            <!-- Earnings vs Deductions Column structure -->
            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 32px;">
              <!-- Left: Earnings -->
              <div>
                <h3 class="card-title" style="color: var(--primary); font-size: 15px; margin-bottom: 16px;"><i class="fa-solid fa-circle-plus"></i> Base Allowances & Earnings</h3>
                <div style="display: flex; flex-direction: column; gap: 16px;">
                  <div class="form-group">
                    <label class="form-label">Basic Salary ($) <span>*</span></label>
                    <input type="number" name="basicSalary" class="form-control calc-trigger" required readonly style="background-color: var(--bg-light); cursor: not-allowed;">
                  </div>
                  <div class="form-group">
                    <label class="form-label">House Rent Allowance (HRA) ($)</label>
                    <input type="number" name="hra" class="form-control calc-trigger">
                  </div>
                  <div class="form-group">
                    <label class="form-label">Dearness Allowance (DA) ($)</label>
                    <input type="number" name="da" class="form-control calc-trigger">
                  </div>
                  <div class="form-group">
                    <label class="form-label">Bonus & Incentives ($)</label>
                    <input type="number" name="bonus" class="form-control calc-trigger" value="0">
                  </div>
                  <div class="form-group">
                    <label class="form-label">Overtime Pay ($)</label>
                    <input type="number" name="overtime" class="form-control calc-trigger" value="0">
                  </div>
                </div>
              </div>

              <!-- Right: Deductions -->
              <div>
                <h3 class="card-title" style="color: var(--danger); font-size: 15px; margin-bottom: 16px;"><i class="fa-solid fa-circle-minus"></i> Regulatory & Custom Deductions</h3>
                <div style="display: flex; flex-direction: column; gap: 16px;">
                  <div class="form-group">
                    <label class="form-label">Provident Fund (PF) ($)</label>
                    <input type="number" name="pf" class="form-control calc-trigger">
                  </div>
                  <div class="form-group">
                    <label class="form-label">Professional Tax ($)</label>
                    <input type="number" name="profTax" class="form-control calc-trigger" value="200">
                  </div>
                  <div class="form-group">
                    <label class="form-label">Income Tax (TDS) ($)</label>
                    <input type="number" name="incomeTax" class="form-control calc-trigger" value="0">
                  </div>
                  <div class="form-group">
                    <label class="form-label">Other Deductions ($)</label>
                    <input type="number" name="otherDeductions" class="form-control calc-trigger" value="0">
                  </div>
                </div>
              </div>
            </div>

            <hr>

            <!-- Bottom: Totals Summary -->
            <div style="background-color: var(--bg-light); padding: 20px; border-radius: var(--border-radius-sm); border: 1px solid var(--border-color);">
              <h3 class="card-title" style="margin-bottom: 16px;">Computed Totals Review</h3>
              <div class="form-grid" style="grid-template-columns: repeat(3, 1fr);">
                <div class="form-group">
                  <label class="form-label">Gross Salary ($)</label>
                  <input type="text" name="grossSalary" class="form-control" style="background-color: var(--bg-white); font-weight: 600;" readonly>
                </div>
                <div class="form-group">
                  <label class="form-label">Total Deductions ($)</label>
                  <input type="text" name="totalDeductions" class="form-control" style="background-color: var(--bg-white); font-weight: 600; color: var(--danger);" readonly>
                </div>
                <div class="form-group">
                  <label class="form-label" style="color: var(--primary-light);">Net Salary Pay ($)</label>
                  <input type="text" name="netSalary" class="form-control" style="background-color: var(--bg-white); font-weight: 700; color: var(--primary-light); font-size: 16px;" readonly>
                </div>
              </div>
            </div>

            <!-- Form Actions -->
            <div class="form-actions" style="margin-top: 24px;">
              <button type="button" id="btnCalculate" class="btn btn-secondary" style="border-color: var(--border-color);"><i class="fa-solid fa-calculator"></i> Calculate</button>
              <button type="submit" class="btn btn-primary"><i class="fa-solid fa-file-invoice-dollar"></i> Save Payroll & Generate Slip</button>
            </div>
          </form>
        </div>
      </div>

      <!-- Footer -->
      <footer class="footer">
        &copy; 2026 Vortex Payroll Management System. All rights reserved.
      </footer>
    </main>
  </div>

  <script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>
