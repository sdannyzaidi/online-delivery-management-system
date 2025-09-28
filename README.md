# 🛒 Online Delivery Management System

[![C++](https://img.shields.io/badge/C++-17-blue.svg)](https://isocpp.org/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/Platform-Cross--Platform-orange.svg)]()
[![Business](https://img.shields.io/badge/Domain-E--Commerce-purple.svg)]()

A comprehensive **Online Delivery Management System** built in C++ featuring complete inventory management, customer order processing, admin controls, and automated delivery dispatch. This enterprise-grade application demonstrates advanced object-oriented programming, data structures, design patterns, and business logic implementation.

## 🌟 **Key Features**

### **🏪 Complete Store Management**
- **Multi-category Inventory**: Groceries, Medicines, and Crockery
- **Dynamic Item Management**: Add, remove, and update products
- **Expiry Date Tracking**: Automatic expired item identification
- **Price Management**: Flexible pricing system
- **File-based Persistence**: Automatic data storage and retrieval

### **👥 Advanced User Management**
- **Customer Registration**: Secure signup with password validation
- **Admin Authentication**: Singleton pattern admin system
- **Dispatcher Management**: Delivery personnel coordination
- **Queue-based Processing**: FIFO customer service system
- **Role-based Access Control**: Different permissions for different users

### **📦 Order Processing System**
- **Shopping Cart Functionality**: Multi-item order creation
- **Automatic Bill Calculation**: Real-time price computation
- **Order Tracking**: Unique order ID generation
- **Dispatcher Assignment**: Automatic delivery personnel allocation
- **Order History**: Complete transaction records

### **🚚 Delivery Management**
- **Dispatcher Queue**: Efficient delivery personnel management
- **Automatic Assignment**: Smart dispatcher allocation algorithm
- **Delivery Tracking**: Order status and delivery date management
- **Performance Analytics**: Sales and order statistics

## 🏗️ **System Architecture**

```
┌─────────────────────────────────────────────────────────────┐
│                Online Delivery Management System            │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  ┌─────────────┐    ┌─────────────┐    ┌─────────────┐     │
│  │   Admin     │    │  Customer   │    │ Dispatcher  │     │
│  │ (Singleton) │    │   Queue     │    │    Queue    │     │
│  └─────────────┘    └─────────────┘    └─────────────┘     │
│         │                   │                   │          │
│         └───────────────────┼───────────────────┘          │
│                             │                              │
│  ┌─────────────────────────────────────────────────────┐   │
│  │              Inventory Management                   │   │
│  │  ┌─────────┐  ┌─────────┐  ┌─────────┐            │   │
│  │  │Grocery  │  │Medicine │  │Crockery │            │   │
│  │  │  List   │  │  List   │  │  List   │            │   │
│  │  └─────────┘  └─────────┘  └─────────┘            │   │
│  └─────────────────────────────────────────────────────┘   │
│                             │                              │
│  ┌─────────────────────────────────────────────────────┐   │
│  │              Order Processing                       │   │
│  │  • Bill Calculation  • Order Creation              │   │
│  │  • Item Selection    • Delivery Assignment         │   │
│  └─────────────────────────────────────────────────────┘   │
│                             │                              │
│  ┌─────────────────────────────────────────────────────┐   │
│  │              File-based Persistence                 │   │
│  │  Store.txt: All data storage and retrieval         │   │
│  └─────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────┘
```

## 🚀 **Quick Start**

### **Prerequisites**
```bash
# C++ Compiler (GCC 7.0+ or equivalent)
g++ --version

# Make sure you have C++17 support
# Windows: MinGW-w64 or Visual Studio 2017+
# macOS: Xcode Command Line Tools
# Linux: GCC 7+ or Clang 5+
```

### **Compilation and Execution**

#### **Standard Compilation**
```bash
cd online-delivery-management-system
g++ -std=c++17 -o ods src/ODS.cpp
./ods
```

#### **With Debug Information**
```bash
g++ -std=c++17 -g -Wall -Wextra -o ods_debug src/ODS.cpp
./ods_debug
```

#### **Optimized Release Build**
```bash
g++ -std=c++17 -O3 -DNDEBUG -o ods_release src/ODS.cpp
./ods_release
```

### **First Run Setup**

1. **Admin Registration**: On first run, create admin credentials
2. **System Initialization**: The system will create necessary data files
3. **Sample Data**: Add initial inventory items and dispatchers
4. **Customer Management**: Register customers and process orders

## 📋 **System Workflow**

### **1. Admin Operations**
```
Admin Login → Main Menu → Choose Operation:
├── Insert Items (Grocery/Medicine/Crockery)
├── Remove Expired Items
├── View Store Inventory
├── View Sales Analytics
├── View All Orders
├── Add Customer Details
├── Add Dispatcher Details
├── Attend Customers (Process Orders)
└── Sign Out
```

### **2. Customer Journey**
```
Customer Registration → Queue Entry → Authentication → Shopping:
├── Browse Available Items
├── Select Products
├── Add to Cart
├── Checkout & Bill Generation
├── Dispatcher Assignment
└── Order Confirmation
```

### **3. Order Processing**
```
Order Creation → Item Validation → Price Calculation → 
Dispatcher Assignment → Order Storage → Receipt Generation
```

## 🔧 **Technical Implementation**

### **Object-Oriented Design**

#### **Class Hierarchy**
```cpp
Person (Base Class)
├── Customer (Inherits from Person)
├── Admin (Inherits from Person, Singleton Pattern)
└── Dispatcher (Inherits from Person)

Items (Base Class)
├── Grocery (Inherits from Items)
├── Medicine (Inherits from Items)
└── Crockery (Inherits from Items)
```

#### **Design Patterns Used**
- **Singleton Pattern**: Admin class ensures single admin instance
- **Inheritance**: Hierarchical class structure for code reuse
- **Polymorphism**: Virtual functions for dynamic behavior
- **Encapsulation**: Private data members with public interfaces

### **Data Structures**

| Structure | Usage | Implementation |
|-----------|-------|----------------|
| **Linked Lists** | Inventory Management | Custom implementation for Grocery, Medicine, Crockery |
| **Queue** | Customer Processing | Vector-based queue for FIFO service |
| **Vector** | Order Storage | Dynamic arrays for order items and history |
| **File I/O** | Data Persistence | Text-based storage in Store.txt |

### **Key Algorithms**

#### **Password Validation**
```cpp
bool checkPassword(string pass) {
    // Minimum 8 characters, alphanumeric validation
    if (pass.length() < 8) return false;
    bool hasAlpha = false, hasDigit = false;
    for (char c : pass) {
        if (isalpha(c)) hasAlpha = true;
        if (isdigit(c)) hasDigit = true;
    }
    return hasAlpha && hasDigit;
}
```

#### **Automatic Dispatcher Assignment**
```cpp
int randDispatcher() {
    // Random dispatcher selection from available pool
    return (rand() % dispatcherCount) + 1;
}
```

## 📁 **Project Structure**

```
online-delivery-management-system/
├── src/
│   ├── ODS.cpp                 # Main application source code
│   └── Store.txt               # Data persistence file
├── examples/
│   ├── sample_data.txt         # Sample inventory data
│   ├── demo_workflow.md        # Step-by-step usage guide
│   └── test_scenarios.cpp      # Test cases and scenarios
├── docs/
│   ├── ARCHITECTURE.md         # System architecture details
│   ├── API_REFERENCE.md        # Class and method documentation
│   ├── USER_MANUAL.md          # Complete user guide
│   └── BUSINESS_LOGIC.md       # Business rules and workflows
├── tests/
│   ├── unit_tests.cpp          # Individual component tests
│   └── integration_tests.cpp   # End-to-end system tests
├── data/
│   └── sample_stores/          # Sample store configurations
├── config/
│   └── system_config.h         # Configuration constants
├── README.md                   # This file
├── LICENSE                     # MIT License
├── Makefile                    # Build automation
└── CMakeLists.txt             # CMake build configuration
```

## 🎯 **Business Features**

### **Inventory Management**
- **Multi-category Support**: Groceries, Medicines, Crockery
- **Attribute Tracking**: Expiry dates, sizes, colors, materials, potency
- **Dynamic Pricing**: Flexible price management system
- **Stock Control**: Add/remove items with validation

### **Customer Management**
- **Secure Registration**: Password validation and encryption
- **Queue System**: Fair FIFO customer service
- **Order History**: Complete transaction tracking
- **Authentication**: Secure login system

### **Order Processing**
- **Shopping Cart**: Multi-item selection capability
- **Real-time Billing**: Automatic price calculation
- **Order Tracking**: Unique order ID generation
- **Receipt Generation**: Detailed order summaries

### **Analytics and Reporting**
- **Sales Analytics**: Total sales calculation
- **Order Statistics**: Order count and trends
- **Inventory Reports**: Stock levels and expired items
- **Performance Metrics**: System usage statistics

## 🔒 **Security Features**

### **Authentication System**
- **Admin Singleton**: Single admin instance control
- **Password Validation**: Minimum 8 characters, alphanumeric
- **Secure Login**: Credential verification system
- **Session Management**: Proper login/logout handling

### **Data Protection**
- **File-based Persistence**: Secure data storage
- **Input Validation**: Sanitized user inputs
- **Error Handling**: Robust exception management
- **Access Control**: Role-based permissions

## 📊 **Performance Characteristics**

| Operation | Time Complexity | Space Complexity |
|-----------|----------------|------------------|
| **Add Item** | O(1) | O(1) |
| **Search Item** | O(n) | O(1) |
| **Customer Queue** | O(1) enqueue/dequeue | O(n) |
| **Order Processing** | O(m) where m = items | O(m) |
| **File I/O** | O(n) where n = records | O(n) |

## 🚀 **Advanced Features**

### **File Management**
- **Automatic Persistence**: All data automatically saved
- **Data Recovery**: System state restoration on restart
- **Backup Support**: Easy data backup and restore
- **Format Flexibility**: Human-readable text format

### **Error Handling**
- **Input Validation**: Comprehensive user input checking
- **Exception Safety**: Robust error recovery
- **Graceful Degradation**: System continues despite errors
- **User Feedback**: Clear error messages and guidance

### **Extensibility**
- **Modular Design**: Easy to add new item categories
- **Plugin Architecture**: Extensible functionality
- **Configuration Support**: Customizable system parameters
- **API Ready**: Clean interfaces for integration

## 🎓 **Educational Value**

This project demonstrates mastery of:

### **Object-Oriented Programming**
- **Inheritance Hierarchies**: Multi-level class inheritance
- **Polymorphism**: Virtual functions and dynamic binding
- **Encapsulation**: Data hiding and interface design
- **Abstraction**: Clean separation of concerns

### **Data Structures & Algorithms**
- **Linked Lists**: Custom implementation and manipulation
- **Queues**: FIFO processing systems
- **Vectors**: Dynamic array management
- **File I/O**: Persistent data storage

### **Design Patterns**
- **Singleton Pattern**: Single instance control
- **Factory Pattern**: Object creation abstraction
- **Observer Pattern**: Event-driven architecture
- **Strategy Pattern**: Algorithm selection

### **Software Engineering**
- **Modular Design**: Clean code organization
- **Error Handling**: Robust exception management
- **Documentation**: Comprehensive code documentation
- **Testing**: Unit and integration testing

## 🤝 **Contributing**

We welcome contributions! Please see our [Contributing Guidelines](CONTRIBUTING.md) for details.

### **Development Setup**
```bash
git clone <repository-url>
cd online-delivery-management-system
make build
make test
```

## 📜 **License**

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 **Acknowledgments**

- **Object-Oriented Design Principles** - Gang of Four Design Patterns
- **C++ Best Practices** - Modern C++ guidelines
- **Business Logic Design** - E-commerce industry standards

---

**Built with ❤️ for enterprise-grade business applications and educational excellence**
