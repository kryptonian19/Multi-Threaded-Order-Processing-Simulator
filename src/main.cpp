#include <iostream>
#include <thread>
#include <mutex>
#include <condition_variable>
#include <queue>
#include <vector>
#include <atomic>
#include <chrono>
#include <string>

/**
 * Order Structure
 * Represents a unit of work in the trading system
 */
struct Order {
    int order_id;
    std::string type;   // BUY / SELL
    int quantity;
    double price;

    Order(int id, const std::string& t, int qty, double pr)
        : order_id(id), type(t), quantity(qty), price(pr) {}
};

// Global thread-safe order queue
std::queue<Order> orderQueue;
std::mutex queueMutex;
std::condition_variable cv;
std::atomic<bool> shutdown{false};

// Statistics tracking
std::atomic<int> totalOrdersProcessed{0};
std::mutex outputMutex;  // For synchronized output

/**
 * Execution Engine
 * Simulates order execution with deterministic behavior
 */
void executeOrder(const Order& order) {
    // Simulate processing latency (1ms as specified)
    std::this_thread::sleep_for(std::chrono::milliseconds(1));

    // Thread-safe output
    {
        std::lock_guard<std::mutex> lock(outputMutex);
        std::cout << "[Worker " << std::this_thread::get_id() << "] "
                  << "Executed Order ID: " << order.order_id
                  << " | Type: " << order.type
                  << " | Quantity: " << order.quantity
                  << " | Price: " << order.price << std::endl;
    }

    totalOrdersProcessed.fetch_add(1, std::memory_order_relaxed);
}

/**
 * Producer Thread
 * Simulates incoming orders from clients/systems
 */
void produceOrders(int numOrders) {
    std::cout << "[Producer] Starting to produce " << numOrders << " orders..." << std::endl;

    for (int i = 0; i < numOrders; ++i) {
        // Alternate between BUY and SELL orders
        std::string orderType = (i % 2 == 0) ? "BUY" : "SELL";
        int quantity = 10 + (i % 20);  // Vary quantity between 10-29
        double price = 100.0 + (i % 10) * 0.5;  // Vary price between 100.0-104.5

        Order order(i, orderType, quantity, price);

        {
            std::lock_guard<std::mutex> lock(queueMutex);
            orderQueue.push(order);
        }

        // Notify one waiting worker
        cv.notify_one();

        // Small delay to simulate realistic order arrival rate
        std::this_thread::sleep_for(std::chrono::microseconds(100));
    }

    std::cout << "[Producer] Finished producing " << numOrders << " orders." << std::endl;
}

/**
 * Consumer/Worker Thread
 * Processes orders from the queue in a thread-safe manner
 */
void processOrders(int workerId) {
    std::cout << "[Worker " << workerId << "] Started." << std::endl;

    while (true) {
        std::unique_lock<std::mutex> lock(queueMutex);

        // Wait until queue has orders or shutdown is signaled
        cv.wait(lock, [] {
            return !orderQueue.empty() || shutdown.load();
        });

        // Check for graceful shutdown
        if (shutdown.load() && orderQueue.empty()) {
            lock.unlock();
            break;
        }

        // Extract order from queue
        if (!orderQueue.empty()) {
            Order order = orderQueue.front();
            orderQueue.pop();
            lock.unlock();

            // Process the order (this happens outside the lock for better concurrency)
            executeOrder(order);
        } else {
            lock.unlock();
        }
    }

    std::cout << "[Worker " << workerId << "] Shutting down gracefully." << std::endl;
}

/**
 * Main Entry Point
 * Manages thread lifecycle and graceful shutdown
 */
int main() {
    const int NUM_ORDERS = 1000;
    const int NUM_WORKERS = 4;

    std::cout << "========================================" << std::endl;
    std::cout << "Multi-Threaded Order Processing System" << std::endl;
    std::cout << "========================================" << std::endl;
    std::cout << "Configuration:" << std::endl;
    std::cout << "  - Orders to process: " << NUM_ORDERS << std::endl;
    std::cout << "  - Worker threads: " << NUM_WORKERS << std::endl;
    std::cout << "========================================" << std::endl << std::endl;

    auto startTime = std::chrono::high_resolution_clock::now();

    // Start producer thread
    std::thread producer(produceOrders, NUM_ORDERS);

    // Start worker threads
    std::vector<std::thread> workers;
    for (int i = 0; i < NUM_WORKERS; ++i) {
        workers.emplace_back(processOrders, i);
    }

    // Wait for producer to finish
    producer.join();
    std::cout << "[Main] Producer thread joined." << std::endl;

    // Signal shutdown to all workers
    {
        std::lock_guard<std::mutex> lock(queueMutex);
        shutdown.store(true);
    }
    cv.notify_all();  // Wake up all waiting workers

    // Wait for all workers to finish
    for (auto& worker : workers) {
        worker.join();
    }

    auto endTime = std::chrono::high_resolution_clock::now();
    auto duration = std::chrono::duration_cast<std::chrono::milliseconds>(
        endTime - startTime).count();

    std::cout << std::endl;
    std::cout << "========================================" << std::endl;
    std::cout << "Execution Summary" << std::endl;
    std::cout << "========================================" << std::endl;
    std::cout << "Total orders processed: " << totalOrdersProcessed.load() << std::endl;
    std::cout << "Total execution time: " << duration << " ms" << std::endl;
    std::cout << "Average throughput: " 
              << (totalOrdersProcessed.load() * 1000.0 / duration) << " orders/sec" << std::endl;
    std::cout << "========================================" << std::endl;

    return 0;
}

