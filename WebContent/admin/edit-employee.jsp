<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
  // Robust pre-fetch helper: loads employee by ID if request attribute is missing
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
  <title>Edit Employee - Employee Payroll System</title>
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
          <span class="navbar-title">Edit Employee</span>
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
          <span class="breadcrumb-item active">Edit Employee</span>
        </div>

        <div class="page-header-container">
          <div>
            <h1 class="page-title">Edit Employee Information</h1>
            <p class="page-subtitle">Modify parameters and account statuses for the selected employee registry.</p>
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
            <input type="hidden" name="action" value="edit">
            <input type="hidden" name="formAction" value="edit">
            <input type="hidden" name="isEdit" value="true">
            <!-- Section 1: General Details -->
            <div class="card-header" style="border-bottom: 0; padding-bottom: 0; margin-bottom: 12px;">
              <h3 class="card-title" style="color: var(--primary); font-size: 15px;"><i class="fa-solid fa-user"></i> Personal Details</h3>
            </div>
            <div class="form-grid">
              <div class="form-group">
                <label class="form-label">Employee ID</label>
                <input type="text" name="employeeId" class="form-control" style="background-color: var(--bg-light); cursor: not-allowed;" value="${employee.empId}" readonly>
              </div>

              <div class="form-group">
                <label class="form-label">Full Name <span>*</span></label>
                <input type="text" name="name" class="form-control" value="${employee.name}" required>
                <span class="error-msg">Full name is required.</span>
              </div>

              <div class="form-group">
                <label class="form-label">Gender <span>*</span></label>
                <select name="gender" class="form-control" required>
                  <option value="Male" ${employee.gender == 'Male' ? 'selected' : ''}>Male</option>
                  <option value="Female" ${employee.gender == 'Female' ? 'selected' : ''}>Female</option>
                  <option value="Other" ${employee.gender == 'Other' ? 'selected' : ''}>Other</option>
                </select>
                <span class="error-msg">Please select gender.</span>
              </div>

              <div class="form-group">
                <label class="form-label">Date of Birth <span>*</span></label>
                <input type="date" name="dob" class="form-control" value="${employee.dob}" required>
                <span class="error-msg">Please select date of birth.</span>
              </div>

              <div class="form-group">
                <label class="form-label">Email <span>*</span></label>
                <input type="email" name="email" class="form-control" value="${employee.email}" required>
                <span class="error-msg">Enter a valid email address.</span>
              </div>

              <div class="form-group">
                <label class="form-label">Phone <span>*</span></label>
                <input type="text" name="phone" class="form-control" value="${employee.phone}" required>
                <span class="error-msg">Enter a valid 10-digit phone number.</span>
              </div>

              <div class="form-group col-span-2">
                <label class="form-label">Address <span>*</span></label>
                <textarea name="address" class="form-control" required>${employee.address}</textarea>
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
                  <option value="IT & Engineering" ${employee.department == 'IT & Engineering' ? 'selected' : ''}>IT & Engineering</option>
                  <option value="Human Resources" ${employee.department == 'Human Resources' ? 'selected' : ''}>Human Resources</option>
                  <option value="Finance & Accounts" ${employee.department == 'Finance & Accounts' ? 'selected' : ''}>Finance & Accounts</option>
                </select>
                <span class="error-msg">Please select a department.</span>
              </div>

              <div class="form-group">
                <label class="form-label">Designation <span>*</span></label>
                <input type="text" name="designation" class="form-control" value="${employee.designation}" required>
                <span class="error-msg">Designation is required.</span>
              </div>

              <div class="form-group">
                <label class="form-label">Date of Joining <span>*</span></label>
                <input type="date" name="joiningDate" class="form-control" value="${employee.joiningDate}" required>
                <span class="error-msg">Please select joining date.</span>
              </div>

              <div class="form-group">
                <label class="form-label">Basic Salary (Monthly) <span>*</span></label>
                <input type="number" name="salary" class="form-control" value="${employee.basicSalary}" required>
                <span class="error-msg">Please enter a valid numeric salary.</span>
              </div>

              <div class="form-group">
                <label class="form-label">Status <span>*</span></label>
                <select name="status" class="form-control" required>
                  <option value="Active" ${employee.status == 'Active' ? 'selected' : ''}>Active</option>
                  <option value="Inactive" ${employee.status == 'Inactive' ? 'selected' : ''}>Inactive</option>
                </select>
                <span class="error-msg">Please select status.</span>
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
                <input type="text" name="bankName" class="form-control" value="${employee.bankName}" required>
                <span class="error-msg">Bank name is required.</span>
              </div>

              <div class="form-group">
                <label class="form-label">Account Number <span>*</span></label>
                <input type="text" name="accountNumber" class="form-control" value="${employee.accountNumber}" required>
                <span class="error-msg">Account number is required.</span>
              </div>

              <div class="form-group">
                <label class="form-label">IFSC Code <span>*</span></label>
                <input type="text" name="ifscCode" class="form-control" value="${employee.ifscCode}" required>
                <span class="error-msg">IFSC code is required.</span>
              </div>
            </div>

            <!-- Form Actions -->
            <div class="form-actions">
              <a href="${pageContext.request.contextPath}/employees?action=list" class="btn btn-secondary" style="border-color: var(--border-color);">Cancel</a>
              <button type="submit" class="btn btn-primary"><i class="fa-solid fa-floppy-disk"></i> Save Changes</button>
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
