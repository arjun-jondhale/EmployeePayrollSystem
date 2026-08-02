package com.payroll.model;

public class Settings {
    private int id;
    private double hraPercent;
    private double daPercent;
    private double pfPercent;
    private String companyName;
    private String companyAddress;

    public Settings() {}

    public Settings(int id, double hraPercent, double daPercent, double pfPercent, String companyName, String companyAddress) {
        this.id = id;
        this.hraPercent = hraPercent;
        this.daPercent = daPercent;
        this.pfPercent = pfPercent;
        this.companyName = companyName;
        this.companyAddress = companyAddress;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public double getHraPercent() { return hraPercent; }
    public void setHraPercent(double hraPercent) { this.hraPercent = hraPercent; }

    public double getDaPercent() { return daPercent; }
    public void setDaPercent(double daPercent) { this.daPercent = daPercent; }

    public double getPfPercent() { return pfPercent; }
    public void setPfPercent(double pfPercent) { this.pfPercent = pfPercent; }

    public String getCompanyName() { return companyName; }
    public void setCompanyName(String companyName) { this.companyName = companyName; }

    public String getCompanyAddress() { return companyAddress; }
    public void setCompanyAddress(String companyAddress) { this.companyAddress = companyAddress; }
}
