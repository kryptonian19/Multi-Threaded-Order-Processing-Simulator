# Requirements & Tech Stack Versions

This document specifies all required software, tools, and their versions for building and running the Multi-Threaded Order Processing Simulator.

## Core Requirements

### Compiler
- **g++**: Version 7.0 or higher (supports C++17)
  - Recommended: g++ 9.0+ or g++ 11.0+
  - Alternative: clang++ 5.0+ (supports C++17)
  - Check version: `g++ --version` or `clang++ --version`

### Build System
- **CMake**: Version 3.10 or higher
  - Recommended: CMake 3.15+
  - Check version: `cmake --version`
  - Download: https://cmake.org/download/

### Operating System
- **Linux**: Ubuntu 18.04+ / Debian 10+ / CentOS 7+ / Fedora 30+
- **macOS**: macOS 10.14+ (Mojave or later)
- **Windows**: Windows 10+ with WSL2, MinGW-w64, or Visual Studio 2019+

### System Libraries
- **pthread**: POSIX Threads library (usually included with Linux/macOS)
  - Linux: Included in glibc
  - macOS: Included in system libraries
  - Windows: Provided by MinGW or Visual Studio

## Development Tools (Optional but Recommended)

### Debugging Tools
- **gdb**: GNU Debugger
  - Version: 8.0+ (Linux/macOS)
  - Install: `sudo apt-get install gdb` (Ubuntu/Debian)
  - Install: `brew install gdb` (macOS)

- **valgrind**: Memory debugging tool
  - Version: 3.13.0+ (Linux only)
  - Install: `sudo apt-get install valgrind` (Ubuntu/Debian)
  - Note: Not available on macOS/Windows natively

### Performance Tools
- **perf**: Linux performance analysis tool
  - Version: Included with Linux kernel 2.6.31+
  - Install: `sudo apt-get install linux-tools-generic` (Ubuntu/Debian)
  - Note: Linux only

- **htop**: Interactive process viewer
  - Version: 2.0+
  - Install: `sudo apt-get install htop` (Ubuntu/Debian)
  - Install: `brew install htop` (macOS)

## Quick Verification

### Automated Check (Recommended)

We provide verification scripts that check all requirements automatically:

**Linux/macOS/WSL:**
```bash
# Make script executable
chmod +x check_requirements.sh

# Run verification
./check_requirements.sh
```

**Windows (PowerShell):**
```powershell
# Run verification script
.\check_requirements.ps1
```

The script will:
- ✅ Check all required tools and versions
- ✅ Verify optional development tools
- ✅ Test C++17 compilation
- ✅ Display system information
- ✅ Provide clear pass/fail status

### Manual Verification Commands

If you prefer to check manually, run these commands:

```bash
# Check C++ compiler version
g++ --version
# Expected output: g++ (GCC) 7.x.x or higher

# Or check clang++ version
clang++ --version
# Expected output: clang version 5.x.x or higher

# Check CMake version
cmake --version
# Expected output: cmake version 3.10.x or higher

# Check if pthread is available (Linux)
ldconfig -p | grep pthread
# Should show libpthread.so

# Quick C++17 compilation test
echo '#include <thread>
int main(){return 0;}' > test.cpp && g++ -std=c++17 -pthread test.cpp && ./a.out && rm test.cpp a.out
# Should complete without errors

# Check optional tools (if installed)
gdb --version          # Debugger
valgrind --version     # Memory checker (Linux only)
perf --version         # Performance profiler (Linux only)
htop --version         # Process viewer
```

## Platform-Specific Notes

### Linux (Ubuntu/Debian)
```bash
# Install all dependencies
sudo apt-get update
sudo apt-get install build-essential cmake gdb valgrind linux-tools-generic htop
```

### macOS
```bash
# Install Xcode Command Line Tools (includes g++, make)
xcode-select --install

# Install CMake via Homebrew
brew install cmake

# Install debugging tools
brew install gdb htop
# Note: valgrind and perf are not easily available on macOS
```

### Windows
**Option 1: WSL2 (Recommended)**
- Install WSL2 with Ubuntu
- Follow Linux instructions above

**Option 2: MinGW-w64**
- Download from: https://www.mingw-w64.org/
- Install CMake: https://cmake.org/download/
- Use Git Bash or PowerShell for commands

**Option 3: Visual Studio 2019+**
- Install Visual Studio with "Desktop development with C++" workload
- CMake support is included
- Use Developer Command Prompt

## Minimum System Requirements

- **CPU**: Multi-core processor (2+ cores recommended for optimal performance)
- **RAM**: 2GB minimum, 4GB+ recommended
- **Disk Space**: 100MB for source code and build artifacts
- **OS**: See Operating System section above

## Testing Your Setup

After installation, verify everything works:

```bash
# Test compiler
echo 'int main(){return 0;}' > test.cpp && g++ -std=c++17 test.cpp && ./a.out && rm test.cpp a.out
# Should complete without errors

# Test CMake
cmake --version
# Should display version 3.10 or higher
```

## Troubleshooting

### Common Issues

1. **"C++17 not supported"**
   - Update your compiler: `sudo apt-get install g++-9` (Ubuntu)
   - Or use: `g++-9` instead of `g++`

2. **"CMake not found"**
   - Install CMake: `sudo apt-get install cmake` (Linux) or `brew install cmake` (macOS)

3. **"pthread not found"**
   - Linux: Usually included, try `sudo apt-get install build-essential`
   - Windows: Use MinGW-w64 or Visual Studio

4. **"Permission denied" on executable**
   - Make executable: `chmod +x OrderProcessingSimulator`

## Summary Table

| Component | Minimum Version | Recommended Version | Platform |
|-----------|----------------|---------------------|----------|
| g++ | 7.0 | 9.0+ | Linux/macOS |
| clang++ | 5.0 | 10.0+ | All |
| CMake | 3.10 | 3.15+ | All |
| gdb | 8.0 | 9.0+ | Linux/macOS |
| valgrind | 3.13.0 | Latest | Linux only |
| perf | Kernel 2.6.31+ | Latest | Linux only |
| htop | 2.0 | Latest | Linux/macOS |

---

**Last Updated**: 2024
**Project**: Multi-Threaded Order Processing Simulator

