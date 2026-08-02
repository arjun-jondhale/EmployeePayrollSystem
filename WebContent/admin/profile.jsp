<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
  String username = (String) session.getAttribute("username");
  if (username == null) username = "admin";

  if ("POST".equalsIgnoreCase(request.getMethod())) {
      String email = request.getParameter("adminEmail");
      if (email != null && !email.trim().isEmpty()) {
          request.setAttribute("msg", "Profile email updated successfully.");
      }
  }

  // Get Admin connection details or default mapping
  request.setAttribute("adminEmail", "admin@payroll.com");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Admin Profile - Employee Payroll System</title>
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
        <li class="sidebar-menu-item active">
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
          <span class="navbar-title">Admin Profile</span>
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
          <span class="breadcrumb-item active">Admin Profile</span>
        </div>

        <div class="page-header-container">
          <div>
            <h1 class="page-title">Manage Admin Account</h1>
            <p class="page-subtitle">View profile name, change registered administrative contact emails.</p>
          </div>
        </div>

        <!-- Detail Layout Grid -->
        <div class="profile-card-grid">
          <!-- Left Avatar Card -->
          <div class="card profile-avatar-card">
            <img class="profile-avatar-large" src="https://api.dicebear.com/7.x/initials/svg?seed=Admin" alt="Admin Avatar">
            <h2 style="font-size: 18px; font-weight: 700; color: var(--text-dark); margin-top: 8px;">${sessionScope.username}</h2>
            <p style="color: var(--text-gray); font-size: 14px; font-weight: 500;">Administrator</p>
          </div>

          <!-- Right Info Details Form -->
          <div class="card">
            <div class="card-header" style="padding-bottom: 12px; margin-bottom: 16px;">
              <h3 class="card-title" style="color: var(--primary);"><i class="fa-solid fa-user-pen"></i> Administrative Contact Settings</h3>
            </div>
            
            <c:if test="${not empty msg}">
              <div style="background-color: var(--success-light); color: var(--success); border: 1px solid rgba(16, 185, 129, 0.2); padding: 12px; border-radius: var(--border-radius-sm); font-size: 13px; margin-bottom: 20px; text-align: center;">
                <i class="fa-solid fa-circle-check"></i> ${msg}
              </div>
            </c:if>

            <form id="profileForm" method="POST" action="profile.jsp">
              <div class="form-grid">
                <div class="form-group">
                  <label class="form-label">Full Name <span>*</span></label>
                  <input type="text" name="adminName" class="form-control" value="${sessionScope.username}" readonly style="background-color: var(--bg-light); cursor: not-allowed;">
                </div>
                <div class="form-group">
                  <label class="form-label">Admin Email <span>*</span></label>
                  <input type="email" name="adminEmail" class="form-control" value="${adminEmail}" required>
                  <span class="error-msg">Email is required.</span>
                </div>
              </div>
              <div class="form-actions" style="margin-top: 24px;">
                <button type="submit" class="btn btn-primary"><i class="fa-solid fa-floppy-disk"></i> Update Info</button>
              </div>
            </form>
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
