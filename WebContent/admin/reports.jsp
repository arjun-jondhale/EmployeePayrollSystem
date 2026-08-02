<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ page import="java.util.List" %>
<%
  com.payroll.dao.EmployeeDAO empDAO = new com.payroll.dao.EmployeeDAO();
  com.payroll.dao.DepartmentDAO deptDAO = new com.payroll.dao.DepartmentDAO();
  
  List<com.payroll.model.Employee> emps = empDAO.getEmployeesList("", "", "", 1, 100);
  List<com.payroll.model.Department> deps = deptDAO.getDepartmentsList();
  
  double maxSalary = 0;
  double minSalary = emps.isEmpty() ? 0 : emps.get(0).getBasicSalary();
  double sumSalary = 0;
  
  for (com.payroll.model.Employee e : emps) {
      double sal = e.getBasicSalary();
      if (sal > maxSalary) maxSalary = sal;
      if (sal < minSalary) minSalary = sal;
      sumSalary += sal;
  }
  double avgSalary = emps.isEmpty() ? 0 : (sumSalary / emps.size());
  
  request.setAttribute("maxSalary", maxSalary);
  request.setAttribute("minSalary", minSalary);
  request.setAttribute("avgSalary", avgSalary);
  request.setAttribute("empCount", emps.size());
  
  // Serialize name and salary arrays to parse in Javascript safely
  StringBuilder empNamesJson = new StringBuilder("[");
  StringBuilder empSalariesJson = new StringBuilder("[");
  for (int i = 0; i < emps.size(); i++) {
      if (i > 0) {
          empNamesJson.append(",");
          empSalariesJson.append(",");
      }
      empNamesJson.append("\"").append(emps.get(i).getName()).append("\"");
      empSalariesJson.append(emps.get(i).getBasicSalary());
  }
  empNamesJson.append("]");
  empSalariesJson.append("]");

  StringBuilder depNamesJson = new StringBuilder("[");
  StringBuilder depSalariesJson = new StringBuilder("[");
  for (int i = 0; i < deps.size(); i++) {
      if (i > 0) {
          depNamesJson.append(",");
          depSalariesJson.append(",");
      }
      depNamesJson.append("\"").append(deps.get(i).getName()).append("\"");
      
      double depSum = 0;
      for (com.payroll.model.Employee e : emps) {
          if (deps.get(i).getName().equals(e.getDepartment())) {
              depSum += e.getBasicSalary();
          }
      }
      depSalariesJson.append(depSum);
  }
  depNamesJson.append("]");
  depSalariesJson.append("]");

  request.setAttribute("empNamesJson", empNamesJson.toString());
  request.setAttribute("empSalariesJson", empSalariesJson.toString());
  request.setAttribute("depNamesJson", depNamesJson.toString());
  request.setAttribute("depSalariesJson", depSalariesJson.toString());
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Reports & Analytics - Employee Payroll System</title>
  <!-- Font Awesome CDN & Chart.js -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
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
        <li class="sidebar-menu-item active">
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
          <span class="navbar-title">Reports & Insights</span>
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
          <span class="breadcrumb-item active">Reports & Charts</span>
        </div>

        <div class="page-header-container">
          <div>
            <h1 class="page-title">Payroll Reports & Analytics</h1>
            <p class="page-subtitle">Organizational salary ranges, department headcount ratios, and salary layouts.</p>
          </div>
        </div>

        <!-- Metrics widgets -->
        <div class="stats-grid">
          <div class="card stat-card">
            <div class="stat-info">
              <span class="stat-label">Highest Base Salary</span>
              <span class="stat-value">$<fmt:formatNumber value="${maxSalary}" pattern="#,##0.00"/></span>
            </div>
            <div class="stat-icon-wrapper primary"><i class="fa-solid fa-circle-arrow-up"></i></div>
          </div>

          <div class="card stat-card">
            <div class="stat-info">
              <span class="stat-label">Lowest Base Salary</span>
              <span class="stat-value">$<fmt:formatNumber value="${minSalary}" pattern="#,##0.00"/></span>
            </div>
            <div class="stat-icon-wrapper danger"><i class="fa-solid fa-circle-arrow-down"></i></div>
          </div>

          <div class="card stat-card">
            <div class="stat-info">
              <span class="stat-label">Average Base Salary</span>
              <span class="stat-value">$<fmt:formatNumber value="${avgSalary}" pattern="#,##0.00"/></span>
            </div>
            <div class="stat-icon-wrapper success"><i class="fa-solid fa-calculator"></i></div>
          </div>

          <div class="card stat-card">
            <div class="stat-info">
              <span class="stat-label">Headcount Monitored</span>
              <span class="stat-value">${empCount}</span>
            </div>
            <div class="stat-icon-wrapper primary"><i class="fa-solid fa-users-rectangle"></i></div>
          </div>
        </div>

        <!-- Charts layouts -->
        <div class="charts-grid">
          <div class="card">
            <div class="card-header">
              <h2 class="card-title">Employee Salary Distribution</h2>
            </div>
            <div style="height: 320px; position: relative;">
              <canvas id="salaryChart"></canvas>
            </div>
          </div>

          <div class="card">
            <div class="card-header">
              <h2 class="card-title">Department Total Salary Expenses</h2>
            </div>
            <div style="height: 320px; position: relative; display: flex; justify-content: center;">
              <canvas id="departmentChart"></canvas>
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

  <!-- Chart rendering scripts using requests scope JSTN outputs -->
  <script>
    document.addEventListener("DOMContentLoaded", () => {
      const labelsList = ${empNamesJson};
      const salariesList = ${empSalariesJson};

      // Bar Chart
      const ctxSalary = document.getElementById("salaryChart").getContext("2d");
      new Chart(ctxSalary, {
        type: "bar",
        data: {
          labels: labelsList,
          datasets: [{
            label: "Base Monthly Salary ($)",
            data: salariesList,
            backgroundColor: "rgba(59, 130, 246, 0.7)",
            borderColor: "rgba(37, 99, 235, 1)",
            borderWidth: 1.5,
            borderRadius: 4
          }]
        },
        options: {
          responsive: true,
          plugins: { legend: { display: false } },
          scales: { y: { beginAtZero: true } }
        }
      });

      // Pie Chart
      const depLabels = ${depNamesJson};
      const depSums = ${depSalariesJson};

      const ctxDep = document.getElementById("departmentChart").getContext("2d");
      new Chart(ctxDep, {
        type: "doughnut",
        data: {
          labels: depLabels,
          datasets: [{
            data: depSums,
            backgroundColor: [
              "rgba(30, 58, 138, 0.8)",
              "rgba(59, 130, 246, 0.8)",
              "rgba(16, 185, 129, 0.8)"
            ],
            borderWidth: 1
          }]
        },
        options: {
          responsive: true,
          plugins: { legend: { position: "bottom" } }
        }
      });
    });
  </script>
  <script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>
