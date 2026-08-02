<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Admin Login - Employee Payroll System</title>
  <!-- Google Fonts & Font Awesome Icons -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="login-body">

  <div class="login-wrapper">
    <div class="login-header">
      <div class="logo-icon login-logo">
        <i class="fa-solid fa-file-invoice-dollar"></i>
      </div>
      <h2 class="login-title">Vortex HR</h2>
      <p class="login-subtitle">Sign in to Admin Dashboard</p>
    </div>

    <!-- Error Alert from Servlet -->
    <c:if test="${not empty error}">
      <div style="background-color: var(--danger-light); color: var(--danger); border: 1px solid rgba(239, 68, 68, 0.2); padding: 10px 14px; border-radius: var(--border-radius-sm); font-size: 13px; margin-bottom: 20px; text-align: center;">
        <i class="fa-solid fa-circle-exclamation"></i> ${error}
      </div>
    </c:if>

    <form id="loginForm" method="POST" action="${pageContext.request.contextPath}/login">
      <!-- Hidden identifier for Admin authentication -->
      <input type="hidden" name="roleType" value="admin">

      <div class="form-group" style="margin-bottom: 20px;">
        <label class="form-label">Username <span>*</span></label>
        <input type="text" name="username" class="form-control" placeholder="Enter admin username" required>
      </div>

      <div class="form-group" style="margin-bottom: 20px;">
        <label class="form-label">Password <span>*</span></label>
        <input type="password" name="password" class="form-control" placeholder="Enter admin password" required>
      </div>

      <div class="form-footer-options">
        <label class="checkbox-label">
          <input type="checkbox" name="remember"> Remember Me
        </label>
        <a href="#" class="forgot-password-link" onclick="alert('System Admin credentials: admin / admin123')">Forgot Password?</a>
      </div>

      <button type="submit" class="btn btn-primary" style="width: 100%; padding: 12px;">
        <i class="fa-solid fa-right-to-bracket"></i> Login as Admin
      </button>
    </form>

    <div class="login-footer">
      Are you an Employee? <a href="${pageContext.request.contextPath}/employee/login.jsp">Login here</a>
    </div>
  </div>

  <script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>
