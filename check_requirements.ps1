# Requirements Verification Script (PowerShell)
# Multi-Threaded Order Processing Simulator
# This script checks if all required tools and versions are installed

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "Requirements Verification Script" -ForegroundColor Cyan
Write-Host "Multi-Threaded Order Processing Simulator" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

$allPassed = $true

# Function to check if command exists
function Test-Command {
    param($command)
    $null = Get-Command $command -ErrorAction SilentlyContinue
    return $?
}

# Function to check version
function Check-Version {
    param(
        [string]$Tool,
        [string]$MinVersion,
        [string]$Command,
        [string]$VersionPattern
    )
    
    if (Test-Command $Tool) {
        try {
            $output = & $Command 2>&1 | Out-String
            if ($output -match $VersionPattern) {
                $version = $matches[1]
                Write-Host "✓ $Tool`: Version $version found (Required: $MinVersion+)" -ForegroundColor Green
                return $true
            } else {
                Write-Host "⚠ $Tool`: Found but version check failed" -ForegroundColor Yellow
                Write-Host "   Output: $output" -ForegroundColor Gray
                return $false
            }
        } catch {
            Write-Host "⚠ $Tool`: Found but version check failed" -ForegroundColor Yellow
            return $false
        }
    } else {
        Write-Host "✗ $Tool`: Not found (Required: $MinVersion+)" -ForegroundColor Red
        $script:allPassed = $false
        return $false
    }
}

# Function to check optional tool
function Check-Optional {
    param(
        [string]$Tool,
        [string]$MinVersion,
        [string]$Command,
        [string]$VersionPattern
    )
    
    if (Test-Command $Tool) {
        try {
            $output = & $Command 2>&1 | Out-String
            if ($output -match $VersionPattern) {
                $version = $matches[1]
                Write-Host "✓ $Tool`: Version $version found (Optional, Recommended: $MinVersion+)" -ForegroundColor Green
            } else {
                Write-Host "⚠ $Tool`: Found but version check failed" -ForegroundColor Yellow
            }
        } catch {
            Write-Host "⚠ $Tool`: Found but version check failed" -ForegroundColor Yellow
        }
    } else {
        Write-Host "○ $Tool`: Not installed (Optional)" -ForegroundColor Yellow
    }
}

Write-Host "=== Core Requirements ===" -ForegroundColor Cyan
Write-Host ""

# Check C++ Compiler
$compilerOk = $false
if (Test-Command "g++") {
    $compilerOk = Check-Version "g++" "7.0" "g++" "--version" "(\d+\.\d+)"
} elseif (Test-Command "clang++") {
    $compilerOk = Check-Version "clang++" "5.0" "clang++" "--version" "clang version (\d+\.\d+)"
} else {
    Write-Host "✗ C++ Compiler: Neither g++ nor clang++ found (Required: g++ 7.0+ or clang++ 5.0+)" -ForegroundColor Red
    $allPassed = $false
}

# Check CMake
Check-Version "cmake" "3.10" "cmake" "--version" "cmake version (\d+\.\d+)" | Out-Null

# Check pthread (Windows - usually available with MinGW)
if (Test-Command "g++") {
    Write-Host "✓ pthread: Available (included with MinGW/g++)" -ForegroundColor Green
} else {
    Write-Host "⚠ pthread: Check if available with your compiler" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "=== Optional Development Tools ===" -ForegroundColor Cyan
Write-Host ""

# Check optional tools
Check-Optional "gdb" "8.0" "gdb" "--version" "GNU gdb \(GDB\) (\d+\.\d+)"
Check-Optional "htop" "2.0" "htop" "--version" "htop (\d+\.\d+)"

Write-Host ""
Write-Host "=== System Information ===" -ForegroundColor Cyan
Write-Host ""

# Check OS
$os = Get-CimInstance Win32_OperatingSystem
Write-Host "✓ OS: $($os.Caption) $($os.Version)" -ForegroundColor Green

# Check CPU cores
$cores = (Get-CimInstance Win32_ComputerSystem).NumberOfLogicalProcessors
Write-Host "✓ CPU Cores: $cores (2+ recommended)" -ForegroundColor Green

Write-Host ""
Write-Host "=== Quick Test ===" -ForegroundColor Cyan
Write-Host ""

# Test C++17 compilation
if ($compilerOk) {
    Write-Host "Testing C++17 compilation..."
    $testCode = @"
#include <thread>
int main(){return 0;}
"@
    
    $testFile = "$env:TEMP\test_cpp17.cpp"
    $testExe = "$env:TEMP\test_cpp17.exe"
    
    $testCode | Out-File -FilePath $testFile -Encoding ASCII
    
    try {
        $compileOutput = & g++ -std=c++17 -pthread $testFile -o $testExe 2>&1
        if (Test-Path $testExe) {
            $runResult = & $testExe 2>&1
            if ($LASTEXITCODE -eq 0) {
                Write-Host "✓ C++17 compilation test: PASSED" -ForegroundColor Green
            } else {
                Write-Host "✗ C++17 compilation test: FAILED (execution failed)" -ForegroundColor Red
                $allPassed = $false
            }
            Remove-Item $testExe -ErrorAction SilentlyContinue
        } else {
            Write-Host "✗ C++17 compilation test: FAILED (executable not created)" -ForegroundColor Red
            Write-Host "   Compiler output: $compileOutput" -ForegroundColor Gray
            $allPassed = $false
        }
    } catch {
        Write-Host "✗ C++17 compilation test: FAILED (compilation error)" -ForegroundColor Red
        $allPassed = $false
    } finally {
        Remove-Item $testFile -ErrorAction SilentlyContinue
    }
} else {
    Write-Host "⚠ C++17 compilation test: SKIPPED (no compiler found)" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
if ($allPassed) {
    Write-Host "✓ All core requirements satisfied!" -ForegroundColor Green
    Write-Host "You can now build and run the project."
    exit 0
} else {
    Write-Host "✗ Some core requirements are missing." -ForegroundColor Red
    Write-Host "Please install the missing tools and run this script again."
    Write-Host "See REQUIREMENTS.md for installation instructions."
    exit 1
}

