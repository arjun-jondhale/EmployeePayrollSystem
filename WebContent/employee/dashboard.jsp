<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%
  com.payroll.model.Employee emp = (com.payroll.model.Employee) session.getAttribute("employee");
  if (emp != null) {
      com.payroll.dao.PayrollDAO payDAO = new com.payroll.dao.PayrollDAO();
      java.util.List<com.payroll.model.PayrollRecord> list = payDAO.getPayrollHistoryByEmp(emp.getEmpId());
      com.payroll.model.PayrollRecord lastSlip = list.isEmpty() ? null : list.get(0);
      request.setAttribute("lastSlip", lastSlip);
  }
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Employee Dashboard - Employee Payroll System</title>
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
        <li class="sidebar-menu-item active">
          <a href="${pageContext.request.contextPath}/employee/dashboard.jsp"><i class="fa-solid fa-chart-pie"></i><span>Dashboard</span></a>
        </li>
        <li class="sidebar-menu-item">
          <a href="${pageContext.request.contextPath}/employee/profile.jsp"><i class="fa-solid fa-id-card"></i><span>My Profile</span></a>
        </li>
        <li class="sidebar-menu-item">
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
          <span class="navbar-title">My Dashboard</span>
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
          <span class="breadcrumb-item active">Dashboard</span>
        </div>

        <div class="page-header-container">
          <div>
            <h1 class="page-title">Welcome, ${sessionScope.username}!</h1>
            <p class="page-subtitle">Inspect your base earnings record, pending claims, and leave metrics.</p>
          </div>
        </div>

        <!-- Employee stats cards -->
        <div class="stats-grid" style="grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));">
          <div class="card stat-card">
            <div class="stat-info">
              <span class="stat-label">Basic Monthly Salary</span>
              <span class="stat-value">$<fmt:formatNumber value="${sessionScope.employee.basicSalary}" pattern="#,##0.00"/></span>
              <span class="stat-change up"><i class="fa-solid fa-calendar"></i> Base Grade</span>
            </div>
            <div class="stat-icon-wrapper primary"><i class="fa-solid fa-money-bill-wave"></i></div>
          </div>

          <div class="card stat-card">
            <div class="stat-info">
              <span class="stat-label">Last Paid Salary (Net)</span>
              <span class="stat-value">
                <c:choose>
                  <c:when test="${not empty lastSlip}">
                    $<fmt:formatNumber value="${lastSlip.net}" pattern="#,##0.00"/>
                  </c:when>
                  <c:otherwise>$0.00</c:otherwise>
                </c:choose>
              </span>
              <span class="stat-change up">
                <c:choose>
                  <c:when test="${not empty lastSlip}">
                    Paid for ${lastSlip.month} ${lastSlip.year}
                  </c:when>
                  <c:otherwise>No payments registered</c:otherwise>
                </c:choose>
              </span>
            </div>
            <div class="stat-icon-wrapper success"><i class="fa-solid fa-file-invoice-dollar"></i></div>
          </div>

          <div class="card stat-card">
            <div class="stat-info">
              <span class="stat-label">Leave Balance</span>
              <span class="stat-value">18 Days</span>
              <span class="stat-change warning"><i class="fa-solid fa-umbrella-beach"></i> Annual Allotted</span>
            </div>
            <div class="stat-icon-wrapper warning"><i class="fa-solid fa-plane-departure"></i></div>
          </div>
        </div>

        <div style="display: grid; grid-template-columns: 2fr 1fr; gap: 24px; margin-top: 32px;">
          <!-- Shortcuts -->
          <div class="card">
            <div class="card-header">
              <h2 class="card-title">Employee Shortcuts</h2>
            </div>
            <p style="color: var(--text-gray); margin-bottom: 20px; font-size: 14px;">Quickly view your bank account parameters or inspect pay archives.</p>
            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 16px;">
              <a href="${pageContext.request.contextPath}/employee/profile.jsp" class="btn btn-primary"><i class="fa-solid fa-user"></i> View Profile details</a>
              <a href="${pageContext.request.contextPath}/payroll?action=history&empId=${sessionScope.empId}" class="btn btn-secondary" style="border: 1px solid var(--border-color);"><i class="fa-solid fa-clock-rotate-left"></i> Payslip History</a>
            </div>
          </div>

          <!-- Notification Desk -->
          <div class="card" style="padding: 24px 0 0 0;">
            <div style="padding: 0 24px 16px 24px; border-bottom: 1px solid var(--border-color);">
              <h2 class="card-title">Personal Notification Desk</h2>
            </div>
            <div class="dropdown-body">
              <div class="notification-item">
                <div class="notification-icon success"><i class="fa-solid fa-file-invoice-dollar"></i></div>
                <div class="notification-content">
                  <div class="notification-text">Salary slip for June 2026 is ready to download.</div>
                  <div class="notification-time">June 30, 2026</div>
                </div>
              </div>
              <div class="notification-item">
                <div class="notification-icon info"><i class="fa-solid fa-cake-candles"></i></div>
                <div class="notification-content">
                  <div class="notification-text">Happy Birthday! Vortex HR team wishes you a great day ahead.</div>
                  <div class="notification-time">July 10, 2026</div>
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
