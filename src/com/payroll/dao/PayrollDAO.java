package com.payroll.dao;

import com.payroll.model.PayrollRecord;
import com.payroll.model.Settings;
import com.payroll.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PayrollDAO {

    public boolean addPayrollRecord(PayrollRecord record) {
        String sql = "INSERT INTO payroll_records (pay_id, emp_id, employee_name, department, month, year, basic, hra, da, bonus, overtime, pf, prof_tax, income_tax, other_deductions, gross, deductions, net, status, generated_at) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, record.getPayId());
            ps.setString(2, record.getEmpId());
            ps.setString(3, record.getEmployeeName());
            ps.setString(4, record.getDepartment());
            ps.setString(5, record.getMonth());
            ps.setString(6, record.getYear());
            ps.setDouble(7, record.getBasic());
            ps.setDouble(8, record.getHra());
            ps.setDouble(9, record.getDa());
            ps.setDouble(10, record.getBonus());
            ps.setDouble(11, record.getOvertime());
            ps.setDouble(12, record.getPf());
            ps.setDouble(13, record.getProfTax());
            ps.setDouble(14, record.getIncomeTax());
            ps.setDouble(15, record.getOtherDeductions());
            ps.setDouble(16, record.getGross());
            ps.setDouble(17, record.getDeductions());
            ps.setDouble(18, record.getNet());
            ps.setString(19, record.getStatus());
            ps.setTimestamp(20, record.getGeneratedAt() != null ? record.getGeneratedAt() : new Timestamp(System.currentTimeMillis()));
            
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<PayrollRecord> getPayrollHistoryByEmp(String empId) {
        List<PayrollRecord> list = new ArrayList<>();
        String sql = "SELECT * FROM payroll_records WHERE emp_id = ? ORDER BY generated_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, empId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRowToPayrollRecord(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public PayrollRecord getPayrollById(String payId) {
        String sql = "SELECT * FROM payroll_records WHERE pay_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, payId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapRowToPayrollRecord(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<PayrollRecord> getAllPayrolls() {
        List<PayrollRecord> list = new ArrayList<>();
        String sql = "SELECT * FROM payroll_records ORDER BY generated_at DESC";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                list.add(mapRowToPayrollRecord(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public double getTotalPayrollExpense() {
        String sql = "SELECT SUM(net) FROM payroll_records";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            if (rs.next()) {
                return rs.getDouble(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public int getPaidCount(String month, String year) {
        String sql = "SELECT COUNT(*) FROM payroll_records WHERE month = ? AND year = ? AND status = 'Paid'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, month);
            ps.setString(2, year);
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

    // ==========================================
    // SYSTEM SETTINGS QUERIES
    // ==========================================

    public Settings getSettings() {
        String sql = "SELECT * FROM settings LIMIT 1";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            if (rs.next()) {
                return new Settings(
                    rs.getInt("id"),
                    rs.getDouble("hra_percent"),
                    rs.getDouble("da_percent"),
                    rs.getDouble("pf_percent"),
                    rs.getString("company_name"),
                    rs.getString("company_address")
                );
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean updateSettings(Settings s) {
        String sql = "UPDATE settings SET hra_percent=?, da_percent=?, pf_percent=?, company_name=?, company_address=? WHERE id=1";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setDouble(1, s.getHraPercent());
            ps.setDouble(2, s.getDaPercent());
            ps.setDouble(3, s.getPfPercent());
            ps.setString(4, s.getCompanyName());
            ps.setString(5, s.getCompanyAddress());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    private PayrollRecord mapRowToPayrollRecord(ResultSet rs) throws SQLException {
        PayrollRecord pr = new PayrollRecord();
        pr.setPayId(rs.getString("pay_id"));
        pr.setEmpId(rs.getString("emp_id"));
        pr.setEmployeeName(rs.getString("employee_name"));
        pr.setDepartment(rs.getString("department"));
        pr.setMonth(rs.getString("month"));
        pr.setYear(rs.getString("year"));
        pr.setBasic(rs.getDouble("basic"));
        pr.setHra(rs.getDouble("hra"));
        pr.setDa(rs.getDouble("da"));
        pr.setBonus(rs.getDouble("bonus"));
        pr.setOvertime(rs.getDouble("overtime"));
        pr.setPf(rs.getDouble("pf"));
        pr.setProfTax(rs.getDouble("prof_tax"));
        pr.setIncomeTax(rs.getDouble("income_tax"));
        pr.setOtherDeductions(rs.getDouble("other_deductions"));
        pr.setGross(rs.getDouble("gross"));
        pr.setDeductions(rs.getDouble("deductions"));
        pr.setNet(rs.getDouble("net"));
        pr.setStatus(rs.getString("status"));
        pr.setGeneratedAt(rs.getTimestamp("generated_at"));
        return pr;
    }
}
