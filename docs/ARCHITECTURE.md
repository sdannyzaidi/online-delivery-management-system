# 🏗️ System Architecture Documentation

This document provides detailed technical architecture information for the Online Delivery Management System.

## 📋 **System Overview**

The Online Delivery Management System is a comprehensive C++ application that implements a complete e-commerce backend with inventory management, customer processing, and order fulfillment capabilities.

### **Core Design Principles**
- **Object-Oriented Design**: Hierarchical class structure with inheritance
- **Design Patterns**: Singleton, Factory, and Strategy patterns
- **Data Persistence**: File-based storage with automatic recovery
- **Modular Architecture**: Loosely coupled components
- **Scalable Design**: Extensible for future enhancements

## 🏛️ **Architectural Layers**

### **1. Presentation Layer**
```
┌─────────────────────────────────────┐
│           User Interface            │
│  • Console-based Menu System       │
│  • Input/Output Handling           │
│  • User Authentication             │
│  • Error Message Display           │
└─────────────────────────────────────┘
```

### **2. Business Logic Layer**
```
┌─────────────────────────────────────┐
│          Business Logic             │
│  • Order Processing                │
│  • Inventory Management            │
│  • Customer Service                │
│  • Billing Calculations            │
│  • Dispatcher Assignment           │
└─────────────────────────────────────┘
```

### **3. Data Access Layer**
```
┌─────────────────────────────────────┐
│          Data Management            │
│  • File I/O Operations             │
│  • Data Structure Management       │
│  • Persistence Handling            │
│  • Data Validation                 │
└─────────────────────────────────────┘
```

### **4. Storage Layer**
```
┌─────────────────────────────────────┐
│          Data Storage               │
│  • Store.txt (Primary Database)    │
│  • Structured Text Format          │
│  • Automatic Backup                │
└─────────────────────────────────────┘
```

## 🔧 **Class Architecture**

### **Core Class Hierarchy**

```cpp
// Base Classes
Person
├── Customer (Queue-based processing)
├── Admin (Singleton pattern)
└── Dispatcher (Pool management)

Items
├── Grocery (Expiry tracking)
├── Medicine (Potency management)
└── Crockery (Material/Color attributes)

// Utility Classes
Orders (Order management)
Login (Authentication)
Onlinedepartmentalstore (Main controller)
```

### **Data Structure Classes**

```cpp
// Container Classes
listGrocery (Linked list implementation)
listMedicine (Linked list implementation)
listCrockery (Linked list implementation)
customerqueue (Vector-based queue)
Dispatchers (Vector-based pool)
```

## 🔄 **System Flow Architecture**

### **1. System Initialization Flow**
```
Application Start
    ↓
Admin Authentication Check
    ↓
[First Run] → Admin Registration → Credential Storage
    ↓
[Existing] → Login Verification → Access Granted
    ↓
Data Loading from Store.txt
    ↓
Main Menu Display
```

### **2. Order Processing Flow**
```
Customer Selection
    ↓
Authentication Verification
    ↓
Inventory Display
    ↓
Item Selection Loop
    ├── Item Validation
    ├── Price Calculation
    └── Cart Management
    ↓
Bill Generation
    ↓
Dispatcher Assignment
    ↓
Order Creation & Storage
    ↓
Receipt Generation
```

### **3. Inventory Management Flow**
```
Admin Menu Selection
    ↓
Item Category Selection
    ↓
Item Data Input
    ↓
Validation & Processing
    ↓
Linked List Insertion
    ↓
File Persistence
    ↓
Confirmation Display
```

## 🗄️ **Data Architecture**

### **File Storage Format**
```
Store.txt Structure:
├── Admin admin_name admin_password
├── N Item item_name category attr1 attr2 price
├── N Customer customer_name password date
├── N Dispatcher dispatcher_name password
└── N Order customer_id dispatcher_id date item1 item2 ...
```

### **Memory Data Structures**

#### **Linked Lists (Inventory)**
```cpp
template<class T>
class LinkedList {
    T* head;
    void insert(T* node);
    void remove(T* node);
    T* search(criteria);
    void display();
}
```

#### **Queue (Customer Processing)**
```cpp
class CustomerQueue {
    vector<Customer> arr;
    int capacity;
    void enqueue(Customer c);
    Customer dequeue();
    bool isEmpty();
    bool isFull();
}
```

#### **Vector (Orders & Dispatchers)**
```cpp
vector<Orders> order;        // Order history
vector<Dispatcher> pool;     // Dispatcher pool
vector<int> cart_items;      // Shopping cart
```

## 🎯 **Design Patterns Implementation**

### **1. Singleton Pattern (Admin Class)**
```cpp
class Admin : public Person {
private:
    static Admin* obj;
    Admin() { /* Private constructor */ }
    
public:
    static Admin* getObj() {
        if (obj == NULL)
            obj = new Admin();
        return obj;
    }
};
```

**Benefits:**
- Ensures single admin instance
- Global access point
- Lazy initialization
- Thread-safe (single-threaded context)

### **2. Factory Pattern (Item Creation)**
```cpp
// Implicit factory pattern in menu system
switch(category) {
    case 1: return new Grocery(params);
    case 2: return new Medicine(params);
    case 3: return new Crockery(params);
}
```

### **3. Template Pattern (List Operations)**
```cpp
// Common pattern for all list operations
void processItem() {
    validateInput();
    createItem();
    insertIntoList();
    persistToFile();
    displayConfirmation();
}
```

## 🔐 **Security Architecture**

### **Authentication System**
```
User Input → Password Validation → Credential Verification → Access Grant
    ↓              ↓                      ↓                    ↓
Length Check   Character Check      File Lookup         Session Start
Complexity     Alphanumeric         Hash Comparison     Menu Access
```

### **Data Protection**
- **Input Sanitization**: All user inputs validated
- **File Access Control**: Controlled file operations
- **Memory Management**: Proper allocation/deallocation
- **Error Handling**: Graceful failure recovery

## 📊 **Performance Architecture**

### **Time Complexity Analysis**

| Operation | Data Structure | Time Complexity | Space Complexity |
|-----------|---------------|-----------------|------------------|
| **Add Item** | Linked List | O(1) | O(1) |
| **Search Item** | Linked List | O(n) | O(1) |
| **Customer Enqueue** | Vector | O(1) amortized | O(1) |
| **Customer Dequeue** | Vector | O(n) | O(1) |
| **Order Creation** | Vector | O(m) where m=items | O(m) |
| **File I/O** | Text File | O(n) where n=records | O(n) |

### **Memory Usage Patterns**
```
Stack Memory:
├── Local variables and function calls
├── Menu navigation state
└── Temporary calculation variables

Heap Memory:
├── Dynamic object creation (new/delete)
├── Linked list nodes
├── Vector dynamic resizing
└── String objects

File Storage:
├── Persistent data storage
├── System state preservation
└── Data recovery capability
```

## 🔄 **Concurrency Architecture**

### **Single-Threaded Design**
The current system uses a single-threaded architecture suitable for:
- **Console Applications**: Sequential user interaction
- **File-based Storage**: No concurrent access issues
- **Simple Deployment**: No threading complexity
- **Educational Purpose**: Clear execution flow

### **Future Multi-threading Considerations**
```cpp
// Potential threading model for scalability
class ThreadSafeAdmin {
    static mutex admin_mutex;
    static Admin* getObj() {
        lock_guard<mutex> lock(admin_mutex);
        // Thread-safe singleton creation
    }
};

class ConcurrentOrderProcessor {
    queue<Order> order_queue;
    mutex queue_mutex;
    condition_variable cv;
    // Producer-consumer pattern for order processing
};
```

## 🚀 **Scalability Architecture**

### **Current Limitations**
- **File-based Storage**: Limited concurrent access
- **Memory-based Processing**: RAM constraints
- **Single-threaded**: No parallel processing
- **Console Interface**: Limited user experience

### **Scalability Enhancements**

#### **Database Integration**
```cpp
class DatabaseManager {
    Connection* db_conn;
    void executeQuery(string sql);
    ResultSet* fetchResults(string query);
    void beginTransaction();
    void commitTransaction();
};
```

#### **Web Service Architecture**
```cpp
class RESTController {
    void handleGET(Request req, Response res);
    void handlePOST(Request req, Response res);
    void handlePUT(Request req, Response res);
    void handleDELETE(Request req, Response res);
};
```

#### **Microservices Design**
```
┌─────────────┐  ┌─────────────┐  ┌─────────────┐
│  Inventory  │  │   Orders    │  │  Customer   │
│   Service   │  │   Service   │  │   Service   │
└─────────────┘  └─────────────┘  └─────────────┘
       │                │                │
       └────────────────┼────────────────┘
                        │
              ┌─────────────┐
              │   Gateway   │
              │   Service   │
              └─────────────┘
```

## 🔧 **Extension Architecture**

### **Plugin System Design**
```cpp
class ItemPlugin {
public:
    virtual void createItem() = 0;
    virtual void validateItem() = 0;
    virtual void displayItem() = 0;
};

class PluginManager {
    vector<ItemPlugin*> plugins;
    void loadPlugin(string plugin_name);
    void registerPlugin(ItemPlugin* plugin);
};
```

### **Configuration Management**
```cpp
class ConfigManager {
    map<string, string> config_values;
    void loadConfig(string config_file);
    string getValue(string key);
    void setValue(string key, string value);
};
```

This architecture provides a solid foundation for a scalable, maintainable, and extensible e-commerce management system while demonstrating advanced software engineering principles.
