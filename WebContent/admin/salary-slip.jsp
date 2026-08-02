<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%
  String payId = request.getParameter("id");
  com.payroll.model.PayrollRecord pr = (com.payroll.model.PayrollRecord) request.getAttribute("payroll");
  com.payroll.model.Employee emp = (com.payroll.model.Employee) request.getAttribute("employee");
  com.payroll.model.Settings settings = (com.payroll.model.Settings) request.getAttribute("settings");
  
  com.payroll.dao.PayrollDAO payDAO = new com.payroll.dao.PayrollDAO();
  com.payroll.dao.EmployeeDAO empDAO = new com.payroll.dao.EmployeeDAO();

  if (pr == null && payId != null) {
      pr = payDAO.getPayrollById(payId);
      request.setAttribute("payroll", pr);
  }
  if (pr != null && emp == null) {
      emp = empDAO.getEmployeeById(pr.getEmpId());
      request.setAttribute("employee", emp);
  }
  if (settings == null) {
      settings = payDAO.getSettings();
      request.setAttribute("settings", settings);
  }
  if (pr == null) {
      response.sendRedirect(request.getContextPath() + "/payroll?action=history");
      return;
  }
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Salary Slip - Employee Payroll System</title>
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
        <!-- Render Sidebar depending on active user role -->
        <c:choose>
          <c:when test="${sessionScope.role == 'admin'}">
            <li class="sidebar-menu-item">
              <a href="${pageContext.request.contextPath}/admin/dashboard.jsp"><i class="fa-solid fa-chart-line"></i><span>Dashboard</span></a>
            </li>
            <li class="sidebar-menu-item">
              <a href="${pageContext.request.contextPath}/employees?action=list"><i class="fa-solid fa-users"></i><span>Employees</span></a>
            </li>
            <li class="sidebar-menu-item">
              <a href="${pageContext.request.contextPath}/departments"><i class="fa-solid fa-folder-tree"></i><span>Departments</span></a>
            </li>
            <li class="sidebar-menu-item">
              <a href="${pageContext.request.contextPath}/payroll?action=calculator"><i class="fa-solid fa-calculator"></i><span>Payroll</span></a>
            </li>
            <li class="sidebar-menu-item active">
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
          </c:when>
          <c:otherwise>
            <!-- Employee sidebar -->
            <li class="sidebar-menu-item">
              <a href="${pageContext.request.contextPath}/employee/dashboard.jsp"><i class="fa-solid fa-chart-pie"></i><span>Dashboard</span></a>
            </li>
            <li class="sidebar-menu-item">
              <a href="${pageContext.request.contextPath}/employee/profile.jsp"><i class="fa-solid fa-id-card"></i><span>My Profile</span></a>
            </li>
            <li class="sidebar-menu-item active">
              <a href="${pageContext.request.contextPath}/payroll?action=history&empId=${sessionScope.empId}"><i class="fa-solid fa-clock-rotate-left"></i><span>Salary Slips</span></a>
            </li>
            <li class="sidebar-menu-item">
              <a href="${pageContext.request.contextPath}/employee/change-password.jsp"><i class="fa-solid fa-key"></i><span>Change Password</span></a>
            </li>
          </c:otherwise>
        </c:choose>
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
          <span class="navbar-title">Salary Slip Sheet</span>
        </div>

        <div class="navbar-right">
          <div class="user-dropdown">
            <button class="user-profile-trigger">
              <img class="user-avatar" src="https://api.dicebear.com/7.x/initials/svg?seed=User" alt="User Avatar">
              <div class="user-info">
                <span class="user-name">${sessionScope.username}</span>
                <span class="user-role">${sessionScope.role == 'admin' ? 'HR Admin' : 'Employee'}</span>
              </div>
            </button>
          </div>
        </div>
      </nav>

      <!-- Content Page -->
      <div class="content-wrapper">
        <!-- Breadcrumb Navigation -->
        <div class="breadcrumb-container">
          <span class="breadcrumb-item"><a href="#">Home</a></span>
          <span class="breadcrumb-item active">Salary Slip</span>
        </div>

        <div class="page-header-container">
          <div>
            <h1 class="page-title">Generate Report Document</h1>
            <p class="page-subtitle">Print or download digital copy of employee salary slip details.</p>
          </div>
          <div class="table-actions">
            <button onclick="window.print()" class="btn btn-secondary" style="border-color: var(--border-color);"><i class="fa-solid fa-print"></i> Print Slip</button>
            <button onclick="window.print()" class="btn btn-primary"><i class="fa-solid fa-file-pdf"></i> Save as PDF</button>
          </div>
        </div>

        <!-- High Fidelity Printable Slip Card -->
        <div class="salary-slip-card">
          <!-- Slip Header -->
          <div class="slip-header">
            <div class="slip-company-info">
              <div class="slip-logo"><i class="fa-solid fa-file-invoice-dollar"></i></div>
              <div class="slip-company-details">
                <h2>${settings.companyName}</h2>
                <p>${settings.companyAddress}</p>
              </div>
            </div>
            <div class="slip-title-container">
              <div class="slip-title">PAYSLIP</div>
              <div class="slip-period">Salary Slip - ${payroll.month} ${payroll.year}</div>
            </div>
          </div>

          <!-- Employee details grid -->
          <div class="slip-meta-grid">
            <div class="slip-meta-column">
              <div class="slip-meta-item">
                <span class="slip-meta-label">Employee ID</span>
                <span class="slip-meta-value">${payroll.empId}</span>
              </div>
              <div class="slip-meta-item">
                <span class="slip-meta-label">Employee Name</span>
                <span class="slip-meta-value">${payroll.employeeName}</span>
              </div>
              <div class="slip-meta-item">
                <span class="slip-meta-label">Department</span>
                <span class="slip-meta-value">${payroll.department}</span>
              </div>
              <div class="slip-meta-item">
                <span class="slip-meta-label">Designation</span>
                <span class="slip-meta-value">${employee.designation}</span>
              </div>
            </div>
            <div class="slip-meta-column">
              <div class="slip-meta-item">
                <span class="slip-meta-label">Bank Name</span>
                <span class="slip-meta-value">${employee.bankName}</span>
              </div>
              <div class="slip-meta-item">
                <span class="slip-meta-label">Account No.</span>
                <span class="slip-meta-value">${employee.accountNumber}</span>
              </div>
              <div class="slip-meta-item">
                <span class="slip-meta-label">IFSC Code</span>
                <span class="slip-meta-value">${employee.ifscCode}</span>
              </div>
            </div>
          </div>

          <!-- Earnings vs Deductions Table -->
          <div class="slip-tables-container">
            <!-- Earnings Table -->
            <div class="slip-table-wrapper">
              <h3>Earnings</h3>
              <table class="slip-table">
                <thead>
                  <tr>
                    <th>Item Description</th>
                    <th class="amount">Amount ($)</th>
                  </tr>
                </thead>
                <tbody>
                  <tr>
                    <td>Basic Salary</td>
                    <td class="amount">$<fmt:formatNumber value="${payroll.basic}" pattern="#,##0.00"/></td>
                  </tr>
                  <tr>
                    <td>House Rent Allowance (HRA)</td>
                    <td class="amount">$<fmt:formatNumber value="${payroll.hra}" pattern="#,##0.00"/></td>
                  </tr>
                  <tr>
                    <td>Dearness Allowance (DA)</td>
                    <td class="amount">$<fmt:formatNumber value="${payroll.da}" pattern="#,##0.00"/></td>
                  </tr>
                  <tr>
                    <td>Performance Bonus</td>
                    <td class="amount">$<fmt:formatNumber value="${payroll.bonus}" pattern="#,##0.00"/></td>
                  </tr>
                  <tr>
                    <td>Overtime Compensation</td>
                    <td class="amount">$<fmt:formatNumber value="${payroll.overtime}" pattern="#,##0.00"/></td>
                  </tr>
                </tbody>
              </table>
            </div>

            <!-- Deductions Table -->
            <div class="slip-table-wrapper">
              <h3>Deductions</h3>
              <table class="slip-table">
                <thead>
                  <tr>
                    <th>Item Description</th>
                    <th class="amount">Amount ($)</th>
                  </tr>
                </thead>
                <tbody>
                  <tr>
                    <td>Provident Fund (PF)</td>
                    <td class="amount">$<fmt:formatNumber value="${payroll.pf}" pattern="#,##0.00"/></td>
                  </tr>
                  <tr>
                    <td>Professional Tax</td>
                    <td class="amount">$<fmt:formatNumber value="${payroll.profTax}" pattern="#,##0.00"/></td>
                  </tr>
                  <tr>
                    <td>Income Tax (TDS)</td>
                    <td class="amount">$<fmt:formatNumber value="${payroll.incomeTax}" pattern="#,##0.00"/></td>
                  </tr>
                  <tr>
                    <td>Other Custom Deductions</td>
                    <td class="amount">$<fmt:formatNumber value="${payroll.otherDeductions}" pattern="#,##0.00"/></td>
                  </tr>
                </tbody>
              </table>
            </div>
          </div>

          <!-- Summary banner -->
          <div class="slip-summary-panel">
            <div class="slip-summary-item">
              <span class="slip-summary-label">Gross Earnings</span>
              <span class="slip-summary-value">$<fmt:formatNumber value="${payroll.gross}" pattern="#,##0.00"/></span>
            </div>
            <div class="slip-summary-item">
              <span class="slip-summary-label">Total Deductions</span>
              <span class="slip-summary-value" style="color: var(--danger);">$<fmt:formatNumber value="${payroll.deductions}" pattern="#,##0.00"/></span>
            </div>
            <div class="slip-summary-item">
              <span class="slip-summary-label" style="color: var(--primary);">Net Pay Distribution</span>
              <span class="slip-summary-value net-salary">$<fmt:formatNumber value="${payroll.net}" pattern="#,##0.00"/></span>
            </div>
          </div>

          <!-- Signatures -->
          <div class="slip-signatures">
            <div class="signature-block">
              <div class="signature-line"></div>
              <div class="signature-label">Employee Signature</div>
            </div>
            <div class="signature-block">
              <div class="signature-line"></div>
              <div class="signature-label">Authorized Signature</div>
            </div>
          </div>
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
