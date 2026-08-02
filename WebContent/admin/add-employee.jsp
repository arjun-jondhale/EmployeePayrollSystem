<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Add Employee - Employee Payroll System</title>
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
          <span class="navbar-title">Add Employee</span>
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
          <span class="breadcrumb-item active">Add Employee</span>
        </div>

        <div class="page-header-container">
          <div>
            <h1 class="page-title">Register New Employee</h1>
            <p class="page-subtitle">Input personal, bank, and designation details to build employee profile.</p>
          </div>
        </div>

        <!-- Form Card -->
        <div class="card">
          <c:if test="${not empty error}">
            <div style="background-color: var(--danger-light); color: var(--danger); border: 1px solid rgba(239, 68, 68, 0.2); padding: 10px 14px; border-radius: var(--border-radius-sm); font-size: 13px; margin-bottom: 20px; text-align: center;">
              <i class="fa-solid fa-circle-exclamation"></i> ${error}
            </div>
          </c:if>

          <form id="employeeForm" method="POST" action="${pageContext.request.contextPath}/employees">
            <input type="hidden" name="action" value="add">
            <input type="hidden" name="formAction" value="add">
            <!-- Section 1: General Details -->
            <div class="card-header" style="border-bottom: 0; padding-bottom: 0; margin-bottom: 12px;">
              <h3 class="card-title" style="color: var(--primary); font-size: 15px;"><i class="fa-solid fa-user"></i> Personal Details</h3>
            </div>
            <div class="form-grid">
              <div class="form-group">
                <label class="form-label">Employee ID <span>*</span></label>
                <input type="text" name="employeeId" class="form-control" placeholder="E.g., EMP104" required>
                <span class="error-msg">Employee ID is required.</span>
              </div>

              <div class="form-group">
                <label class="form-label">Full Name <span>*</span></label>
                <input type="text" name="name" class="form-control" placeholder="E.g., Sahil Gupta" required>
                <span class="error-msg">Full name is required.</span>
              </div>

              <div class="form-group">
                <label class="form-label">Gender <span>*</span></label>
                <select name="gender" class="form-control" required>
                  <option value="">Select Gender</option>
                  <option value="Male">Male</option>
                  <option value="Female">Female</option>
                  <option value="Other">Other</option>
                </select>
                <span class="error-msg">Please select gender.</span>
              </div>

              <div class="form-group">
                <label class="form-label">Date of Birth <span>*</span></label>
                <input type="date" name="dob" class="form-control" required>
                <span class="error-msg">Please select date of birth.</span>
              </div>

              <div class="form-group">
                <label class="form-label">Email <span>*</span></label>
                <input type="email" name="email" class="form-control" placeholder="E.g., mscott@company.com" required>
                <span class="error-msg">Enter a valid email address.</span>
              </div>

              <div class="form-group">
                <label class="form-label">Phone <span>*</span></label>
                <input type="text" name="phone" class="form-control" placeholder="E.g., 9876543210 (10 digits)" required>
                <span class="error-msg">Enter a valid 10-digit phone number.</span>
              </div>

              <div class="form-group col-span-2">
                <label class="form-label">Address <span>*</span></label>
                <textarea name="address" class="form-control" placeholder="E.g., 1725 Slough Avenue, Scranton, PA" required></textarea>
                <span class="error-msg">Address is required.</span>
              </div>
            </div>

            <hr>

            <!-- Section 2: Employment Details -->
            <div class="card-header" style="border-bottom: 0; padding-bottom: 0; margin-bottom: 12px;">
              <h3 class="card-title" style="color: var(--primary); font-size: 15px;"><i class="fa-solid fa-briefcase"></i> Job & Designation Details</h3>
            </div>
            <div class="form-grid">
              <div class="form-group">
                <label class="form-label">Department <span>*</span></label>
                <select name="department" class="form-control" required>
                  <option value="">Select Department</option>
                  <option value="IT & Engineering">IT & Engineering</option>
                  <option value="Human Resources">Human Resources</option>
                  <option value="Finance & Accounts">Finance & Accounts</option>
                </select>
                <span class="error-msg">Please select a department.</span>
              </div>

              <div class="form-group">
                <label class="form-label">Designation <span>*</span></label>
                <input type="text" name="designation" class="form-control" placeholder="E.g., Regional Manager" required>
                <span class="error-msg">Designation is required.</span>
              </div>

              <div class="form-group">
                <label class="form-label">Date of Joining <span>*</span></label>
                <input type="date" name="joiningDate" class="form-control" required>
                <span class="error-msg">Please select joining date.</span>
              </div>

              <div class="form-group">
                <label class="form-label">Basic Salary (Monthly) <span>*</span></label>
                <input type="number" name="salary" class="form-control" placeholder="E.g., 45000" required>
                <span class="error-msg">Please enter a valid numeric salary.</span>
              </div>
            </div>

            <hr>

            <!-- Section 3: Bank Details -->
            <div class="card-header" style="border-bottom: 0; padding-bottom: 0; margin-bottom: 12px;">
              <h3 class="card-title" style="color: var(--primary); font-size: 15px;"><i class="fa-solid fa-building-columns"></i> Bank Account Information</h3>
            </div>
            <div class="form-grid">
              <div class="form-group">
                <label class="form-label">Bank Name <span>*</span></label>
                <input type="text" name="bankName" class="form-control" placeholder="E.g., State Bank of India" required>
                <span class="error-msg">Bank name is required.</span>
              </div>

              <div class="form-group">
                <label class="form-label">Account Number <span>*</span></label>
                <input type="text" name="accountNumber" class="form-control" placeholder="Enter bank account number" required>
                <span class="error-msg">Account number is required.</span>
              </div>

              <div class="form-group">
                <label class="form-label">IFSC Code <span>*</span></label>
                <input type="text" name="ifscCode" class="form-control" placeholder="E.g., SBIN0001234" required>
                <span class="error-msg">IFSC code is required.</span>
              </div>
            </div>

            <!-- Form Actions -->
            <div class="form-actions">
              <button type="reset" class="btn btn-secondary">Reset</button>
              <a href="${pageContext.request.contextPath}/employees?action=list" class="btn btn-secondary" style="border-color: var(--border-color);">Cancel</a>
              <button type="submit" class="btn btn-primary"><i class="fa-solid fa-floppy-disk"></i> Save Employee</button>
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
