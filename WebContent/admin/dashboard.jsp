<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%
  // Fetch dynamic statistics directly from database
  com.payroll.dao.EmployeeDAO empDAO = new com.payroll.dao.EmployeeDAO();
  com.payroll.dao.DepartmentDAO deptDAO = new com.payroll.dao.DepartmentDAO();
  com.payroll.dao.PayrollDAO payDAO = new com.payroll.dao.PayrollDAO();
  
  int totalEmployees = empDAO.getEmployeesCount("", "", "");
  int totalDepartments = deptDAO.getDepartmentsList().size();
  double totalPayrollVal = payDAO.getTotalPayrollExpense();
  int paidThisMonth = payDAO.getPaidCount("June", "2026");
  int pendingPaid = totalEmployees - paidThisMonth;

  request.setAttribute("totalEmployees", totalEmployees);
  request.setAttribute("totalDepartments", totalDepartments);
  request.setAttribute("totalPayroll", totalPayrollVal);
  request.setAttribute("paidThisMonth", paidThisMonth);
  request.setAttribute("pendingPaid", pendingPaid > 0 ? pendingPaid : 0);
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Admin Dashboard - Employee Payroll System</title>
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
        <li class="sidebar-menu-item active">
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
          <span class="navbar-title">Dashboard Overview</span>
        </div>

        <div class="navbar-right">
          <!-- User Profile Display -->
          <div class="user-dropdown">
            <button class="user-profile-trigger">
              <div class="initials-avatar initials-avatar-sm" style="background-color: #2563eb;">AD</div>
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
          <span class="breadcrumb-item active">Dashboard</span>
        </div>

        <div class="page-header-container">
          <div>
            <h1 class="page-title">Welcome Back, ${sessionScope.username}!</h1>
            <p class="page-subtitle">Here is the latest summary of your organization's payroll metrics.</p>
          </div>
        </div>

        <!-- Stats Grid Cards -->
        <div class="stats-grid">
          <div class="card stat-card">
            <div class="stat-info">
              <span class="stat-label">Total Employees</span>
              <span class="stat-value">${totalEmployees}</span>
              <span class="stat-change up"><i class="fa-solid fa-arrow-trend-up"></i> Active Personnel</span>
            </div>
            <div class="stat-icon-wrapper primary"><i class="fa-solid fa-users"></i></div>
          </div>

          <div class="card stat-card">
            <div class="stat-info">
              <span class="stat-label">Departments</span>
              <span class="stat-value">${totalDepartments}</span>
              <span class="stat-change up"><i class="fa-solid fa-circle-check"></i> Standardized Units</span>
            </div>
            <div class="stat-icon-wrapper success"><i class="fa-solid fa-folder-tree"></i></div>
          </div>

          <div class="card stat-card">
            <div class="stat-info">
              <span class="stat-label">Total Payroll Expense</span>
              <span class="stat-value">$<fmt:formatNumber value="${totalPayroll}" pattern="#,##0.00"/></span>
              <span class="stat-change up"><i class="fa-solid fa-calendar-days"></i> Dynamic Total</span>
            </div>
            <div class="stat-icon-wrapper primary"><i class="fa-solid fa-money-bill-trend-up"></i></div>
          </div>

          <div class="card stat-card">
            <div class="stat-info">
              <span class="stat-label">Employees Paid (June)</span>
              <span class="stat-value">${paidThisMonth}</span>
              <span class="stat-change up"><i class="fa-solid fa-check-double"></i> Complete</span>
            </div>
            <div class="stat-icon-wrapper success"><i class="fa-solid fa-user-check"></i></div>
          </div>

          <div class="card stat-card">
            <div class="stat-info">
              <span class="stat-label">Pending Payrolls</span>
              <span class="stat-value">${pendingPaid}</span>
              <span class="stat-change down"><i class="fa-solid fa-triangle-exclamation"></i> Remaining</span>
            </div>
            <div class="stat-icon-wrapper danger"><i class="fa-solid fa-hourglass-half"></i></div>
          </div>
        </div>

        <div style="display: grid; grid-template-columns: 2fr 1fr; gap: 24px; margin-top: 32px;">
          <!-- Left Card: Shortcuts -->
          <div class="card">
            <div class="card-header">
              <h2 class="card-title">Employee Management Shortcuts</h2>
            </div>
            <p style="color: var(--text-gray); margin-bottom: 20px; font-size: 14px;">Use these direct links to perform daily operations on the organization database.</p>
            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 16px;">
              <a href="${pageContext.request.contextPath}/admin/add-employee.jsp" class="btn btn-primary"><i class="fa-solid fa-user-plus"></i> Add Employee</a>
              <a href="${pageContext.request.contextPath}/payroll?action=calculator" class="btn btn-secondary" style="border: 1px solid var(--border-color);"><i class="fa-solid fa-calculator"></i> Run Payroll Process</a>
              <a href="${pageContext.request.contextPath}/admin/reports.jsp" class="btn btn-secondary" style="border: 1px solid var(--border-color);"><i class="fa-solid fa-chart-pie"></i> Visual Analytics</a>
            </div>
          </div>

          <!-- Right Card: Recent activity placeholders -->
          <div class="card" style="padding: 24px 0 0 0;">
            <div style="padding: 0 24px 16px 24px; border-bottom: 1px solid var(--border-color);">
              <h2 class="card-title">Recent System Activities</h2>
            </div>
            <div class="dropdown-body" style="max-height: 300px;">
              <div class="notification-item">
                <div class="notification-icon info"><i class="fa-solid fa-shield"></i></div>
                <div class="notification-content">
                  <div class="notification-text">Admin session authenticated via database query.</div>
                  <div class="notification-time">Just now</div>
                </div>
              </div>
              <div class="notification-item">
                <div class="notification-icon success"><i class="fa-solid fa-file-invoice-dollar"></i></div>
                <div class="notification-content">
                  <div class="notification-text">June payroll generated for dynamic headcount logs.</div>
                  <div class="notification-time">1 hour ago</div>
                </div>
              </div>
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
