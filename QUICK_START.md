# Quick Start - Requirements Check

## 🚀 Fastest Way to Verify Requirements

### Linux/macOS/WSL

```bash
# Make script executable (first time only)
chmod +x check_requirements.sh

# Run automated verification
./check_requirements.sh
```

### Windows (PowerShell)

```powershell
# Run automated verification
.\check_requirements.ps1
```

## 📋 Manual Commands (If Scripts Don't Work)

### Essential Checks

```bash
# 1. Check C++ compiler
g++ --version
# OR
clang++ --version

# 2. Check CMake
cmake --version

# 3. Test C++17 compilation
echo '#include <thread>
int main(){return 0;}' > test.cpp && g++ -std=c++17 -pthread test.cpp && ./a.out && rm test.cpp a.out
```

### Expected Output

**g++ version:**
```
g++ (GCC) 9.4.0
Copyright (C) 2019 Free Software Foundation, Inc.
```
✓ Should show version 7.0 or higher

**CMake version:**
```
cmake version 3.16.3
```
✓ Should show version 3.10 or higher

**Compilation test:**
```
(no output = success)
```
✓ Should complete without errors

## ✅ What Success Looks Like

When you run `./check_requirements.sh` or `.\check_requirements.ps1`, you should see:

```
==========================================
Requirements Verification Script
Multi-Threaded Order Processing Simulator
==========================================

=== Core Requirements ===

✓ g++: Version 9.4.0 found (Required: 7.0+)
✓ cmake: Version 3.16.3 found (Required: 3.10+)
✓ pthread: Available (libpthread.so found)

=== Quick Test ===

Testing C++17 compilation...
✓ C++17 compilation test: PASSED

==========================================
✓ All core requirements satisfied!
You can now build and run the project.
```

## ❌ If Requirements Are Missing

The script will tell you what's missing. Common fixes:

**Missing g++:**
```bash
# Ubuntu/Debian
sudo apt-get install build-essential

# macOS
xcode-select --install
```

**Missing CMake:**
```bash
# Ubuntu/Debian
sudo apt-get install cmake

# macOS
brew install cmake
```

For more details, see [REQUIREMENTS.md](REQUIREMENTS.md)

