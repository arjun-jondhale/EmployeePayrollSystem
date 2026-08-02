<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Employee Login - Employee Payroll System</title>
  <!-- Google Fonts & Font Awesome Icons -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="login-body">

  <div class="login-wrapper">
    <div class="login-header">
      <div class="logo-icon login-logo">
        <i class="fa-solid fa-user-tie"></i>
      </div>
      <h2 class="login-title">Employee Portal</h2>
      <p class="login-subtitle">Sign in to access salary history</p>
    </div>

    <!-- Error Alert from Servlet -->
    <c:if test="${not empty error}">
      <div style="background-color: var(--danger-light); color: var(--danger); border: 1px solid rgba(239, 68, 68, 0.2); padding: 10px 14px; border-radius: var(--border-radius-sm); font-size: 13px; margin-bottom: 20px; text-align: center;">
        <i class="fa-solid fa-circle-exclamation"></i> ${error}
      </div>
    </c:if>

    <form id="loginForm" method="POST" action="${pageContext.request.contextPath}/login">
      <!-- Hidden identifier for Employee authentication -->
      <input type="hidden" name="roleType" value="employee">

      <div class="form-group" style="margin-bottom: 20px;">
        <label class="form-label">Employee ID <span>*</span></label>
        <input type="text" name="employeeId" class="form-control" placeholder="Enter Employee ID (e.g. EMP101)" required>
      </div>

      <div class="form-group" style="margin-bottom: 20px;">
        <label class="form-label">Password <span>*</span></label>
        <input type="password" name="password" class="form-control" placeholder="Enter password (e.g. emp123)" required>
      </div>

      <button type="submit" class="btn btn-primary" style="width: 100%; padding: 12px;">
        <i class="fa-solid fa-right-to-bracket"></i> Login as Employee
      </button>
    </form>

    <div class="login-footer">
      Are you an HR Admin? <a href="${pageContext.request.contextPath}/admin/login.jsp">Login here</a>
    </div>
  </div>

  <script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>
