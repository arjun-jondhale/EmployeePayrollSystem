<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Employees List - Employee Payroll System</title>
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
          <span class="navbar-title">Employee Registry</span>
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
          <span class="breadcrumb-item active">Employees</span>
        </div>

        <div class="page-header-container">
          <div>
            <h1 class="page-title">Employees Registry</h1>
            <p class="page-subtitle">Search, filter and manage active and terminated staff records.</p>
          </div>
          <a href="${pageContext.request.contextPath}/admin/add-employee.jsp" class="btn btn-primary"><i class="fa-solid fa-plus"></i> Add Employee</a>
        </div>

        <!-- Filter Bar Form -->
        <form method="GET" action="${pageContext.request.contextPath}/employees" class="filter-bar">
          <input type="hidden" name="action" value="list">
          
          <div class="search-input-wrapper">
            <i class="fa-solid fa-magnifying-glass"></i>
            <input type="text" name="search" class="search-input" value="${param.search}" placeholder="Search by name, ID, email...">
          </div>

          <div class="filter-group">
            <select class="form-select-sm" name="department" onchange="this.form.submit()">
              <option value="">All Departments</option>
              <option value="IT & Engineering" ${param.department == 'IT & Engineering' ? 'selected' : ''}>IT & Engineering</option>
              <option value="Human Resources" ${param.department == 'Human Resources' ? 'selected' : ''}>Human Resources</option>
              <option value="Finance & Accounts" ${param.department == 'Finance & Accounts' ? 'selected' : ''}>Finance & Accounts</option>
            </select>

            <select class="form-select-sm" name="status" onchange="this.form.submit()">
              <option value="">All Statuses</option>
              <option value="Active" ${param.status == 'Active' ? 'selected' : ''}>Active</option>
              <option value="Inactive" ${param.status == 'Inactive' ? 'selected' : ''}>Inactive</option>
            </select>

            <button type="submit" class="btn btn-secondary btn-sm" style="border: 1px solid var(--border-color);">Apply</button>
          </div>
        </form>

        <!-- Table Card -->
        <div class="card" style="padding: 0; overflow: hidden;">
          <div class="table-responsive">
            <table class="custom-table">
              <thead>
                <tr>
                  <th>Emp ID</th>
                  <th>Photo</th>
                  <th>Name</th>
                  <th>Department</th>
                  <th>Designation</th>
                  <th>Email</th>
                  <th>Phone</th>
                  <th>Base Salary</th>
                  <th>Status</th>
                  <th>Actions</th>
                </tr>
              </thead>
              <tbody>
                <c:forEach var="e" items="${employees}">
                  <tr>
                    <td><strong>${e.empId}</strong></td>
                    <td>
                      <div class="initials-avatar initials-avatar-sm" style="background-color: ${e.avatarBgColor}">${e.initials}</div>
                    </td>
                    <td>
                      <div class="table-user-name">${e.name}</div>
                    </td>
                    <td>${e.department}</td>
                    <td>${e.designation}</td>
                    <td>${e.email}</td>
                    <td>${e.phone}</td>
                    <td>$<fmt:formatNumber value="${e.basicSalary}" pattern="#,##0.00"/></td>
                    <td>
                      <span class="badge ${e.status == 'Active' ? 'badge-success' : 'badge-danger'}">${e.status}</span>
                    </td>
                    <td>
                      <div class="table-actions">
                        <a href="${pageContext.request.contextPath}/employees?action=view&id=${e.empId}" class="btn btn-secondary btn-icon btn-sm" title="View details"><i class="fa-solid fa-eye"></i></a>
                        <a href="${pageContext.request.contextPath}/admin/edit-employee.jsp?id=${e.empId}" class="btn btn-secondary btn-icon btn-sm" title="Edit employee"><i class="fa-solid fa-pen"></i></a>
                        <a href="${pageContext.request.contextPath}/employees?action=delete&id=${e.empId}" 
                           class="btn btn-danger btn-icon btn-sm" 
                           onclick="return confirm('Are you sure you want to delete employee ${e.name}?')" 
                           title="Delete employee"><i class="fa-solid fa-trash-can"></i></a>
                      </div>
                    </td>
                  </tr>
                </c:forEach>
                <c:if test="${empty employees}">
                  <tr>
                    <td colspan="10" style="text-align: center; color: var(--text-light); padding: 40px;">No employees matching criteria were found in the database.</td>
                  </tr>
                </c:if>
              </tbody>
            </table>
          </div>
        </div>

        <!-- Pagination -->
        <div class="pagination-container">
          <div class="pagination-info">Showing page ${page} of ${totalPages > 0 ? totalPages : 1} (${totalEmployees} entries total)</div>
          <ul class="pagination-list">
            <li class="pagination-item ${page == 1 ? 'disabled' : ''}">
              <a href="${pageContext.request.contextPath}/employees?action=list&page=${page - 1}&search=${param.search}&department=${param.department}&status=${param.status}" class="btn btn-secondary btn-icon btn-sm"><i class="fa-solid fa-chevron-left"></i></a>
            </li>
            <c:forEach var="pNum" begin="1" end="${totalPages}">
              <li class="pagination-item ${page == pNum ? 'active' : ''}">
                <a href="${pageContext.request.contextPath}/employees?action=list&page=${pNum}&search=${param.search}&department=${param.department}&status=${param.status}" class="btn btn-secondary btn-icon btn-sm">${pNum}</a>
              </li>
            </c:forEach>
            <li class="pagination-item ${page == totalPages || totalPages == 0 ? 'disabled' : ''}">
              <a href="${pageContext.request.contextPath}/employees?action=list&page=${page + 1}&search=${param.search}&department=${param.department}&status=${param.status}" class="btn btn-secondary btn-icon btn-sm"><i class="fa-solid fa-chevron-right"></i></a>
            </li>
          </ul>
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
