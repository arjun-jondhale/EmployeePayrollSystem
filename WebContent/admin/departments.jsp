<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Departments - Employee Payroll System</title>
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
        <li class="sidebar-menu-item active">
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
          <span class="navbar-title">Department Management</span>
        </div>

        <div class="navbar-right">
          <!-- User Profile Display -->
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
          <span class="breadcrumb-item active">Departments</span>
        </div>

        <div class="page-header-container">
          <div>
            <h1 class="page-title">Departments Overview</h1>
            <p class="page-subtitle">Configure organization departments, codes, and designate active managers.</p>
          </div>
          <a href="${pageContext.request.contextPath}/admin/add-department.jsp" class="btn btn-primary"><i class="fa-solid fa-plus"></i> Add Department</a>
        </div>

        <!-- Table Card -->
        <div class="card" style="padding: 0; overflow: hidden;">
          <div class="table-responsive">
            <table class="custom-table">
              <thead>
                <tr>
                  <th>Department ID</th>
                  <th>Department Name</th>
                  <th>Manager Name</th>
                  <th>Headcount Status</th>
                  <th>Actions</th>
                </tr>
              </thead>
              <tbody>
                <c:forEach var="d" items="${departments}">
                  <tr>
                    <td><strong>${d.deptId}</strong></td>
                    <td>${d.name}</td>
                    <td>${d.manager}</td>
                    <td><span class="badge badge-info">${d.totalEmployees} Employees</span></td>
                    <td>
                      <div class="table-actions">
                        <a href="${pageContext.request.contextPath}/departments?action=delete&id=${d.deptId}" 
                           class="btn btn-danger btn-icon btn-sm" 
                           onclick="return confirm('Are you sure you want to delete this department? All employees in this division will be modified.')" 
                           title="Delete department"><i class="fa-solid fa-trash-can"></i></a>
                      </div>
                    </td>
                  </tr>
                </c:forEach>
                <c:if var="emptyDeps" test="${empty departments}">
                  <tr>
                    <td colspan="5" style="text-align: center; color: var(--text-light); padding: 40px;">No departments registered in the database yet.</td>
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
