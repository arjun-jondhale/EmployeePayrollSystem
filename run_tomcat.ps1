# Employee Payroll System Automated Runner Script

$tomcatVersion = "9.0.91"
$sharedTomcatHome = "C:\Users\Admin\OneDrive\Desktop\Html P\Project2\Temperature_Converter\tomcat\apache-tomcat-$tomcatVersion"
$tomcatHome = ""

# 1. Resolve Tomcat Installation
if (Test-Path $sharedTomcatHome) {
    Write-Host "Using existing Tomcat installation at $sharedTomcatHome" -ForegroundColor Green
    $tomcatHome = $sharedTomcatHome
} else {
    $tomcatZipUrl = "https://archive.apache.org/dist/tomcat/tomcat-9/v9.0.91/bin/apache-tomcat-9.0.91-windows-x64.zip"
    $tomcatZipFile = "apache-tomcat-$tomcatVersion-windows-x64.zip"
    $tomcatDirName = "apache-tomcat-$tomcatVersion"
    
    if (-not (Test-Path "tomcat\$tomcatDirName")) {
        Write-Host "Tomcat not found. Downloading Apache Tomcat $tomcatVersion..." -ForegroundColor Cyan
        if (Test-Path $tomcatZipFile) { Remove-Item $tomcatZipFile -Force }
        curl.exe -L -o $tomcatZipFile $tomcatZipUrl
        Write-Host "Extracting Tomcat..." -ForegroundColor Cyan
        Expand-Archive -Path $tomcatZipFile -DestinationPath "tomcat"
        Remove-Item $tomcatZipFile
    }
    $tomcatHome = (Resolve-Path "tomcat\$tomcatDirName").Path
}

$deployDir = "$tomcatHome\webapps\EmployeePayroll"
$classesDir = "$deployDir\WEB-INF\classes"

# 2. Clear and Re-create deployment folders
if (Test-Path $deployDir) {
    Write-Host "Cleaning previous deployment..." -ForegroundColor Yellow
    Remove-Item -Recurse -Force $deployDir
}
New-Item -ItemType Directory -Path $classesDir -Force | Out-Null

# 3. Copy WebContent static resources
Write-Host "Deploying web assets..." -ForegroundColor Cyan
Copy-Item -Path "WebContent\*" -Destination $deployDir -Recurse -Force

# 4. Compile all Java files with libraries in classpath
Write-Host "Scanning Java source files..." -ForegroundColor Cyan
$javaFiles = Get-ChildItem -Path "src" -Filter *.java -Recurse | ForEach-Object { $_.FullName }

if ($javaFiles.Count -eq 0) {
    Write-Host "No Java files found to compile!" -ForegroundColor Yellow
} else {
    Write-Host "Found $($javaFiles.Count) Java file(s)." -ForegroundColor Yellow
    
    # Resolve project JARs in WebContent/WEB-INF/lib/
    $libJars = Get-ChildItem -Path "WebContent\WEB-INF\lib\*.jar" | ForEach-Object { $_.FullName }
    
    # Build Classpath string (Tomcat servlet/jsp-api + local project JARs)
    $classpath = @("$tomcatHome\lib\servlet-api.jar", "$tomcatHome\lib\jsp-api.jar") + $libJars
    $classpathString = [string]::Join(";", $classpath)
    
    Write-Host "Compiling Java files..." -ForegroundColor Cyan
    javac -encoding UTF-8 -cp $classpathString -d $classesDir -source 1.8 -target 1.8 $javaFiles
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "Compilation successful!" -ForegroundColor Green
    } else {
        Write-Host "Compilation failed! Check errors." -ForegroundColor Red
        exit $LASTEXITCODE
    }
}

# 5. Start Tomcat in the foreground and open browser in background job
Write-Host "Starting Tomcat on port 8080 in foreground..." -ForegroundColor Green

# Set environment variables for Tomcat (JAVA_HOME)
if (-not $env:JAVA_HOME) {
    $env:JAVA_HOME = [System.Environment]::GetEnvironmentVariable("JAVA_HOME", "Machine")
}
if (-not $env:JAVA_HOME) {
    $env:JAVA_HOME = [System.Environment]::GetEnvironmentVariable("JAVA_HOME", "User")
}
if (-not $env:JAVA_HOME) {
    $javaPath = (Get-Command java.exe).Source
    $env:JAVA_HOME = (Split-Path (Split-Path $javaPath -Parent) -Parent)
}

Write-Host "Using JAVA_HOME: $env:JAVA_HOME" -ForegroundColor DarkCyan

# Start a background job to open the browser after a short delay
Start-Job -ScriptBlock {
    Start-Sleep -Seconds 6
    Start-Process "http://localhost:8080/EmployeePayroll/"
} | Out-Null

# Run Tomcat in the foreground
$env:CATALINA_HOME = $tomcatHome
$env:CATALINA_BASE = $tomcatHome
& "$tomcatHome\bin\catalina.bat" run
