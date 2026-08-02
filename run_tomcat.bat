@echo off
REM Command Prompt wrapper for the Employee Payroll System runner script
powershell -ExecutionPolicy Bypass -File "%~dp0run_tomcat.ps1"
