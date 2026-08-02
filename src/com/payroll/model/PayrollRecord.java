package com.payroll.model;

import java.sql.Timestamp;

public class PayrollRecord {
    private String payId;
    private String empId;
    private String employeeName;
    private String department;
    private String month;
    private String year;
    private double basic;
    private double hra;
    private double da;
    private double bonus;
    private double overtime;
    private double pf;
    private double profTax;
    private double incomeTax;
    private double otherDeductions;
    private double gross;
    private double deductions;
    private double net;
    private String status;
    private Timestamp generatedAt;

    public PayrollRecord() {}

    // Getters and Setters
    public String getPayId() { return payId; }
    public void setPayId(String payId) { this.payId = payId; }

    public String getEmpId() { return empId; }
    public void setEmpId(String empId) { this.empId = empId; }

    public String getEmployeeName() { return employeeName; }
    public void setEmployeeName(String employeeName) { this.employeeName = employeeName; }

    public String getDepartment() { return department; }
    public void setDepartment(String department) { this.department = department; }

    public String getMonth() { return month; }
    public void setMonth(String month) { this.month = month; }

    public String getYear() { return year; }
    public void setYear(String year) { this.year = year; }

    public double getBasic() { return basic; }
    public void setBasic(double basic) { this.basic = basic; }

    public double getHra() { return hra; }
    public void setHra(double hra) { this.hra = hra; }

    public double getDa() { return da; }
    public void setDa(double da) { this.da = da; }

    public double getBonus() { return bonus; }
    public void setBonus(double bonus) { this.bonus = bonus; }

    public double getOvertime() { return overtime; }
    public void setOvertime(double overtime) { this.overtime = overtime; }

    public double getPf() { return pf; }
    public void setPf(double pf) { this.pf = pf; }

    public double getProfTax() { return profTax; }
    public void setProfTax(double profTax) { this.profTax = profTax; }

    public double getIncomeTax() { return incomeTax; }
    public void setIncomeTax(double incomeTax) { this.incomeTax = incomeTax; }

    public double getOtherDeductions() { return otherDeductions; }
    public void setOtherDeductions(double otherDeductions) { this.otherDeductions = otherDeductions; }

    public double getGross() { return gross; }
    public void setGross(double gross) { this.gross = gross; }

    public double getDeductions() { return deductions; }
    public void setDeductions(double deductions) { this.deductions = deductions; }

    public double getNet() { return net; }
    public void setNet(double net) { this.net = net; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public Timestamp getGeneratedAt() { return generatedAt; }
    public void setGeneratedAt(Timestamp generatedAt) { this.generatedAt = generatedAt; }
}
