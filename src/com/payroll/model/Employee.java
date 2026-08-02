package com.payroll.model;

import java.sql.Date;

public class Employee {
    private String empId;
    private String name;
    private String gender;
    private Date dob;
    private String email;
    private String phone;
    private String address;
    private String department;
    private String designation;
    private Date joiningDate;
    private double basicSalary;
    private String bankName;
    private String accountNumber;
    private String ifscCode;
    private String status;
    private String photo;
    private String profilePhoto;

    public Employee() {}

    // Getters and Setters
    public String getEmpId() { return empId; }
    public void setEmpId(String empId) { this.empId = empId; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getGender() { return gender; }
    public void setGender(String gender) { this.gender = gender; }

    public Date getDob() { return dob; }
    public void setDob(Date dob) { this.dob = dob; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }

    public String getDepartment() { return department; }
    public void setDepartment(String department) { this.department = department; }

    public String getDesignation() { return designation; }
    public void setDesignation(String designation) { this.designation = designation; }

    public Date getJoiningDate() { return joiningDate; }
    public void setJoiningDate(Date joiningDate) { this.joiningDate = joiningDate; }

    public double getBasicSalary() { return basicSalary; }
    public void setBasicSalary(double basicSalary) { this.basicSalary = basicSalary; }

    public String getBankName() { return bankName; }
    public void setBankName(String bankName) { this.bankName = bankName; }

    public String getAccountNumber() { return accountNumber; }
    public void setAccountNumber(String accountNumber) { this.accountNumber = accountNumber; }

    public String getIfscCode() { return ifscCode; }
    public void setIfscCode(String ifscCode) { this.ifscCode = ifscCode; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getPhoto() { return (profilePhoto != null && !profilePhoto.trim().isEmpty()) ? profilePhoto : photo; }
    public void setPhoto(String photo) { this.photo = photo; }

    public String getProfilePhoto() { return profilePhoto; }
    public void setProfilePhoto(String profilePhoto) { this.profilePhoto = profilePhoto; }

    public String getInitials() {
        if (name == null || name.trim().isEmpty()) {
            return "EP";
        }
        String[] parts = name.trim().split("\\s+");
        if (parts.length == 1) {
            return parts[0].substring(0, 1).toUpperCase();
        } else if (parts.length >= 2) {
            String first = parts[0].substring(0, 1).toUpperCase();
            String last = parts[parts.length - 1].substring(0, 1).toUpperCase();
            return first + last;
        }
        return "EP";
    }

    public String getAvatarBgColor() {
        String key = (empId != null && !empId.trim().isEmpty()) ? empId : (name != null ? name : "default");
        int hash = Math.abs(key.hashCode());
        String[] colors = {
            "#2563eb", // Royal Blue
            "#7c3aed", // Violet/Purple
            "#059669", // Emerald Green
            "#d97706", // Amber
            "#dc2626", // Red
            "#0284c7", // Sky Blue
            "#4f46e5", // Indigo
            "#0891b2", // Cyan
            "#c026d3", // Fuchsia
            "#0d9488"  // Teal
        };
        return colors[hash % colors.length];
    }
}
