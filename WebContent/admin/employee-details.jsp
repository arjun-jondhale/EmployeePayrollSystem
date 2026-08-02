<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%
  String empId = request.getParameter("id");
  com.payroll.model.Employee emp = (com.payroll.model.Employee) request.getAttribute("employee");
  if (emp == null && empId != null) {
      com.payroll.dao.EmployeeDAO empDAO = new com.payroll.dao.EmployeeDAO();
      emp = empDAO.getEmployeeById(empId);
      request.setAttribute("employee", emp);
  }
  if (emp == null) {
      response.sendRedirect(request.getContextPath() + "/employees?action=list");
      return;
  }
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Employee Details - Employee Payroll System</title>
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
        <li class="sidebar-menu-item active">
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
          <span class="navbar-title">Employee File</span>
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
          <span class="breadcrumb-item"><a href="${pageContext.request.contextPath}/employees?action=list">Employees</a></span>
          <span class="breadcrumb-item active">Employee Details</span>
        </div>

        <div class="page-header-container">
          <div>
            <h1 class="page-title">Employee Profile</h1>
            <p class="page-subtitle">Detailed record file and payroll parameters.</p>
          </div>
          <div class="table-actions">
            <a href="${pageContext.request.contextPath}/employees?action=list" class="btn btn-secondary" style="border-color: var(--border-color);"><i class="fa-solid fa-arrow-left"></i> Back to List</a>
            <a href="${pageContext.request.contextPath}/admin/edit-employee.jsp?id=${employee.empId}" class="btn btn-primary"><i class="fa-solid fa-pen"></i> Edit Profile</a>
          </div>
        </div>

        <!-- Detail Layout Grid -->
        <div class="profile-card-grid">
          <!-- Left Avatar Card -->
          <div class="card profile-avatar-card" style="text-align: center; padding: 24px;">
            <div class="initials-avatar initials-avatar-lg" style="background-color: ${employee.avatarBgColor}">${employee.initials}</div>
            <h2 style="font-size: 20px; font-weight: 700; color: var(--text-dark); margin-top: 8px;">${employee.name}</h2>
            <p style="color: var(--primary); font-weight: 600; font-size: 14px; margin-bottom: 4px;">ID: ${employee.empId}</p>
            <p style="color: var(--text-gray); font-size: 14px; font-weight: 500;">${employee.designation}</p>
            <p style="color: var(--text-gray); font-size: 13px; margin-top: 2px;">Department: ${employee.department}</p>
            <span class="badge ${employee.status == 'Active' ? 'badge-success' : 'badge-danger'}" style="margin-top: 10px; display: inline-block;">${employee.status}</span>
          </div>

          <!-- Right Info Details Stack -->
          <div class="info-cards-stack">
            <!-- Card 1: Personal Info -->
            <div class="card">
              <div class="card-header" style="padding-bottom: 12px; margin-bottom: 16px;">
                <h3 class="card-title" style="color: var(--primary);"><i class="fa-solid fa-user"></i> Personal Information</h3>
              </div>
              <div class="detail-grid">
                <div class="detail-item">
                  <span class="detail-label">Employee ID</span>
                  <span class="detail-value">${employee.empId}</span>
                </div>
                <div class="detail-item">
                  <span class="detail-label">Gender</span>
                  <span class="detail-value">${employee.gender}</span>
                </div>
                <div class="detail-item">
                  <span class="detail-label">Date of Birth</span>
                  <span class="detail-value">${employee.dob}</span>
                </div>
                <div class="detail-item">
                  <span class="detail-label">Email Address</span>
                  <span class="detail-value">${employee.email}</span>
                </div>
                <div class="detail-item">
                  <span class="detail-label">Phone Number</span>
                  <span class="detail-value">${employee.phone}</span>
                </div>
                <div class="detail-item" style="grid-column: span 2;">
                  <span class="detail-label">Residential Address</span>
                  <span class="detail-value">${employee.address}</span>
                </div>
              </div>
            </div>

            <!-- Card 2: Employment Info -->
            <div class="card">
              <div class="card-header" style="padding-bottom: 12px; margin-bottom: 16px;">
                <h3 class="card-title" style="color: var(--primary);"><i class="fa-solid fa-briefcase"></i> Employment & Salary Details</h3>
              </div>
              <div class="detail-grid">
                <div class="detail-item">
                  <span class="detail-label">Department</span>
                  <span class="detail-value">${employee.department}</span>
                </div>
                <div class="detail-item">
                  <span class="detail-label">Date of Joining</span>
                  <span class="detail-value">${employee.joiningDate}</span>
                </div>
                <div class="detail-item">
                  <span class="detail-label">Basic Monthly Salary</span>
                  <span class="detail-value" style="font-weight: 700; color: var(--primary-light);">
                    $<fmt:formatNumber value="${employee.basicSalary}" pattern="#,##0.00"/>
                  </span>
                </div>
              </div>
            </div>

            <!-- Card 3: Bank Details -->
            <div class="card">
              <div class="card-header" style="padding-bottom: 12px; margin-bottom: 16px;">
                <h3 class="card-title" style="color: var(--primary);"><i class="fa-solid fa-building-columns"></i> Bank Account Details</h3>
              </div>
              <div class="detail-grid">
                <div class="detail-item">
                  <span class="detail-label">Bank Name</span>
                  <span class="detail-value">${employee.bankName}</span>
                </div>
                <div class="detail-item">
                  <span class="detail-label">Account Number</span>
                  <span class="detail-value">${employee.accountNumber}</span>
                </div>
                <div class="detail-item">
                  <span class="detail-label">IFSC Code</span>
                  <span class="detail-value">${employee.ifscCode}</span>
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
