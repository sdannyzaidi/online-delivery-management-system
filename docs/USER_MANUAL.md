# 📖 User Manual - Online Delivery Management System

This comprehensive user manual provides step-by-step instructions for using the Online Delivery Management System.

## 🚀 **Getting Started**

### **System Requirements**
- **Operating System**: Windows, macOS, or Linux
- **Compiler**: C++17 compatible compiler (GCC 7+, Clang 5+, MSVC 2017+)
- **Memory**: Minimum 512MB RAM
- **Storage**: 50MB free disk space

### **Installation**

#### **Quick Installation**
```bash
# Clone or download the repository
cd online-delivery-management-system

# Build the application
make build

# Run the system
make run
```

#### **Manual Compilation**
```bash
g++ -std=c++17 -o ods src/ODS.cpp
./ods
```

## 👨‍💼 **Admin User Guide**

### **First-Time Setup**

When you run the system for the first time:

1. **Admin Registration**
   ```
   Dear Admin, Please Signup. Enter Your credentials.
   Enter username: admin
   Enter Password: Admin123
   ```
   
   **Password Requirements:**
   - Minimum 8 characters
   - Must contain both letters and numbers
   - Examples: `Admin123`, `Manager456`, `Store789`

2. **Admin Login**
   ```
   Now, Please Sign In.
   Enter username: admin
   Enter Password: Admin123
   ```

### **Main Admin Menu**

After successful login, you'll see:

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

### **1. Insert Items (Option 1)**

Add new products to your inventory:

#### **Adding Grocery Items**
```
Press 1 for Grocery

Enter Grocery Name: Milk
Enter Expiry Date: 2024-12-31
Enter Size: 1L
Enter price: 50
```

**Grocery Attributes:**
- **Name**: Product name (no spaces, use underscores)
- **Expiry Date**: Format YYYY-MM-DD
- **Size**: Package size (1L, 500g, Large, etc.)
- **Price**: Numeric value in your currency

#### **Adding Medicine Items**
```
Press 2 for Medicine

Enter Name: Paracetamol
Enter the potency: 500mg
Enter the expiry date: 2025-03-15
Enter Price: 25
```

**Medicine Attributes:**
- **Name**: Medicine name
- **Potency**: Strength (500mg, 100ml, etc.)
- **Expiry Date**: Format YYYY-MM-DD
- **Price**: Numeric value

#### **Adding Crockery Items**
```
Press 3 for Crockery

Enter Crockery Name: Dinner_Plate
Enter Material: Ceramic
Enter the color: White
Enter price: 150
```

**Crockery Attributes:**
- **Name**: Item name
- **Material**: Ceramic, Glass, Steel, Wood, etc.
- **Color**: White, Blue, Silver, etc.
- **Price**: Numeric value

### **2. Remove Expired Items (Option 2)**

Automatically removes items past their expiry date:
```
Press 2 To Remove Expired Item.

Checking for expired items...
Found expired item: Eggs (Expiry: 2024-12-20)
Item removed from inventory.
```

### **3. View Store Items (Option 3)**

Display complete inventory:
```
--- STORE ITEMS ---
1 Item Milk Grocery 2024-12-31 1L 50
2 Item Bread Grocery 2024-12-25 Large 30
3 Item Paracetamol Medicine 2025-03-15 500mg 25
4 Item Dinner_Plate Crockery Ceramic White 150
```

**Format**: `ID Item Name Category Attribute1 Attribute2 Price`

### **4. View Total Sales (Option 4)**

See sales analytics:
```
--- TOTAL SALES ---
Total Sales: 1250
Total Orders: 8
Average Order Value: 156.25
```

### **5. View All Orders (Option 5)**

Review order history:
```
--- VIEWING ORDERS ---
Order 1 1 15-12-2024 1 3 9 
Order 2 2 16-12-2024 2 5 
```

**Format**: `Order OrderID CustomerID DispatcherID Date ItemID1 ItemID2 ...`

### **6. Add Customer Details (Option 6)**

Register new customers:
```
--- ADDING CUSTOMER ---
Enter username: alice_customer
Enter Password: Customer123

Sign Up Successful!
Do You Want To Add Another Customer? (Y/N)
```

### **7. Add Dispatcher Details (Option 7)**

Add delivery personnel:
```
--- ADDING DISPATCHER DETAILS ---
Enter Dispatcher Name: John_Smith
Enter Dispatcher Password: Dispatch123

Dispatcher Added Successfully!
Do You Want To Add Another Dispatcher? (Y/N)
```

### **8. Attend Customers (Option 8)**

Process customer orders:

1. **Customer Authentication**
   ```
   Attending Customer alice_customer
   Enter Password: Customer123
   ```

2. **Item Selection**
   ```
   --- STORE ITEMS ---
   1 Item Milk Grocery 2024-12-31 1L 50
   2 Item Bread Grocery 2024-12-25 Large 30
   ...
   
   What Do You Want To Purchase?
   1
   
   Item Added to Cart: Milk - Price: 50
   Do you want to purchase more items? (Y/N)
   ```

3. **Order Completion**
   ```
   TOTAL BILL: 245
   ORDER ID: 1
   DISPATCHER ASSIGNED: 1
   DATE OF ARRIVAL: 15-12-2024
   ```

### **9. Sign Out (Option 9)**

Safely exit the system:
```
Press 9 TO Signout
Thank you for using Online Delivery Management System!
```

## 🛒 **Customer Experience**

### **Customer Registration Process**

Customers are registered by admin through Option 6:
1. Admin selects "Add Customer Details"
2. Customer provides username and password
3. System validates password requirements
4. Customer is added to the queue

### **Shopping Process**

When admin processes customers (Option 8):
1. **Queue Selection**: Customers are served in FIFO order
2. **Authentication**: Customer enters password
3. **Shopping**: Browse and select items
4. **Checkout**: Review bill and confirm order
5. **Delivery**: Automatic dispatcher assignment

### **Order Tracking**

Customers receive:
- **Order ID**: Unique identifier
- **Total Bill**: Complete cost breakdown
- **Dispatcher ID**: Assigned delivery person
- **Delivery Date**: Expected arrival date

## 🚚 **Dispatcher Management**

### **Dispatcher Registration**

Dispatchers are added through Admin Option 7:
- **Name**: Dispatcher identifier
- **Password**: Authentication credential
- **Automatic Assignment**: System assigns orders automatically

### **Order Assignment Algorithm**

The system uses random assignment:
```cpp
int randDispatcher() {
    return (rand() % dispatcherCount) + 1;
}
```

## 📊 **Data Management**

### **File Storage**

All data is stored in `src/Store.txt`:
```
Admin admin Admin123
1 Item Milk Grocery 2024-12-31 1L 50
1 Customer alice_customer Customer123 15-12-2024
1 Dispatcher John_Smith Dispatch123
1 Order 1 1 15-12-2024 1 3
```

### **Data Backup**

**Manual Backup:**
```bash
cp src/Store.txt backup_$(date +%Y%m%d).txt
```

**Restore Data:**
```bash
cp backup_20241228.txt src/Store.txt
```

### **Data Reset**

To start fresh:
```bash
rm src/Store.txt
# System will prompt for new admin setup
```

## 🔧 **Troubleshooting**

### **Common Issues**

#### **Build Errors**
```bash
# Update compiler
sudo apt update && sudo apt install build-essential  # Linux
brew install gcc                                      # macOS

# Check C++17 support
g++ --version
```

#### **Runtime Errors**
```bash
# Permission issues
chmod +x bin/ods

# Missing data file
touch src/Store.txt
```

#### **Password Issues**
- **Too Short**: Must be 8+ characters
- **Not Alphanumeric**: Must contain letters AND numbers
- **Examples**: `Admin123`, `User456`, `Pass789`

#### **File Access Issues**
```bash
# Check file permissions
ls -la src/Store.txt

# Fix permissions
chmod 644 src/Store.txt
```

### **Performance Issues**

#### **Large Inventory**
- System handles 1000+ items efficiently
- File I/O may slow with 10,000+ records
- Consider database upgrade for large scale

#### **Memory Usage**
- Typical usage: 10-50MB RAM
- Large orders may use more memory
- Monitor with system tools if needed

## 📞 **Support**

### **Getting Help**

1. **Documentation**: Check docs/ directory
2. **Examples**: Review examples/ directory
3. **Build Issues**: Use `make help`
4. **Code Issues**: Check compiler warnings

### **Reporting Issues**

When reporting problems, include:
- Operating system and version
- Compiler version (`g++ --version`)
- Error messages (full text)
- Steps to reproduce
- Sample data if relevant

## 🎯 **Best Practices**

### **Admin Operations**
1. **Regular Backups**: Save Store.txt frequently
2. **Expired Items**: Check and remove regularly
3. **Inventory Management**: Keep reasonable stock levels
4. **Customer Service**: Process customers promptly

### **Data Entry**
1. **Consistent Naming**: Use clear, consistent names
2. **Date Formats**: Always use YYYY-MM-DD
3. **Price Accuracy**: Double-check all prices
4. **No Spaces**: Use underscores in names

### **System Maintenance**
1. **Regular Cleanup**: Remove old data periodically
2. **Monitor Performance**: Watch for slowdowns
3. **Update Software**: Keep compiler updated
4. **Security**: Use strong passwords

This user manual provides comprehensive guidance for effectively using the Online Delivery Management System. For technical details, refer to the Architecture documentation.
