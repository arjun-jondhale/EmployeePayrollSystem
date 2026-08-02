package com.payroll.model;

public class Department {
    private String deptId;
    private String name;
    private String code;
    private String manager;
    private int totalEmployees;

    public Department() {}

    public Department(String deptId, String name, String code, String manager, int totalEmployees) {
        this.deptId = deptId;
        this.name = name;
        this.code = code;
        this.manager = manager;
        this.totalEmployees = totalEmployees;
    }

    public String getDeptId() { return deptId; }
    public void setDeptId(String deptId) { this.deptId = deptId; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getCode() { return code; }
    public void setCode(String code) { this.code = code; }

    public String getManager() { return manager; }
    public void setManager(String manager) { this.manager = manager; }

    public int getTotalEmployees() { return totalEmployees; }
    public void setTotalEmployees(int totalEmployees) { this.totalEmployees = totalEmployees; }
}
