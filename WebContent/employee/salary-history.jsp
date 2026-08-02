<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%
  // Fetch historical slip entries for the logged-in employee
  java.util.List<com.payroll.model.PayrollRecord> payrollsList = (java.util.List<com.payroll.model.PayrollRecord>) request.getAttribute("payrolls");
  if (payrollsList == null) {
      String empId = (String) session.getAttribute("empId");
      if (empId == null) {
          com.payroll.model.Employee empObj = (com.payroll.model.Employee) session.getAttribute("employee");
          if (empObj != null) empId = empObj.getEmpId();
      }
      if (empId == null) {
          com.payroll.model.User userObj = (com.payroll.model.User) session.getAttribute("user");
          if (userObj != null) empId = userObj.getEmpId();
      }
      if (empId != null) {
          com.payroll.dao.PayrollDAO payDAO = new com.payroll.dao.PayrollDAO();
          payrollsList = payDAO.getPayrollHistoryByEmp(empId);
          request.setAttribute("payrolls", payrollsList);
      }
  }
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Payslip History - Employee Payroll System</title>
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
          <div class="logo-icon"><i class="fa-solid fa-user-tie"></i></div>
          <span class="logo-text">Employee Portal</span>
        </div>
        <button class="sidebar-toggle-btn"><i class="fa-solid fa-bars-staggered"></i></button>
      </div>

      <ul class="sidebar-menu">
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
          <span class="navbar-title">Salary Slip Archives</span>
        </div>

        <div class="navbar-right">
          <div class="user-dropdown">
            <button class="user-profile-trigger">
              <div class="initials-avatar initials-avatar-sm" style="background-color: ${sessionScope.employee.avatarBgColor}">${sessionScope.employee.initials}</div>
              <div class="user-info">
                <span class="user-name">${sessionScope.username}</span>
                <span class="user-role">${sessionScope.employee.designation}</span>
              </div>
            </button>
          </div>
        </div>
      </nav>

      <!-- Content Page -->
      <div class="content-wrapper">
        <!-- Breadcrumb Navigation -->
        <div class="breadcrumb-container">
          <span class="breadcrumb-item"><a href="${pageContext.request.contextPath}/employee/dashboard.jsp">Home</a></span>
          <span class="breadcrumb-item active">Payslips History</span>
        </div>

        <div class="page-header-container">
          <div>
            <h1 class="page-title">Payslip Archives</h1>
            <p class="page-subtitle">Inspect historical payslips, tax deductions, and net payouts filed by HR.</p>
          </div>
        </div>

        <!-- Table Card -->
        <div class="card" style="padding: 0; overflow: hidden;">
          <div class="table-responsive">
            <table class="custom-table">
              <thead>
                <tr>
                  <th>Month</th>
                  <th>Year</th>
                  <th>Net Payout</th>
                  <th>Total (Gross)</th>
                  <th>Status</th>
                  <th>Action</th>
                </tr>
              </thead>
              <tbody>
                <c:forEach var="p" items="${payrolls}">
                  <tr>
                    <td><strong>${p.month}</strong></td>
                    <td><strong>${p.year}</strong></td>
                    <td>$<fmt:formatNumber value="${p.net}" pattern="#,##0.00"/></td>
                    <td>$<fmt:formatNumber value="${p.gross}" pattern="#,##0.00"/></td>
                    <td><span class="badge badge-success">${p.status}</span></td>
                    <td>
                      <div class="table-actions">
                        <a href="${pageContext.request.contextPath}/payroll?action=view&id=${p.payId}" class="btn btn-secondary btn-sm"><i class="fa-solid fa-eye"></i> View</a>
                        <a href="${pageContext.request.contextPath}/payroll?action=view&id=${p.payId}" class="btn btn-primary btn-sm"><i class="fa-solid fa-download"></i> Download</a>
                      </div>
                    </td>
                  </tr>
                </c:forEach>
                <c:if test="${empty payrolls}">
                  <tr>
                    <td colspan="6" style="text-align: center; color: var(--text-light); padding: 40px;">No salary histories found in the database.</td>
                  </tr>
                </c:if>
              </tbody>
            </table>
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
