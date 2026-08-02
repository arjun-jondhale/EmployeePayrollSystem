// Employee Payroll Management System - WebContent script.js

document.addEventListener("DOMContentLoaded", () => {
  setupUIEvents();
  setupFormCalculations();
});

// UI Toggles, Modals and Alerts
function setupUIEvents() {
  // Mobile Hamburger menu toggle
  const mobileToggle = document.querySelector(".mobile-menu-toggle");
  if (mobileToggle) {
    mobileToggle.addEventListener("click", () => {
      const sidebar = document.querySelector(".sidebar");
      if (sidebar) sidebar.classList.toggle("sidebar-open");
    });
  }

  // Desktop Sidebar Collapse toggle
  const desktopToggle = document.querySelector(".sidebar-toggle-btn");
  if (desktopToggle) {
    desktopToggle.addEventListener("click", () => {
      const layout = document.querySelector(".app-layout");
      if (layout) {
        layout.classList.toggle("sidebar-collapsed");
        const collapsed = layout.classList.contains("sidebar-collapsed");
        localStorage.setItem("sidebarCollapsed", collapsed ? "true" : "false");
      }
    });
  }

  // Load Saved Sidebar collapse state
  const savedCollapseState = localStorage.getItem("sidebarCollapsed");
  const layout = document.querySelector(".app-layout");
  if (savedCollapseState === "true" && layout) {
    layout.classList.add("sidebar-collapsed");
  }

  // Profile triggers
  const profileTrigger = document.querySelector(".user-profile-trigger");
  if (profileTrigger) {
    profileTrigger.addEventListener("click", (e) => {
      e.stopPropagation();
      document.getElementById("profileDropdown")?.classList.toggle("show");
      document.getElementById("notificationDropdown")?.classList.remove("show");
    });
  }

  // Notification triggers
  const notifTrigger = document.getElementById("notificationTrigger");
  if (notifTrigger) {
    notifTrigger.addEventListener("click", (e) => {
      e.stopPropagation();
      document.getElementById("notificationDropdown")?.classList.toggle("show");
      document.getElementById("profileDropdown")?.classList.remove("show");
    });
  }

  // Close dropdowns on document click
  document.addEventListener("click", () => {
    document.getElementById("profileDropdown")?.classList.remove("show");
    document.getElementById("notificationDropdown")?.classList.remove("show");
  });

  // Modal Cancel triggers
  document.addEventListener("click", (e) => {
    if (e.target.classList.contains("modal-overlay") || e.target.classList.contains("modal-close-btn") || e.target.classList.contains("btn-close-modal")) {
      hideModal();
    }
  });

  // Form Validation Styling Triggers
  const forms = document.querySelectorAll("form");
  forms.forEach(form => {
    form.addEventListener("submit", (e) => {
      if (!validateForm(form)) {
        e.preventDefault();
        showAlert("Validation Failure", "Please check all fields and fill them correctly.", "danger");
      }
    });
  });
}

// Validation Logic
function validateForm(form) {
  let isValid = true;
  const controls = form.querySelectorAll(".form-control");
  controls.forEach(ctrl => {
    const parent = ctrl.closest(".form-group");
    if (!parent) return;

    parent.classList.remove("invalid");

    // Required check
    if (ctrl.required && !ctrl.value.trim()) {
      parent.classList.add("invalid");
      isValid = false;
      return;
    }

    // Email Check
    if (ctrl.type === "email" && ctrl.value.trim()) {
      const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
      if (!emailRegex.test(ctrl.value.trim())) {
        parent.classList.add("invalid");
        isValid = false;
        return;
      }
    }

    // Phone Check (10 digits)
    if (ctrl.name === "phone" && ctrl.value.trim()) {
      const phoneRegex = /^\d{10}$/;
      if (!phoneRegex.test(ctrl.value.trim())) {
        parent.classList.add("invalid");
        isValid = false;
        return;
      }
    }

    // Salary Numeric Check
    if (ctrl.name === "salary" && ctrl.value.trim()) {
      const val = parseFloat(ctrl.value);
      if (isNaN(val) || val <= 0) {
        parent.classList.add("invalid");
        isValid = false;
        return;
      }
    }
  });
  return isValid;
}

// Calculator logic for payroll generating screen
function setupFormCalculations() {
  const form = document.getElementById("payrollForm");
  if (!form) return;

  const selectEmp = form.employeeId;
  
  // Basic salary lookup triggers auto percentage rate variables
  if (selectEmp) {
    selectEmp.addEventListener("change", () => {
      const selectedOption = selectEmp.options[selectEmp.selectedIndex];
      const salary = parseFloat(selectedOption.dataset.salary || 0);

      if (salary > 0) {
        form.basicSalary.value = salary;

        // Get HRA/DA/PF config percents from settings variables
        const hraPct = parseFloat(form.dataset.hraPercent || 10);
        const daPct = parseFloat(form.dataset.daPercent || 5);
        const pfPct = parseFloat(form.dataset.pfPercent || 12);

        form.hra.value = Math.round(salary * (hraPct / 100));
        form.da.value = Math.round(salary * (daPct / 100));
        form.pf.value = Math.round(salary * (pfPct / 100));

        calculateFormTotals(form);
      }
    });
  }

  // Bind key inputs updates triggers
  const triggers = form.querySelectorAll(".calc-trigger");
  triggers.forEach(input => {
    input.addEventListener("input", () => calculateFormTotals(form));
  });

  const btnCalculate = document.getElementById("btnCalculate");
  if (btnCalculate) {
    btnCalculate.addEventListener("click", () => {
      calculateFormTotals(form);
      showAlert("Calculation Updated", "Gross and Net totals recalculated successfully.", "info");
    });
  }
}

function calculateFormTotals(form) {
  const basic = parseFloat(form.basicSalary.value || 0);
  const hra = parseFloat(form.hra.value || 0);
  const da = parseFloat(form.da.value || 0);
  const bonus = parseFloat(form.bonus.value || 0);
  const overtime = parseFloat(form.overtime.value || 0);

  const pf = parseFloat(form.pf.value || 0);
  const profTax = parseFloat(form.profTax.value || 0);
  const incomeTax = parseFloat(form.incomeTax.value || 0);
  const otherDeductions = parseFloat(form.otherDeductions.value || 0);

  const gross = basic + hra + da + bonus + overtime;
  const deductions = pf + profTax + incomeTax + otherDeductions;
  const net = gross - deductions;

  form.grossSalary.value = gross.toFixed(2);
  form.totalDeductions.value = deductions.toFixed(2);
  form.netSalary.value = net.toFixed(2);
}

// Alert toast popup builder
function showAlert(title, desc, type = "success") {
  let alertContainer = document.querySelector(".alert-container");
  if (!alertContainer) {
    alertContainer = document.createElement("div");
    alertContainer.className = "alert-container";
    document.body.appendChild(alertContainer);
  }

  const alertItem = document.createElement("div");
  alertItem.className = `alert-message ${type}`;

  const iconClass = type === "success" ? "fa-circle-check" : type === "danger" ? "fa-circle-xmark" : type === "warning" ? "fa-circle-exclamation" : "fa-circle-info";

  alertItem.innerHTML = `
    <i class="fa-solid ${iconClass}"></i>
    <div class="alert-content">
      <div class="alert-title">${title}</div>
      <div class="alert-desc">${desc}</div>
    </div>
    <button class="alert-close"><i class="fa-solid fa-xmark"></i></button>
  `;

  alertContainer.appendChild(alertItem);

  alertItem.querySelector(".alert-close").addEventListener("click", () => {
    alertItem.remove();
  });

  setTimeout(() => {
    alertItem.style.opacity = "0";
    alertItem.style.transform = "translateX(100%)";
    alertItem.style.transition = "all 0.4s ease";
    setTimeout(() => alertItem.remove(), 400);
  }, 4000);
}

// Global Confirmation Modal Setup
let confirmModalCallback = null;
function showConfirmModal(title, bodyText, onConfirm) {
  let modalOverlay = document.getElementById("confirmModalOverlay");
  if (!modalOverlay) {
    modalOverlay = document.createElement("div");
    modalOverlay.id = "confirmModalOverlay";
    modalOverlay.className = "modal-overlay";
    modalOverlay.innerHTML = `
      <div class="modal-content">
        <div class="modal-header">
          <h3 class="modal-title" id="confirmModalTitle">Confirm Action</h3>
          <button class="modal-close-btn"><i class="fa-solid fa-xmark"></i></button>
        </div>
        <div class="modal-body" id="confirmModalBody">
          Are you sure?
        </div>
        <div class="modal-footer">
          <button class="btn btn-secondary btn-close-modal">Cancel</button>
          <button class="btn btn-danger" id="confirmModalYesBtn">Confirm</button>
        </div>
      </div>
    `;
    document.body.appendChild(modalOverlay);

    modalOverlay.querySelector("#confirmModalYesBtn").addEventListener("click", () => {
      if (confirmModalCallback) confirmModalCallback();
      hideModal();
    });
  }

  document.getElementById("confirmModalTitle").textContent = title;
  document.getElementById("confirmModalBody").textContent = bodyText;
  confirmModalCallback = onConfirm;

  modalOverlay.classList.add("show");
}

function hideModal() {
  document.querySelectorAll(".modal-overlay").forEach(m => m.classList.remove("show"));
}
