package com.payroll.dao;

import com.payroll.model.Employee;
import com.payroll.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class EmployeeDAO {

    public boolean addEmployee(Employee emp) {
        String sql = "INSERT INTO employees (emp_id, name, gender, dob, email, phone, address, department, designation, joining_date, basic_salary, bank_name, account_number, ifsc_code, status, photo, profile_photo) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, emp.getEmpId());
            ps.setString(2, emp.getName());
            ps.setString(3, emp.getGender());
            ps.setDate(4, emp.getDob());
            ps.setString(5, emp.getEmail());
            ps.setString(6, emp.getPhone());
            ps.setString(7, emp.getAddress());
            ps.setString(8, emp.getDepartment());
            ps.setString(9, emp.getDesignation());
            ps.setDate(10, emp.getJoiningDate());
            ps.setDouble(11, emp.getBasicSalary());
            ps.setString(12, emp.getBankName());
            ps.setString(13, emp.getAccountNumber());
            ps.setString(14, emp.getIfscCode());
            ps.setString(15, emp.getStatus());
            ps.setString(16, emp.getPhoto());
            ps.setString(17, emp.getProfilePhoto());
            
            // Also seed a login entry for employee with default password 'emp123'
            boolean saved = ps.executeUpdate() > 0;
            if (saved) {
                String userSql = "INSERT INTO users (username, password, role, emp_id) VALUES (?, ?, ?, ?)";
                try (PreparedStatement ups = conn.prepareStatement(userSql)) {
                    ups.setString(1, emp.getEmpId());
                    ups.setString(2, "emp123");
                    ups.setString(3, "employee");
                    ups.setString(4, emp.getEmpId());
                    ups.executeUpdate();
                }
            }
            return saved;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean updateEmployee(Employee emp) {
        String sql = "UPDATE employees SET name=?, gender=?, dob=?, email=?, phone=?, address=?, department=?, designation=?, joining_date=?, basic_salary=?, bank_name=?, account_number=?, ifsc_code=?, status=?, photo=?, profile_photo=? WHERE emp_id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, emp.getName());
            ps.setString(2, emp.getGender());
            ps.setDate(3, emp.getDob());
            ps.setString(4, emp.getEmail());
            ps.setString(5, emp.getPhone());
            ps.setString(6, emp.getAddress());
            ps.setString(7, emp.getDepartment());
            ps.setString(8, emp.getDesignation());
            ps.setDate(9, emp.getJoiningDate());
            ps.setDouble(10, emp.getBasicSalary());
            ps.setString(11, emp.getBankName());
            ps.setString(12, emp.getAccountNumber());
            ps.setString(13, emp.getIfscCode());
            ps.setString(14, emp.getStatus());
            ps.setString(15, emp.getPhoto());
            ps.setString(16, emp.getProfilePhoto());
            ps.setString(17, emp.getEmpId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean updatePassword(String empId, String oldPassword, String newPassword) {
        UserDAO userDAO = new UserDAO();
        return userDAO.updatePassword(empId, oldPassword, newPassword);
    }

    public boolean deleteEmployee(String empId) {
        String sql = "DELETE FROM employees WHERE emp_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, empId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public Employee getEmployeeById(String empId) {
        String sql = "SELECT * FROM employees WHERE emp_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, empId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapRowToEmployee(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Employee> getEmployeesList(String search, String deptFilter, String statusFilter, int page, int limit) {
        List<Employee> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT * FROM employees WHERE 1=1");
        
        if (search != null && !search.trim().isEmpty()) {
            sql.append(" AND (emp_id LIKE ? OR name LIKE ? OR email LIKE ? OR designation LIKE ?)");
        }
        if (deptFilter != null && !deptFilter.trim().isEmpty()) {
            sql.append(" AND department = ?");
        }
        if (statusFilter != null && !statusFilter.trim().isEmpty()) {
            sql.append(" AND status = ?");
        }
        sql.append(" LIMIT ? OFFSET ?");

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            
            int index = 1;
            if (search != null && !search.trim().isEmpty()) {
                String query = "%" + search + "%";
                ps.setString(index++, query);
                ps.setString(index++, query);
                ps.setString(index++, query);
                ps.setString(index++, query);
            }
            if (deptFilter != null && !deptFilter.trim().isEmpty()) {
                ps.setString(index++, deptFilter);
            }
            if (statusFilter != null && !statusFilter.trim().isEmpty()) {
                ps.setString(index++, statusFilter);
            }
            
            ps.setInt(index++, limit);
            ps.setInt(index, (page - 1) * limit);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRowToEmployee(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public int getEmployeesCount(String search, String deptFilter, String statusFilter) {
        StringBuilder sql = new StringBuilder("SELECT COUNT(*) FROM employees WHERE 1=1");
        if (search != null && !search.trim().isEmpty()) {
            sql.append(" AND (emp_id LIKE ? OR name LIKE ? OR email LIKE ? OR designation LIKE ?)");
        }
        if (deptFilter != null && !deptFilter.trim().isEmpty()) {
            sql.append(" AND department = ?");
        }
        if (statusFilter != null && !statusFilter.trim().isEmpty()) {
            sql.append(" AND status = ?");
        }

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            
            int index = 1;
            if (search != null && !search.trim().isEmpty()) {
                String query = "%" + search + "%";
                ps.setString(index++, query);
                ps.setString(index++, query);
                ps.setString(index++, query);
                ps.setString(index++, query);
            }
            if (deptFilter != null && !deptFilter.trim().isEmpty()) {
                ps.setString(index++, deptFilter);
            }
            if (statusFilter != null && !statusFilter.trim().isEmpty()) {
                ps.setString(index, statusFilter);
            }

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    private Employee mapRowToEmployee(ResultSet rs) throws SQLException {
        Employee emp = new Employee();
        emp.setEmpId(rs.getString("emp_id"));
        emp.setName(rs.getString("name"));
        emp.setGender(rs.getString("gender"));
        emp.setDob(rs.getDate("dob"));
        emp.setEmail(rs.getString("email"));
        emp.setPhone(rs.getString("phone"));
        emp.setAddress(rs.getString("address"));
        emp.setDepartment(rs.getString("department"));
        emp.setDesignation(rs.getString("designation"));
        emp.setJoiningDate(rs.getDate("joining_date"));
        emp.setBasicSalary(rs.getDouble("basic_salary"));
        emp.setBankName(rs.getString("bank_name"));
        emp.setAccountNumber(rs.getString("account_number"));
        emp.setIfscCode(rs.getString("ifsc_code"));
        emp.setStatus(rs.getString("status"));
        emp.setPhoto(rs.getString("photo"));
        try {
            emp.setProfilePhoto(rs.getString("profile_photo"));
        } catch (SQLException ignored) {}
        return emp;
    }
}
