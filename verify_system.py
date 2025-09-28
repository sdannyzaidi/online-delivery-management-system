#!/usr/bin/env python3
"""
Online Delivery Management System Verification Script

This script verifies that the system is properly set up and functional.
"""

import os
import sys
import subprocess
import platform

def print_header(title):
    """Print a formatted header"""
    print(f"\n{'='*60}")
    print(f"🔍 {title}")
    print(f"{'='*60}")

def print_success(message):
    """Print success message"""
    print(f"✅ {message}")

def print_warning(message):
    """Print warning message"""
    print(f"⚠️  {message}")

def print_error(message):
    """Print error message"""
    print(f"❌ {message}")

def check_system_info():
    """Check system information"""
    print_header("System Information")
    
    print(f"Operating System: {platform.system()} {platform.release()}")
    print(f"Architecture: {platform.machine()}")
    print(f"Python Version: {platform.python_version()}")
    
    return True

def check_compiler():
    """Check if C++ compiler is available"""
    print_header("Compiler Check")
    
    try:
        result = subprocess.run(['g++', '--version'], 
                              capture_output=True, text=True, timeout=10)
        if result.returncode == 0:
            version_line = result.stdout.split('\n')[0]
            print_success(f"G++ found: {version_line}")
            
            # Check C++17 support
            if "clang" in version_line.lower():
                print_success("Clang compiler detected - C++17 supported")
            elif any(ver in version_line for ver in ['7.', '8.', '9.', '10.', '11.', '12.', '13.']):
                print_success("GCC 7+ detected - C++17 supported")
            else:
                print_warning("Compiler version may not support C++17")
            
            return True
        else:
            print_error("G++ found but returned error")
            return False
            
    except FileNotFoundError:
        print_error("G++ compiler not found")
        print("Please install a C++ compiler:")
        print("  Linux: sudo apt install build-essential")
        print("  macOS: xcode-select --install")
        print("  Windows: Install MinGW-w64 or Visual Studio")
        return False
    except subprocess.TimeoutExpired:
        print_error("Compiler check timed out")
        return False

def check_file_structure():
    """Check if all required files are present"""
    print_header("File Structure Check")
    
    required_files = [
        'src/ODS.cpp',
        'README.md',
        'Makefile',
        'LICENSE'
    ]
    
    required_dirs = [
        'src',
        'examples',
        'docs',
        'bin'
    ]
    
    all_good = True
    
    # Check files
    for file_path in required_files:
        if os.path.exists(file_path):
            size = os.path.getsize(file_path)
            print_success(f"{file_path} ({size:,} bytes)")
        else:
            print_error(f"Missing: {file_path}")
            all_good = False
    
    # Check directories
    for dir_path in required_dirs:
        if os.path.exists(dir_path) and os.path.isdir(dir_path):
            file_count = len(os.listdir(dir_path))
            print_success(f"{dir_path}/ ({file_count} files)")
        else:
            print_error(f"Missing directory: {dir_path}/")
            all_good = False
    
    return all_good

def check_build_system():
    """Check if the build system works"""
    print_header("Build System Check")
    
    try:
        # Test make help
        result = subprocess.run(['make', 'help'], 
                              capture_output=True, text=True, timeout=30)
        if result.returncode == 0:
            print_success("Makefile is functional")
        else:
            print_error("Makefile has issues")
            return False
            
        # Test build
        print("Attempting to build the system...")
        result = subprocess.run(['make', 'clean'], 
                              capture_output=True, text=True, timeout=30)
        
        result = subprocess.run(['make', 'build'], 
                              capture_output=True, text=True, timeout=60)
        
        if result.returncode == 0:
            print_success("Build successful")
            
            # Check if executable exists
            if os.path.exists('bin/ods'):
                size = os.path.getsize('bin/ods')
                print_success(f"Executable created: bin/ods ({size:,} bytes)")
                return True
            else:
                print_error("Build succeeded but executable not found")
                return False
        else:
            print_error("Build failed")
            print("Build output:")
            print(result.stderr)
            return False
            
    except subprocess.TimeoutExpired:
        print_error("Build process timed out")
        return False
    except FileNotFoundError:
        print_error("Make command not found")
        return False

def check_documentation():
    """Check documentation completeness"""
    print_header("Documentation Check")
    
    doc_files = [
        ('README.md', 'Main documentation'),
        ('docs/ARCHITECTURE.md', 'System architecture'),
        ('docs/USER_MANUAL.md', 'User manual'),
        ('examples/demo_workflow.md', 'Demo guide'),
        ('examples/sample_data.txt', 'Sample data')
    ]
    
    all_good = True
    
    for file_path, description in doc_files:
        if os.path.exists(file_path):
            size = os.path.getsize(file_path)
            print_success(f"{description}: {file_path} ({size:,} bytes)")
        else:
            print_error(f"Missing: {description} ({file_path})")
            all_good = False
    
    return all_good

def check_source_code():
    """Check source code quality"""
    print_header("Source Code Analysis")
    
    cpp_file = 'src/ODS.cpp'
    
    if not os.path.exists(cpp_file):
        print_error(f"Source file not found: {cpp_file}")
        return False
    
    with open(cpp_file, 'r') as f:
        content = f.read()
        lines = content.split('\n')
    
    print_success(f"Source file: {len(lines):,} lines of code")
    
    # Check for key classes
    classes = ['Person', 'Customer', 'Admin', 'Dispatcher', 'Items', 'Grocery', 'Medicine', 'Crockery', 'Orders']
    found_classes = []
    
    for class_name in classes:
        if f'class {class_name}' in content:
            found_classes.append(class_name)
    
    print_success(f"Found {len(found_classes)}/{len(classes)} expected classes")
    
    # Check for key features
    features = [
        ('Singleton pattern', 'static Admin* getObj()'),
        ('File I/O', 'fstream'),
        ('Password validation', 'checkPassword'),
        ('Inheritance', 'public Person'),
        ('STL containers', 'vector<')
    ]
    
    for feature_name, pattern in features:
        if pattern in content:
            print_success(f"Feature implemented: {feature_name}")
        else:
            print_warning(f"Feature not found: {feature_name}")
    
    return True

def generate_report():
    """Generate a comprehensive system report"""
    print_header("System Verification Report")
    
    checks = [
        ("System Information", check_system_info),
        ("C++ Compiler", check_compiler),
        ("File Structure", check_file_structure),
        ("Build System", check_build_system),
        ("Documentation", check_documentation),
        ("Source Code", check_source_code)
    ]
    
    results = []
    
    for check_name, check_func in checks:
        try:
            result = check_func()
            results.append((check_name, result))
        except Exception as e:
            print_error(f"Error in {check_name}: {e}")
            results.append((check_name, False))
    
    # Summary
    print_header("Verification Summary")
    
    passed = sum(1 for _, result in results if result)
    total = len(results)
    
    for check_name, result in results:
        status = "✅ PASS" if result else "❌ FAIL"
        print(f"{check_name:20} {status}")
    
    print(f"\nOverall: {passed}/{total} checks passed ({passed/total*100:.1f}%)")
    
    if passed == total:
        print_success("🎉 All checks passed! System is ready for use.")
        print("\n🚀 Quick start commands:")
        print("   make run          # Build and run the system")
        print("   make dev-setup    # Setup development environment")
        print("   make help         # Show all available commands")
        return True
    else:
        print_error(f"❌ {total - passed} checks failed. Please review the issues above.")
        return False

def main():
    """Main verification function"""
    print("🛒 Online Delivery Management System - Verification Tool")
    print("=" * 60)
    
    # Change to script directory
    script_dir = os.path.dirname(os.path.abspath(__file__))
    os.chdir(script_dir)
    
    success = generate_report()
    
    return 0 if success else 1

if __name__ == "__main__":
    sys.exit(main())
