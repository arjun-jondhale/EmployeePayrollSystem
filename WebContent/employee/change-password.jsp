<%
  String empId = (String) session.getAttribute("empId");
  if (empId == null) {
      com.payroll.model.Employee empObj = (com.payroll.model.Employee) session.getAttribute("employee");
      if (empObj != null) empId = empObj.getEmpId();
  }
  if (empId == null) {
      com.payroll.model.User userObj = (com.payroll.model.User) session.getAttribute("user");
      if (userObj != null) empId = userObj.getEmpId();
  }
  
  if ("POST".equalsIgnoreCase(request.getMethod())) {
      String curr = request.getParameter("currPassword");
      String newPass = request.getParameter("newPassword");
      String confPass = request.getParameter("confPassword");
      
      if (curr == null || curr.trim().isEmpty()) {
          request.setAttribute("error", "Current password is required.");
      } else if (newPass == null || newPass.trim().isEmpty()) {
          request.setAttribute("error", "New password cannot be empty.");
      } else if (!newPass.equals(confPass)) {
          request.setAttribute("error", "New password and confirmation password do not match.");
      } else if (empId == null) {
          request.setAttribute("error", "Session expired. Please log in again.");
      } else {
          com.payroll.dao.UserDAO userDAO = new com.payroll.dao.UserDAO();
          boolean ok = userDAO.updatePassword(empId, curr.trim(), newPass.trim());
          if (ok) {
              request.setAttribute("msg", "Password updated successfully.");
          } else {
              request.setAttribute("error", "Current password is incorrect.");
          }
      }
  }
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Change Password - Employee Payroll System</title>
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
        <li class="sidebar-menu-item">
          <a href="${pageContext.request.contextPath}/employee/profile.jsp"><i class="fa-solid fa-id-card"></i><span>My Profile</span></a>
        </li>
        <li class="sidebar-menu-item">
          <a href="${pageContext.request.contextPath}/payroll?action=history&empId=${sessionScope.empId}"><i class="fa-solid fa-clock-rotate-left"></i><span>Salary Slips</span></a>
        </li>
        <li class="sidebar-menu-item active">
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
          <span class="navbar-title">Update Password Security</span>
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
          <span class="breadcrumb-item active">Security Settings</span>
        </div>

        <div class="page-header-container">
          <div>
            <h1 class="page-title">Change Account Password</h1>
            <p class="page-subtitle">Configure password complexity rules, update active security tokens.</p>
          </div>
        </div>

        <!-- Detail Layout Grid -->
        <div class="profile-card-grid">
          <!-- Left Avatar Card -->
          <div class="card profile-avatar-card" style="text-align: center; padding: 24px;">
            <div class="initials-avatar initials-avatar-lg" style="background-color: ${sessionScope.employee.avatarBgColor}">${sessionScope.employee.initials}</div>
            <h2 style="font-size: 20px; font-weight: 700; color: var(--text-dark); margin-top: 8px;">${sessionScope.username}</h2>
            <p style="color: var(--primary); font-weight: 600; font-size: 14px; margin-bottom: 4px;">ID: ${sessionScope.empId}</p>
            <p style="color: var(--text-gray); font-size: 14px; font-weight: 500;">${sessionScope.employee.designation}</p>
            <p style="color: var(--text-gray); font-size: 13px; margin-top: 2px;">Department: ${sessionScope.employee.department}</p>
          </div>

          <!-- Right Password Reset Form -->
          <div class="card">
            <div class="card-header" style="padding-bottom: 12px; margin-bottom: 16px;">
              <h3 class="card-title" style="color: var(--primary);"><i class="fa-solid fa-shield-halved"></i> Update Account Password</h3>
            </div>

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

            <form id="changePasswordForm" method="POST" action="change-password.jsp">
              <div class="form-grid" style="grid-template-columns: 1fr;">
                <div class="form-group">
                  <label class="form-label">Current Password <span>*</span></label>
                  <input type="password" name="currPassword" class="form-control" placeholder="Enter current password (mock: 'emp123')" required>
                </div>
                <div class="form-group">
                  <label class="form-label">New Password <span>*</span></label>
                  <input type="password" name="newPassword" class="form-control" placeholder="Enter new password (min. 6 chars)" required minlength="6">
                </div>
                <div class="form-group">
                  <label class="form-label">Confirm New Password <span>*</span></label>
                  <input type="password" name="confPassword" class="form-control" placeholder="Re-enter new password" required minlength="6">
                </div>
              </div>
              <div class="form-actions" style="margin-top: 24px;">
                <button type="submit" class="btn btn-primary"><i class="fa-solid fa-key"></i> Change Password</button>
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
