# Multi-Threaded Order Processing Simulator

A high-performance, thread-safe C++ simulation of a low-latency trading-style backend system. This project demonstrates advanced multi-threading concepts, producer-consumer patterns, and deterministic concurrent execution—essential skills for systems programming and trading firm interviews.

## 🎯 Project Goal

**Primary Objective**: Simulate a low-latency trading-style backend system that accepts incoming orders, processes them concurrently, and executes them in a predictable and thread-safe manner.

### What This Demonstrates

- ✅ **Multi-threading in C++** - Practical use of `std::thread`, `std::mutex`, and `std::condition_variable`
- ✅ **Producer-Consumer Design** - Classic concurrent programming pattern
- ✅ **Thread Synchronization & Shared State** - Safe access to shared data structures
- ✅ **Deterministic Behavior Under Load** - Predictable execution even with high concurrency
- ✅ **Systems Thinking** - Critical for trading firms and high-performance systems

Think of it as a miniature trading engine, without the financial complexity.

## ⚡ Quick Start

```bash
# 1. Verify all requirements are satisfied
./check_requirements.sh        # Linux/macOS/WSL
# OR
.\check_requirements.ps1       # Windows PowerShell

# 2. Build the project
mkdir build && cd build
cmake ..
make

# 3. Run the program
./OrderProcessingSimulator
```

> 💡 **Quick Check**: Run `./check_requirements.sh` (Linux/macOS) or `.\check_requirements.ps1` (Windows) to automatically verify all requirements.

For detailed step-by-step instructions, see the [Step-by-Step Guide](#-step-by-step-guide-to-run-the-program) section below.

## 🛠️ Tech Stack

### Core Technologies

- **Language**: C++17
- **OS**: Linux (Ubuntu preferred, but works on Windows/macOS)
- **Build System**: CMake 3.10+
- **Compiler**: g++ or clang++ with C++17 support

### C++ Standard Library Features Used

- `std::thread` - Thread management
- `std::mutex` - Mutual exclusion
- `std::condition_variable` - Thread synchronization
- `std::atomic` - Lock-free atomic operations
- `std::queue` - FIFO data structure
- `std::chrono` - Time measurement

### Debugging & Performance Tools

- **gdb** - Thread debugging and race condition analysis
- **valgrind** - Memory correctness and leak detection
- **perf** - CPU usage and performance profiling
- **htop** - Runtime thread behavior observation

> **Note**: No external frameworks required. This is a pure C++ systems project.

## 📐 System Architecture

```
Client Thread(s)
      |
      v
[ Order Queue ]  <-- mutex + condition_variable
      |
      v
Worker Threads (Order Processing Pool)
      |
      v
[ Execution Engine ]
      |
      v
Execution Log / Output
```

### Architecture Components

1. **Producer Thread**: Simulates incoming orders from clients/systems
2. **Thread-Safe Order Queue**: Safely manages order distribution to workers
3. **Worker Thread Pool**: Concurrently processes orders
4. **Execution Engine**: Simulates deterministic order execution

## 🏗️ Core Components

### 1. Order Structure

Represents a unit of work in the system:

```cpp
struct Order {
    int order_id;
    std::string type;   // BUY / SELL
    int quantity;
    double price;
};
```

### 2. Thread-Safe Order Queue

**Why it matters**: This is where concurrency correctness is demonstrated.

**Responsibilities**:
- Accept orders from producer threads
- Safely hand them off to worker threads
- Block workers when queue is empty

**Key Tools**:
- `std::mutex` - Protects queue access
- `std::condition_variable` - Signals workers when orders arrive
- `std::atomic<bool>` - Thread-safe shutdown flag

### 3. Producer Thread

**What it simulates**:
- Incoming orders from users or systems
- High-frequency arrival under load

**Behavior**:
- Runs in its own thread
- Pushes orders into the queue
- Signals workers when new orders arrive

### 4. Consumer/Worker Threads

**What this simulates**:
- Order validation
- Business logic processing
- Execution latency

**Key Concepts Demonstrated**:
- Blocking waits with condition variables
- Safe shared state access
- Graceful shutdown handling

### 5. Execution Engine

**Purpose**:
- Simulate deterministic execution
- Ensure predictable behavior
- Track processing statistics

## 🚀 Building the Project

### Prerequisites

- CMake 3.10 or higher
- C++17 compatible compiler (g++ 7+ or clang++ 5+)
- pthread library (usually included with Linux)

> 📋 **For detailed version requirements and installation instructions, see [REQUIREMENTS.md](REQUIREMENTS.md)**

### Build Instructions

#### Option 1: Using CMake (Recommended)

**Linux/macOS:**

```bash
# Create build directory
mkdir build
cd build

# Configure and build
cmake ..
make

# Run the executable
./OrderProcessingSimulator
```

**Windows (with MinGW or Visual Studio):**

```bash
# Create build directory
mkdir build
cd build

# Configure (MinGW)
cmake .. -G "MinGW Makefiles"
mingw32-make

# Or configure (Visual Studio)
cmake .. -G "Visual Studio 16 2019"
cmake --build . --config Release

# Run the executable
./OrderProcessingSimulator.exe
```

#### Option 2: Using Makefile (Alternative)

**Linux/macOS:**

```bash
# Build release version
make release

# Or build debug version
make debug

# Run the program
make run

# Clean build artifacts
make clean
```

#### Windows (with MinGW or Visual Studio)

```bash
# Create build directory
mkdir build
cd build

# Configure (MinGW)
cmake .. -G "MinGW Makefiles"
mingw32-make

# Or configure (Visual Studio)
cmake .. -G "Visual Studio 16 2019"
cmake --build . --config Release

# Run the executable
./OrderProcessingSimulator.exe
```

### Build Options

The CMakeLists.txt includes:
- **Debug build**: `-g -O0` flags for debugging
- **Release build**: `-O3` optimization flags
- **Thread safety**: Automatic pthread linking on Linux

## 🔍 Step-by-Step Guide to Run the Program

### Step 1: Verify Prerequisites

First, ensure you have all required tools installed. You can use the automated verification script:

**Linux/macOS/WSL:**
```bash
# Make script executable (first time only)
chmod +x check_requirements.sh

# Run automated verification
./check_requirements.sh
```

**Windows (PowerShell):**
```powershell
# Run automated verification
.\check_requirements.ps1
```

**Or check manually:**
```bash
# Check compiler version (should be 7.0+)
g++ --version

# Check CMake version (should be 3.10+)
cmake --version

# Check if you're in the project directory
pwd
# Should show: .../Multi-Threaded Order Processing Simulator
```

> 💡 **Tip**: The verification script automatically checks all requirements and tests C++17 compilation. If any tool is missing, refer to [REQUIREMENTS.md](REQUIREMENTS.md) for installation instructions.

### Step 2: Build the Project

#### Using CMake (Recommended)

```bash
# Navigate to project root (if not already there)
cd "Multi-Threaded Order Processing Simulator"

# Create build directory
mkdir build
cd build

# Configure the project
cmake ..

# Build the project
make

# Verify the executable was created
ls -lh OrderProcessingSimulator
```

**Expected output during build:**
```
-- The CXX compiler identification is GNU 9.4.0
-- Check for working CXX compiler: /usr/bin/c++
-- Check for working CXX compiler: /usr/bin/c++ -- works
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Configuring done
-- Generating done
-- Build files have been written to: .../build
Scanning dependencies of target OrderProcessingSimulator
[ 50%] Building CXX object CMakeFiles/OrderProcessingSimulator.dir/src/main.cpp.o
[100%] Linking CXX executable OrderProcessingSimulator
[100%] Built target OrderProcessingSimulator
```

#### Using Makefile (Alternative)

```bash
# Navigate to project root
cd "Multi-Threaded Order Processing Simulator"

# Build release version
make release

# Or build debug version (for debugging)
make debug
```

### Step 3: Run the Program

#### Basic Execution

```bash
# From the build directory (if using CMake)
./OrderProcessingSimulator

# Or from project root (if using Makefile)
./OrderProcessingSimulator
```

### Step 4: Observe the Output

The program will display real-time execution information. Here's what to expect:

#### Initial Output (Program Start)

```
========================================
Multi-Threaded Order Processing System
========================================
Configuration:
  - Orders to process: 1000
  - Worker threads: 4
========================================

[Producer] Starting to produce 1000 orders...
[Worker 0] Started.
[Worker 1] Started.
[Worker 2] Started.
[Worker 3] Started.
```

**What's happening:**
- The system initializes with 1 producer and 4 worker threads
- All threads start concurrently
- The producer begins generating orders

#### During Execution (Order Processing)

```
[Worker 140234567890432] Executed Order ID: 0 | Type: BUY | Quantity: 10 | Price: 100
[Worker 140234567890176] Executed Order ID: 1 | Type: SELL | Quantity: 11 | Price: 100.5
[Worker 140234567889920] Executed Order ID: 2 | Type: BUY | Quantity: 12 | Price: 101
[Worker 140234567889664] Executed Order ID: 3 | Type: SELL | Quantity: 13 | Price: 101.5
[Worker 140234567890432] Executed Order ID: 4 | Type: BUY | Quantity: 14 | Price: 102
...
```

**What to observe:**
- **Thread IDs**: Notice different thread IDs (numbers) showing concurrent execution
- **Order Interleaving**: Orders are processed out of sequence, demonstrating true parallelism
- **Order Types**: Alternating BUY and SELL orders
- **Varying Quantities**: Quantities range from 10-29
- **Varying Prices**: Prices range from 100.0-104.5

#### Completion Output

```
[Producer] Finished producing 1000 orders.
[Main] Producer thread joined.
[Worker 0] Shutting down gracefully.
[Worker 1] Shutting down gracefully.
[Worker 2] Shutting down gracefully.
[Worker 3] Shutting down gracefully.

========================================
Execution Summary
========================================
Total orders processed: 1000
Total execution time: 1234 ms
Average throughput: 810.37 orders/sec
========================================
```

**What to verify:**
- ✅ All 1000 orders were processed
- ✅ All worker threads shut down gracefully
- ✅ Total execution time is reasonable (typically 1000-2000ms)
- ✅ Throughput shows orders per second

### Step 5: Understanding the Output

#### Key Observations

1. **Concurrent Processing**
   - Multiple workers process orders simultaneously
   - Notice how thread IDs change in the output
   - Orders may complete out of sequence (this is expected!)

2. **Thread Safety**
   - No garbled output (thanks to output mutex)
   - All orders are processed exactly once
   - No race conditions visible

3. **Performance Metrics**
   - **Total orders processed**: Should equal 1000
   - **Total execution time**: Includes 1ms processing time per order + overhead
   - **Throughput**: Orders per second (higher is better)

#### Expected Performance Range

- **Execution Time**: 1000-2000ms (depends on hardware)
- **Throughput**: 500-1000 orders/sec (depends on CPU cores)
- **Order Processing**: All 1000 orders should complete

### Step 6: Run Multiple Times (Optional)

To observe consistency:

```bash
# Run the program multiple times
./OrderProcessingSimulator
./OrderProcessingSimulator
./OrderProcessingSimulator
```

**What to observe:**
- Execution time may vary slightly (system load)
- Throughput should be consistent
- All orders always processed (deterministic behavior)

### Step 7: Experiment with Parameters (Optional)

Edit `src/main.cpp` to change behavior:

```cpp
const int NUM_ORDERS = 5000;    // Process more orders
const int NUM_WORKERS = 8;      // Use more worker threads
```

Then rebuild and run:

```bash
# Rebuild
make

# Run again
./OrderProcessingSimulator
```

**What to observe:**
- More workers = potentially higher throughput
- More orders = longer execution time
- System behavior remains stable

### Troubleshooting Common Issues

#### Issue: "Permission denied"
```bash
chmod +x OrderProcessingSimulator
./OrderProcessingSimulator
```

#### Issue: "Executable not found"
```bash
# Make sure you're in the right directory
pwd
ls -la OrderProcessingSimulator

# If using CMake, make sure you're in build directory
cd build
./OrderProcessingSimulator
```

#### Issue: Program hangs or doesn't complete
- Check if all threads are shutting down
- Verify no deadlocks (should complete in 1-3 seconds)
- Try reducing NUM_ORDERS to test

#### Issue: Output is garbled
- This shouldn't happen (output is protected by mutex)
- If it does, there may be a system issue

### Next Steps

After successfully running the program:

1. ✅ **Verify Output**: Confirm all 1000 orders processed
2. ✅ **Check Performance**: Note the throughput metric
3. ✅ **Review Code**: Understand the thread synchronization
4. ✅ **Try Debugging**: Use gdb to step through execution (see Debugging section)
5. ✅ **Profile Performance**: Use perf/htop to observe CPU usage (see Debugging section)

## 🐛 Debugging Workflow

### 1. Using GDB for Thread Debugging

```bash
# Compile with debug symbols
cd build
cmake -DCMAKE_BUILD_TYPE=Debug ..
make

# Run with gdb
gdb ./OrderProcessingSimulator

# Useful gdb commands:
(gdb) info threads          # List all threads
(gdb) thread <id>           # Switch to thread
(gdb) break executeOrder    # Set breakpoint
(gdb) watch orderQueue.size()  # Watch variable
(gdb) run                   # Start execution
```

### 2. Memory Safety with Valgrind

```bash
# Check for memory leaks
valgrind --leak-check=full --show-leak-kinds=all ./OrderProcessingSimulator

# Check for race conditions (requires helgrind)
valgrind --tool=helgrind ./OrderProcessingSimulator

# Check for data races (requires drd)
valgrind --tool=drd ./OrderProcessingSimulator
```

### 3. Performance Profiling with perf

```bash
# Record performance data
perf record ./OrderProcessingSimulator

# View report
perf report

# Real-time CPU usage
perf top
```

### 4. Runtime Thread Observation with htop

```bash
# Install htop (if not available)
sudo apt-get install htop  # Ubuntu/Debian

# Run program and observe in htop
htop
# Press 'H' to show threads, 't' for tree view
```

## 🔒 Thread Safety & Synchronization

### Critical Sections

1. **Queue Access**: Protected by `queueMutex`
2. **Output**: Protected by `outputMutex` to prevent garbled console output
3. **Shutdown Flag**: Uses `std::atomic<bool>` for lock-free access

### Synchronization Patterns

- **Producer-Consumer**: Condition variable pattern with mutex
- **Graceful Shutdown**: Atomic flag + condition variable broadcast
- **Lock Scope Minimization**: Locks held only when necessary

### Potential Race Conditions Prevented

- ✅ Queue access race conditions (mutex protection)
- ✅ Lost wake-ups (condition variable predicate)
- ✅ Shutdown race conditions (atomic flag + proper signaling)
- ✅ Output interleaving (output mutex)

## 📊 Performance Characteristics

### Design Decisions

1. **Lock Scope**: Locks are released as soon as possible to maximize parallelism
2. **Condition Variables**: Workers block efficiently instead of busy-waiting
3. **Atomic Operations**: Shutdown flag uses atomic for minimal overhead
4. **Processing Outside Lock**: Order execution happens outside the critical section

### Expected Performance

- **Throughput**: ~800-1000 orders/second (depends on hardware)
- **Latency**: ~1ms per order (simulated processing time)
- **Scalability**: Linear scaling with number of worker threads (up to CPU cores)

## 🎓 Key Learning Points

### For Interviews

1. **Thread Safety**: Demonstrates understanding of mutexes, condition variables, and atomic operations
2. **Producer-Consumer Pattern**: Classic concurrent design pattern
3. **Graceful Shutdown**: Shows production awareness and prevents resource leaks
4. **Performance Considerations**: Lock minimization and efficient synchronization

### For Systems Programming

1. **Deterministic Behavior**: System behaves predictably under load
2. **Resource Management**: Proper thread lifecycle management
3. **Debugging Skills**: Integration with standard debugging tools
4. **Performance Profiling**: Understanding of performance characteristics

## 🔧 Customization

### Adjusting Parameters

Edit `main.cpp` to modify:

```cpp
const int NUM_ORDERS = 1000;    // Number of orders to process
const int NUM_WORKERS = 4;      // Number of worker threads
```

### Modifying Order Processing

The `executeOrder()` function can be extended to:
- Add order validation logic
- Implement order matching
- Add database persistence
- Integrate with external APIs

### Adding Features

Potential enhancements:
- Multiple producer threads
- Priority queue for order types
- Order cancellation mechanism
- Real-time statistics dashboard
- Network interface for remote orders

## 📝 Code Structure

```
.
├── CMakeLists.txt          # Build configuration
├── README.md               # This file
├── .gitignore              # Git ignore rules
└── src/
    └── main.cpp            # Main source code
```

## 🤝 Contributing

This is a demonstration project. Feel free to:
- Fork and experiment
- Add features
- Improve documentation
- Report issues

## 📄 License

This project is provided as-is for educational and demonstration purposes.

## 🙏 Acknowledgments

Designed to demonstrate systems programming skills relevant to:
- Trading firm interviews
- High-frequency systems
- Low-latency applications
- Concurrent systems design

---

**Built with**: C++17, CMake, and a focus on clean, interview-ready code.

