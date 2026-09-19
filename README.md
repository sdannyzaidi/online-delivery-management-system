# Online Delivery Management System

A C++17 console-based application for managing an online store, customers, orders, inventory, and deliveries.

The project was built to practice object-oriented programming, data structures, file handling, and basic order-processing workflows.

## Features

### Inventory

* Manage groceries, medicines, and crockery
* Add, update, and remove items
* Track prices and expiry dates
* Store inventory data in a text file

### Customer Management

* Register and authenticate customers
* Process customers using a FIFO queue
* Maintain customer and order information

### Orders

* Browse available items
* Add multiple items to a cart
* Calculate the total bill
* Generate an order ID
* Assign a dispatcher
* Store order history

### Admin

* Add and remove inventory items
* Remove expired items
* View store inventory
* View orders and sales information
* Add customer and dispatcher details
* Process customer orders

## How It Works

The system has three main user roles:

* **Admin** — manages inventory, customers, dispatchers, and orders
* **Customer** — browses products, creates orders, and checks out
* **Dispatcher** — handles delivery assignments

A typical order follows this flow:

```text
Customer Registration
        ↓
Customer Queue
        ↓
Authentication
        ↓
Browse Products
        ↓
Add Items to Cart
        ↓
Checkout
        ↓
Bill Calculation
        ↓
Dispatcher Assignment
        ↓
Order Confirmation
```

## Project Structure

```text
online-delivery-management-system/
├── src/
│   ├── ODS.cpp
│   └── Store.txt
├── examples/
│   ├── sample_data.txt
│   ├── demo_workflow.md
│   └── test_scenarios.cpp
├── docs/
│   ├── ARCHITECTURE.md
│   ├── API_REFERENCE.md
│   ├── USER_MANUAL.md
│   └── BUSINESS_LOGIC.md
├── tests/
│   ├── unit_tests.cpp
│   └── integration_tests.cpp
├── data/
│   └── sample_stores/
├── config/
│   └── system_config.h
├── README.md
├── LICENSE
├── Makefile
└── CMakeLists.txt
```

## Technologies

* **C++17**
* Object-Oriented Programming
* Linked Lists
* Queues
* Vectors
* File I/O

## OOP Concepts Used

The project uses inheritance to organize the main entities in the system:

```text
Person
├── Customer
├── Admin
└── Dispatcher

Items
├── Grocery
├── Medicine
└── Crockery
```

The project also uses encapsulation, inheritance, polymorphism, and a Singleton implementation for the `Admin` class.

## Data Structures

**Linked Lists**
Used for managing the different inventory categories.

**Queue**
Used to process customers in FIFO order.

**Vectors**
Used for storing order-related data.

**File I/O**
Used to save and load application data from `Store.txt`.

## Getting Started

### Requirements

You need a C++ compiler with C++17 support.

Check your compiler with:

```bash
g++ --version
```

### Compile

Clone the repository and enter the project directory:

```bash
git clone <repository-url>
cd online-delivery-management-system
```

Compile the application:

```bash
g++ -std=c++17 -o ods src/ODS.cpp
```

Run it:

```bash
./ods
```

### Debug Build

```bash
g++ -std=c++17 -g -Wall -Wextra -o ods_debug src/ODS.cpp
./ods_debug
```

## First Run

On the first run, you can:

1. Set up the admin account
2. Add inventory items
3. Add dispatcher details
4. Register customers
5. Create and process orders

Application data is stored using the project's text-based file storage.

## Example Workflow

### Admin

```text
Login
  ↓
Main Menu
  ├── Add Items
  ├── Remove Expired Items
  ├── View Inventory
  ├── View Orders
  ├── View Sales
  ├── Add Customers
  ├── Add Dispatchers
  └── Process Customers
```

### Customer

```text
Register
  ↓
Join Queue
  ↓
Login
  ↓
Browse Items
  ↓
Add to Cart
  ↓
Checkout
  ↓
Order Confirmation
```

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.
