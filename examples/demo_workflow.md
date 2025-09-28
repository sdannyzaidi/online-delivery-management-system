# 🎯 Demo Workflow Guide

This guide walks you through a complete demonstration of the Online Delivery Management System, showcasing all major features and functionality.

## 🚀 **Getting Started**

### **Step 1: Compile and Run**
```bash
cd online-delivery-management-system
g++ -std=c++17 -o ods src/ODS.cpp
./ods
```

### **Step 2: First-Time Setup**

When you run the system for the first time, you'll see:

```
Dear Admin, Please Signup. Enter Your credentials.
Enter username: 
```

**Create Admin Account:**
1. Enter username: `admin`
2. Enter password: `Admin123` (must be 8+ chars, alphanumeric)

The system will then ask you to sign in with these credentials.

## 👨‍💼 **Admin Operations Walkthrough**

After successful login, you'll see the Admin Menu:

```
ADMIN MENU 

Press 1 To Insert Items.
Press 2 To Remove Expired Item.
Press 3 To View Store Items.
Press 4 To View Total Sales.
Press 5 To View All Orders made.
Press 6 To Add Customers Details.
Press 7 To Add Dispatchers Details.
Press 8 To Attend Customers.
Press 9 TO Signout
```

### **Demo Scenario 1: Setting Up Inventory**

#### **Add Grocery Items (Option 1)**
```
Press 1 To Insert Items.
Press 1 for Grocery
Press 2 for Medicine  
Press 3 for Crockery

Choice: 1

Enter Grocery Name: Milk
Enter Expiry Date: 2024-12-31
Enter Size: 1L
Enter price: 50
```

**Add more groceries:**
- Bread, 2024-12-25, Large, 30
- Eggs, 2024-12-20, Dozen, 120
- Rice, 2025-06-15, 5kg, 250

#### **Add Medicine Items**
```
Choice: 2

Enter Name: Paracetamol
Enter the potency: 500mg
Enter the expiry date: 2025-03-15
Enter Price: 25
```

**Add more medicines:**
- Aspirin, 100mg, 2025-02-20, 15
- Cough_Syrup, 100ml, 2024-11-30, 85

#### **Add Crockery Items**
```
Choice: 3

Enter Crockery Name: Dinner_Plate
Enter Material: Ceramic
Enter the color: White
Enter price: 150
```

**Add more crockery:**
- Coffee_Mug, Glass, Blue, 75
- Bowl_Set, Steel, Silver, 300

### **Demo Scenario 2: View Inventory (Option 3)**

After adding items, view your inventory:
```
Press 3 To View Store Items.

--- STORE ITEMS ---
1 Item Milk Grocery 2024-12-31 1L 50
2 Item Bread Grocery 2024-12-25 Large 30
3 Item Eggs Grocery 2024-12-20 Dozen 120
4 Item Rice Grocery 2025-06-15 5kg 250
5 Item Paracetamol Medicine 2025-03-15 500mg 25
6 Item Aspirin Medicine 2025-02-20 100mg 15
7 Item Cough_Syrup Medicine 2024-11-30 100ml 85
8 Item Dinner_Plate Crockery Ceramic White 150
9 Item Coffee_Mug Crockery Glass Blue 75
10 Item Bowl_Set Crockery Steel Silver 300
```

### **Demo Scenario 3: Add Dispatchers (Option 7)**

```
Press 7 To Add Dispatchers Details.

--- ADDING DISPATCHER DETAILS ---
Enter Dispatcher Name: John_Smith
Enter Dispatcher Password: Dispatch123
Dispatcher Added Successfully!

Do You Want To Add Another Dispatcher? (Y/N)
Y

Enter Dispatcher Name: Sarah_Johnson
Enter Dispatcher Password: Deliver456
Dispatcher Added Successfully!

Do You Want To Add Another Dispatcher? (Y/N)
N
```

### **Demo Scenario 4: Add Customers (Option 6)**

```
Press 6 To Add Customers Details.

--- ADDING CUSTOMER ---
Enter username: 
alice_customer
Enter Password: 
Customer123
Sign Up Successful!
Customer SignUp Successful

Do You Want To Add Another Customer? (Y/N)
Y

Enter username: 
bob_buyer
Enter Password: 
Buyer789
Sign Up Successful!
Customer SignUp Successful

Do You Want To Add Another Customer? (Y/N)
N
```

## 🛒 **Customer Order Processing**

### **Demo Scenario 5: Process Customer Orders (Option 8)**

```
Press 8 To Attend Customers.

Attending Customer alice_customer
Enter Password: Customer123

--- STORE ITEMS ---
1 Item Milk Grocery 2024-12-31 1L 50
2 Item Bread Grocery 2024-12-25 Large 30
3 Item Eggs Grocery 2024-12-20 Dozen 120
4 Item Rice Grocery 2025-06-15 5kg 250
5 Item Paracetamol Medicine 2025-03-15 500mg 25
6 Item Aspirin Medicine 2025-02-20 100mg 15
7 Item Cough_Syrup Medicine 2024-11-30 100ml 85
8 Item Dinner_Plate Crockery Ceramic White 150
9 Item Coffee_Mug Crockery Glass Blue 75
10 Item Bowl_Set Crockery Steel Silver 300

What Do You Want To Purchase?
1

Item Added to Cart: Milk - Price: 50

Do you want to purchase more items? (Y/N)
Y

What Do You Want To Purchase?
3

Item Added to Cart: Eggs - Price: 120

Do you want to purchase more items? (Y/N)
Y

What Do You Want To Purchase?
9

Item Added to Cart: Coffee_Mug - Price: 75

Do you want to purchase more items? (Y/N)
N

--------------------------------------------
TOTAL BILL: 245
ORDER ID: 1
DISPATCHER ASSIGNED: 1
DATE OF ARRIVAL: 15-12-2024
--------------------------------------------
```

### **Process Second Customer**

```
Press 8 To Attend Customers.

Attending Customer bob_buyer
Enter Password: Buyer789

What Do You Want To Purchase?
2

Item Added to Cart: Bread - Price: 30

Do you want to purchase more items? (Y/N)
Y

What Do You Want To Purchase?
5

Item Added to Cart: Paracetamol - Price: 25

Do you want to purchase more items? (Y/N)
N

--------------------------------------------
TOTAL BILL: 55
ORDER ID: 2
DISPATCHER ASSIGNED: 2
DATE OF ARRIVAL: 16-12-2024
--------------------------------------------
```

## 📊 **Analytics and Reporting**

### **Demo Scenario 6: View Sales Analytics (Option 4)**

```
Press 4 To View Total Sales.

--- TOTAL SALES ---
Total Sales: 300
Total Orders: 2
Average Order Value: 150
```

### **Demo Scenario 7: View All Orders (Option 5)**

```
Press 5 To View All Orders made.

--- VIEWING ORDERS ---
Order 1 1 15-12-2024 1 3 9 
Order 2 2 16-12-2024 2 5 
```

**Order Details:**
- **Order 1**: Customer ID 1, Dispatcher 1, Date: 15-12-2024, Items: 1,3,9 (Milk, Eggs, Coffee_Mug)
- **Order 2**: Customer ID 2, Dispatcher 2, Date: 16-12-2024, Items: 2,5 (Bread, Paracetamol)

## 🔧 **Advanced Features Demo**

### **Demo Scenario 8: Remove Expired Items (Option 2)**

```
Press 2 To Remove Expired Item.

Checking for expired items...
Found expired item: Eggs (Expiry: 2024-12-20)
Item removed from inventory.
```

### **Demo Scenario 9: System Persistence**

1. **Exit the system** (Option 9)
2. **Restart the application**
3. **Login with same admin credentials**
4. **View Store Items** - All data is preserved!

The system automatically saves all data to `Store.txt`:
```
Admin admin Admin123
1 Item Milk Grocery 2024-12-31 1L 50
2 Item Bread Grocery 2024-12-25 Large 30
...
1 Customer alice_customer Customer123 15-12-2024
2 Customer bob_buyer Buyer789 16-12-2024
1 Dispatcher John_Smith Dispatch123
2 Dispatcher Sarah_Johnson Deliver456
1 Order 1 1 15-12-2024 1 3 9
2 Order 2 2 16-12-2024 2 5
```

## 🎯 **Complete Demo Checklist**

### **✅ Admin Setup**
- [x] Create admin account
- [x] Login successfully
- [x] Access admin menu

### **✅ Inventory Management**
- [x] Add grocery items (4 items)
- [x] Add medicine items (3 items)
- [x] Add crockery items (3 items)
- [x] View complete inventory
- [x] Remove expired items

### **✅ User Management**
- [x] Add dispatchers (2 dispatchers)
- [x] Add customers (2 customers)
- [x] Verify user registration

### **✅ Order Processing**
- [x] Process customer orders (2 orders)
- [x] Multi-item cart functionality
- [x] Bill calculation
- [x] Dispatcher assignment
- [x] Order confirmation

### **✅ Analytics & Reporting**
- [x] View total sales
- [x] View all orders
- [x] Order history tracking

### **✅ System Features**
- [x] Data persistence
- [x] System restart with data recovery
- [x] Password validation
- [x] Error handling

## 🚀 **Next Steps**

After completing this demo, you can:

1. **Extend Functionality**: Add new item categories
2. **Enhance UI**: Improve user interface design
3. **Add Features**: Implement order status tracking
4. **Database Integration**: Replace file storage with database
5. **Web Interface**: Create web-based frontend
6. **Mobile App**: Develop mobile application
7. **API Development**: Create REST API endpoints
8. **Analytics Dashboard**: Build reporting dashboard

## 💡 **Tips for Demo Presentation**

1. **Prepare Sample Data**: Have realistic item names and prices ready
2. **Show Error Handling**: Demonstrate password validation failures
3. **Highlight Architecture**: Explain the class hierarchy and design patterns
4. **Demonstrate Persistence**: Show data survival across restarts
5. **Explain Business Logic**: Walk through the complete order workflow
6. **Show Scalability**: Discuss how the system can be extended

This comprehensive demo showcases the full capabilities of the Online Delivery Management System and demonstrates professional-grade software development skills!
