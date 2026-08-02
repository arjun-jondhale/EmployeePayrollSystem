package com.payroll.dao;

import com.payroll.model.Department;
import com.payroll.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DepartmentDAO {

    public List<Department> getDepartmentsList() {
        List<Department> list = new ArrayList<>();
        // Query calculates dynamic employee counts per department from the employees table
        String sql = "SELECT d.*, COUNT(e.emp_id) AS total_employees FROM departments d " +
                     "LEFT JOIN employees e ON d.name = e.department " +
                     "GROUP BY d.dept_id";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                list.add(new Department(
                    rs.getString("dept_id"),
                    rs.getString("name"),
                    rs.getString("code"),
                    rs.getString("manager"),
                    rs.getInt("total_employees")
                ));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean addDepartment(Department dept) {
        String sql = "INSERT INTO departments (dept_id, name, code, manager) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, dept.getDeptId());
            ps.setString(2, dept.getName());
            ps.setString(3, dept.getCode());
            ps.setString(4, dept.getManager());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean deleteDepartment(String deptId) {
        String sql = "DELETE FROM departments WHERE dept_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, deptId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}
