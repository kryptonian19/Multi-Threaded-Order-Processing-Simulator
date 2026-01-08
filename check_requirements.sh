#!/bin/bash

# Requirements Verification Script
# Multi-Threaded Order Processing Simulator
# This script checks if all required tools and versions are installed

echo "=========================================="
echo "Requirements Verification Script"
echo "Multi-Threaded Order Processing Simulator"
echo "=========================================="
echo ""

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Track overall status
ALL_PASSED=true

# Function to check version
check_version() {
    local tool=$1
    local min_version=$2
    local command=$3
    local version_pattern=$4
    
    if command -v $tool &> /dev/null; then
        version_output=$($command 2>&1)
        if [[ $version_output =~ $version_pattern ]]; then
            version_num="${BASH_REMATCH[1]}"
            echo -e "${GREEN}✓${NC} $tool: Version $version_num found (Required: $min_version+)"
            return 0
        else
            echo -e "${YELLOW}⚠${NC} $tool: Found but version check failed"
            echo "   Output: $version_output"
            return 1
        fi
    else
        echo -e "${RED}✗${NC} $tool: Not found (Required: $min_version+)"
        ALL_PASSED=false
        return 1
    fi
}

# Function to check optional tool
check_optional() {
    local tool=$1
    local min_version=$2
    local command=$3
    local version_pattern=$4
    
    if command -v $tool &> /dev/null; then
        version_output=$($command 2>&1)
        if [[ $version_output =~ $version_pattern ]]; then
            version_num="${BASH_REMATCH[1]}"
            echo -e "${GREEN}✓${NC} $tool: Version $version_num found (Optional, Recommended: $min_version+)"
        else
            echo -e "${YELLOW}⚠${NC} $tool: Found but version check failed"
        fi
    else
        echo -e "${YELLOW}○${NC} $tool: Not installed (Optional)"
    fi
}

echo "=== Core Requirements ==="
echo ""

# Check C++ Compiler (g++ or clang++)
if command -v g++ &> /dev/null; then
    check_version "g++" "7.0" "g++ --version" "([0-9]+\.[0-9]+)"
    if [ $? -eq 0 ]; then
        COMPILER_OK=true
    fi
elif command -v clang++ &> /dev/null; then
    check_version "clang++" "5.0" "clang++ --version" "clang version ([0-9]+\.[0-9]+)"
    if [ $? -eq 0 ]; then
        COMPILER_OK=true
    fi
else
    echo -e "${RED}✗${NC} C++ Compiler: Neither g++ nor clang++ found (Required: g++ 7.0+ or clang++ 5.0+)"
    ALL_PASSED=false
    COMPILER_OK=false
fi

# Check CMake
check_version "cmake" "3.10" "cmake --version" "cmake version ([0-9]+\.[0-9]+)"

# Check pthread (Linux)
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    if ldconfig -p 2>/dev/null | grep -q pthread; then
        echo -e "${GREEN}✓${NC} pthread: Available (libpthread.so found)"
    else
        echo -e "${YELLOW}⚠${NC} pthread: Not found via ldconfig (may still be available)"
    fi
elif [[ "$OSTYPE" == "darwin"* ]]; then
    echo -e "${GREEN}✓${NC} pthread: Available (included in macOS system libraries)"
fi

echo ""
echo "=== Optional Development Tools ==="
echo ""

# Check optional tools
check_optional "gdb" "8.0" "gdb --version" "GNU gdb \(GDB\) ([0-9]+\.[0-9]+)"

# Check valgrind (Linux only)
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    check_optional "valgrind" "3.13.0" "valgrind --version" "valgrind-([0-9]+\.[0-9]+)"
fi

# Check perf (Linux only)
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    check_optional "perf" "2.6.31" "perf --version" "perf version ([0-9]+\.[0-9]+)"
fi

# Check htop
check_optional "htop" "2.0" "htop --version" "htop ([0-9]+\.[0-9]+)"

echo ""
echo "=== System Information ==="
echo ""

# Check OS
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    if [ -f /etc/os-release ]; then
        . /etc/os-release
        echo -e "${GREEN}✓${NC} OS: $NAME $VERSION"
    else
        echo -e "${GREEN}✓${NC} OS: Linux (version detection failed)"
    fi
elif [[ "$OSTYPE" == "darwin"* ]]; then
    os_version=$(sw_vers -productVersion)
    echo -e "${GREEN}✓${NC} OS: macOS $os_version"
elif [[ "$OSTYPE" == "msys" ]] || [[ "$OSTYPE" == "cygwin" ]]; then
    echo -e "${GREEN}✓${NC} OS: Windows (WSL/MinGW detected)"
else
    echo -e "${YELLOW}⚠${NC} OS: $OSTYPE (unknown)"
fi

# Check CPU cores
if command -v nproc &> /dev/null; then
    cores=$(nproc)
    echo -e "${GREEN}✓${NC} CPU Cores: $cores (2+ recommended)"
elif command -v sysctl &> /dev/null; then
    cores=$(sysctl -n hw.ncpu)
    echo -e "${GREEN}✓${NC} CPU Cores: $cores (2+ recommended)"
fi

echo ""
echo "=== Quick Test ==="
echo ""

# Test C++17 compilation
if [ "$COMPILER_OK" = true ]; then
    echo "Testing C++17 compilation..."
    cat > /tmp/test_cpp17.cpp << 'EOF'
#include <thread>
int main(){return 0;}
EOF
    
    if g++ -std=c++17 -pthread /tmp/test_cpp17.cpp -o /tmp/test_cpp17 2>/dev/null; then
        if [ -f /tmp/test_cpp17 ]; then
            /tmp/test_cpp17
            if [ $? -eq 0 ]; then
                echo -e "${GREEN}✓${NC} C++17 compilation test: PASSED"
                rm -f /tmp/test_cpp17.cpp /tmp/test_cpp17
            else
                echo -e "${RED}✗${NC} C++17 compilation test: FAILED (execution failed)"
                ALL_PASSED=false
            fi
        else
            echo -e "${RED}✗${NC} C++17 compilation test: FAILED (executable not created)"
            ALL_PASSED=false
        fi
    else
        echo -e "${RED}✗${NC} C++17 compilation test: FAILED (compilation error)"
        ALL_PASSED=false
    fi
else
    echo -e "${YELLOW}⚠${NC} C++17 compilation test: SKIPPED (no compiler found)"
fi

echo ""
echo "=========================================="
if [ "$ALL_PASSED" = true ]; then
    echo -e "${GREEN}✓ All core requirements satisfied!${NC}"
    echo "You can now build and run the project."
    exit 0
else
    echo -e "${RED}✗ Some core requirements are missing.${NC}"
    echo "Please install the missing tools and run this script again."
    echo "See REQUIREMENTS.md for installation instructions."
    exit 1
fi

