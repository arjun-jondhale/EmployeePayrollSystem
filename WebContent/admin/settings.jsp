<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
  com.payroll.dao.PayrollDAO payDAO = new com.payroll.dao.PayrollDAO();
  
  // Handle form post updates
  if ("POST".equalsIgnoreCase(request.getMethod())) {
      try {
          double hra = Double.parseDouble(request.getParameter("hraPercent"));
          double da = Double.parseDouble(request.getParameter("daPercent"));
          double pf = Double.parseDouble(request.getParameter("pfPercent"));
          String name = request.getParameter("companyName");
          String address = request.getParameter("companyAddress");
          
          if (hra >= 0 && da >= 0 && pf >= 0 && name != null && !name.trim().isEmpty()) {
              com.payroll.model.Settings s = new com.payroll.model.Settings(1, hra, da, pf, name.trim(), address.trim());
              boolean updated = payDAO.updateSettings(s);
              if (updated) {
                  request.setAttribute("msg", "System configurations updated successfully.");
              } else {
                  request.setAttribute("error", "Failed to update configurations in the database.");
              }
          } else {
              request.setAttribute("error", "Please provide valid numeric rates and company name.");
          }
      } catch (Exception e) {
          request.setAttribute("error", "Error processing settings: " + e.getMessage());
      }
  }

  com.payroll.model.Settings settings = payDAO.getSettings();
  request.setAttribute("settings", settings);
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>HR Settings - Employee Payroll System</title>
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
        <li class="sidebar-menu-item active">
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
          <span class="navbar-title">System Settings</span>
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
          <span class="breadcrumb-item active">Settings</span>
        </div>

        <div class="page-header-container">
          <div>
            <h1 class="page-title">Payroll Parameter Configurations</h1>
            <p class="page-subtitle">Configure default earnings HRA/DA percentages, PF deductions, company name and location details.</p>
          </div>
        </div>

        <!-- Form Card -->
        <div class="card">
          <!-- Notification Alert messages -->
          <c:if test="${not empty msg}">
            <div style="background-color: var(--success-light); color: var(--success); border: 1px solid rgba(16, 185, 129, 0.2); padding: 12px; border-radius: var(--border-radius-sm); font-size: 13px; margin-bottom: 20px; text-align: center;">
              <i class="fa-solid fa-circle-check"></i> ${msg}
            </div>
          </c:if>
          <c:if test="${not empty error}">
            <div style="background-color: var(--danger-light); color: var(--danger); border: 1px solid rgba(239, 68, 68, 0.2); padding: 12px; border-radius: var(--border-radius-sm); font-size: 13px; margin-bottom: 20px; text-align: center;">
              <i class="fa-solid fa-circle-exclamation"></i> ${error}
            </div>
          </c:if>

          <form id="settingsForm" method="POST" action="settings.jsp">
            <!-- Section 1: Rates -->
            <div class="card-header" style="border-bottom: 0; padding-bottom: 0; margin-bottom: 12px;">
              <h3 class="card-title" style="color: var(--primary); font-size: 15px;"><i class="fa-solid fa-calculator"></i> Default Calculations Rates</h3>
            </div>
            <div class="form-grid">
              <div class="form-group">
                <label class="form-label">House Rent Allowance (HRA) (%) <span>*</span></label>
                <input type="number" name="hraPercent" class="form-control" value="${settings.hraPercent}" required min="0" max="100">
                <span class="error-msg">HRA is required.</span>
              </div>

              <div class="form-group">
                <label class="form-label">Dearness Allowance (DA) (%) <span>*</span></label>
                <input type="number" name="daPercent" class="form-control" value="${settings.daPercent}" required min="0" max="100">
                <span class="error-msg">DA is required.</span>
              </div>

              <div class="form-group">
                <label class="form-label">Provident Fund (PF) (%) <span>*</span></label>
                <input type="number" name="pfPercent" class="form-control" value="${settings.pfPercent}" required min="0" max="100">
                <span class="error-msg">PF is required.</span>
              </div>
            </div>

            <hr>

            <!-- Section 2: Details -->
            <div class="card-header" style="border-bottom: 0; padding-bottom: 0; margin-bottom: 12px;">
              <h3 class="card-title" style="color: var(--primary); font-size: 15px;"><i class="fa-solid fa-briefcase"></i> Company Profile Details</h3>
            </div>
            <div class="form-grid">
              <div class="form-group">
                <label class="form-label">Registered Corporate Name <span>*</span></label>
                <input type="text" name="companyName" class="form-control" value="${settings.companyName}" required>
                <span class="error-msg">Name is required.</span>
              </div>

              <div class="form-group col-span-2">
                <label class="form-label">Registered Corporate Address <span>*</span></label>
                <textarea name="companyAddress" class="form-control" required>${settings.companyAddress}</textarea>
                <span class="error-msg">Address is required.</span>
              </div>
            </div>

            <!-- Form Actions -->
            <div class="form-actions">
              <button type="submit" class="btn btn-primary"><i class="fa-solid fa-floppy-disk"></i> Save Configurations</button>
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
