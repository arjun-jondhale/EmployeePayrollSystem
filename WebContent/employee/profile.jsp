<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>My Profile - Employee Payroll System</title>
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
        <li class="sidebar-menu-item active">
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
          <span class="navbar-title">My Profile File</span>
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
          <span class="breadcrumb-item active">My Profile</span>
        </div>

        <div class="page-header-container">
          <div>
            <h1 class="page-title">Personal Record Folder</h1>
            <p class="page-subtitle">Inspect personal particulars, active department codes and bank routing details.</p>
          </div>
        </div>

        <!-- Detail Layout Grid -->
        <div class="profile-card-grid">
          <!-- Left Avatar Card -->
          <div class="card profile-avatar-card" style="text-align: center; padding: 24px;">
            <div class="initials-avatar initials-avatar-lg" style="background-color: ${sessionScope.employee.avatarBgColor}">${sessionScope.employee.initials}</div>
            <h2 style="font-size: 20px; font-weight: 700; color: var(--text-dark); margin-top: 8px;">${sessionScope.employee.name}</h2>
            <p style="color: var(--primary); font-weight: 600; font-size: 14px; margin-bottom: 4px;">ID: ${sessionScope.employee.empId}</p>
            <p style="color: var(--text-gray); font-size: 14px; font-weight: 500;">${sessionScope.employee.designation}</p>
            <p style="color: var(--text-gray); font-size: 13px; margin-top: 2px;">Department: ${sessionScope.employee.department}</p>
            <span class="badge badge-success" style="margin-top: 10px; display: inline-block;">Active Employee</span>
          </div>

          <!-- Right Stack -->
          <div class="info-cards-stack">
            <!-- Card 1: Personal Info -->
            <div class="card">
              <div class="card-header" style="padding-bottom: 12px; margin-bottom: 16px;">
                <h3 class="card-title" style="color: var(--primary);"><i class="fa-solid fa-user"></i> Personal Information</h3>
              </div>
              <div class="detail-grid">
                <div class="detail-item">
                  <span class="detail-label">Employee ID</span>
                  <span class="detail-value">${sessionScope.employee.empId}</span>
                </div>
                <div class="detail-item">
                  <span class="detail-label">Gender</span>
                  <span class="detail-value">${sessionScope.employee.gender}</span>
                </div>
                <div class="detail-item">
                  <span class="detail-label">Date of Birth</span>
                  <span class="detail-value">${sessionScope.employee.dob}</span>
                </div>
                <div class="detail-item">
                  <span class="detail-label">Email Address</span>
                  <span class="detail-value">${sessionScope.employee.email}</span>
                </div>
                <div class="detail-item">
                  <span class="detail-label">Phone Number</span>
                  <span class="detail-value">${sessionScope.employee.phone}</span>
                </div>
                <div class="detail-item" style="grid-column: span 2;">
                  <span class="detail-label">Residential Address</span>
                  <span class="detail-value">${sessionScope.employee.address}</span>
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
                  <span class="detail-value">${sessionScope.employee.department}</span>
                </div>
                <div class="detail-item">
                  <span class="detail-label">Date of Joining</span>
                  <span class="detail-value">${sessionScope.employee.joiningDate}</span>
                </div>
                <div class="detail-item">
                  <span class="detail-label">Basic Monthly Salary</span>
                  <span class="detail-value" style="font-weight: 700; color: var(--primary-light);">
                    $<fmt:formatNumber value="${sessionScope.employee.basicSalary}" pattern="#,##0.00"/>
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
                  <span class="detail-value">${sessionScope.employee.bankName}</span>
                </div>
                <div class="detail-item">
                  <span class="detail-label">Account Number</span>
                  <span class="detail-value">${sessionScope.employee.accountNumber}</span>
                </div>
                <div class="detail-item">
                  <span class="detail-label">IFSC Code</span>
                  <span class="detail-value">${sessionScope.employee.ifscCode}</span>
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
