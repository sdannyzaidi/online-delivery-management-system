# Online Delivery Management System Makefile
# Professional build system for C++ application

# Compiler and flags
CXX = g++
CXXFLAGS = -std=c++17 -Wall -Wextra -Wpedantic
DEBUGFLAGS = -g -DDEBUG -fsanitize=address -fsanitize=undefined
RELEASEFLAGS = -O3 -DNDEBUG -march=native
TESTFLAGS = -coverage --coverage

# Directories
SRCDIR = src
EXAMPLEDIR = examples
TESTDIR = tests
BUILDDIR = build
BINDIR = bin
DATADIR = data

# Source files
MAIN_SRC = $(SRCDIR)/ODS.cpp
TEST_SRC = $(wildcard $(TESTDIR)/*.cpp)
EXAMPLE_SRC = $(wildcard $(EXAMPLEDIR)/*.cpp)

# Target executables
TARGET = ods
DEBUG_TARGET = ods_debug
RELEASE_TARGET = ods_release
TEST_TARGET = test_runner

# Default target
.PHONY: all
all: release

# Create necessary directories
$(BUILDDIR) $(BINDIR) $(DATADIR):
	mkdir -p $@

# Debug build
.PHONY: debug
debug: $(BINDIR)/$(DEBUG_TARGET)

$(BINDIR)/$(DEBUG_TARGET): $(MAIN_SRC) | $(BINDIR)
	@echo "🔨 Building debug version..."
	$(CXX) $(CXXFLAGS) $(DEBUGFLAGS) -o $@ $<
	@echo "✅ Debug build complete: $@"

# Release build
.PHONY: release
release: $(BINDIR)/$(RELEASE_TARGET)

$(BINDIR)/$(RELEASE_TARGET): $(MAIN_SRC) | $(BINDIR)
	@echo "🚀 Building release version..."
	$(CXX) $(CXXFLAGS) $(RELEASEFLAGS) -o $@ $<
	@echo "✅ Release build complete: $@"

# Standard build
.PHONY: build
build: $(BINDIR)/$(TARGET)

$(BINDIR)/$(TARGET): $(MAIN_SRC) | $(BINDIR)
	@echo "🔧 Building standard version..."
	$(CXX) $(CXXFLAGS) -o $@ $<
	@echo "✅ Standard build complete: $@"

# Test build (if test files exist)
.PHONY: test
test: $(BINDIR)/$(TEST_TARGET)
	@echo "🧪 Running tests..."
	./$(BINDIR)/$(TEST_TARGET)

$(BINDIR)/$(TEST_TARGET): $(TEST_SRC) | $(BINDIR)
	@if [ -n "$(TEST_SRC)" ]; then \
		echo "🔬 Building test suite..."; \
		$(CXX) $(CXXFLAGS) $(TESTFLAGS) -o $@ $(TEST_SRC); \
		echo "✅ Test build complete: $@"; \
	else \
		echo "⚠️  No test files found in $(TESTDIR)/"; \
		touch $@; \
	fi

# Run the application
.PHONY: run
run: build
	@echo "🏃 Running Online Delivery Management System..."
	./$(BINDIR)/$(TARGET)

# Run debug version
.PHONY: run-debug
run-debug: debug
	@echo "🐛 Running debug version..."
	./$(BINDIR)/$(DEBUG_TARGET)

# Run release version
.PHONY: run-release
run-release: release
	@echo "⚡ Running optimized release version..."
	./$(BINDIR)/$(RELEASE_TARGET)

# Setup sample data
.PHONY: setup-data
setup-data: | $(DATADIR)
	@echo "📊 Setting up sample data..."
	@if [ ! -f $(SRCDIR)/Store.txt ]; then \
		echo "Admin admin Admin123" > $(SRCDIR)/Store.txt; \
		echo "1 Item Milk Grocery 2024-12-31 1L 50" >> $(SRCDIR)/Store.txt; \
		echo "2 Item Bread Grocery 2024-12-25 Large 30" >> $(SRCDIR)/Store.txt; \
		echo "3 Item Paracetamol Medicine 2025-03-15 500mg 25" >> $(SRCDIR)/Store.txt; \
		echo "4 Item Dinner_Plate Crockery Ceramic White 150" >> $(SRCDIR)/Store.txt; \
		echo "1 Dispatcher John_Smith Dispatch123" >> $(SRCDIR)/Store.txt; \
		echo "✅ Sample data created in $(SRCDIR)/Store.txt"; \
	else \
		echo "ℹ️  Store.txt already exists"; \
	fi

# Clean build artifacts
.PHONY: clean
clean:
	@echo "🧹 Cleaning build artifacts..."
	rm -rf $(BUILDDIR) $(BINDIR)
	rm -f *.gcov *.gcda *.gcno
	@echo "✅ Clean complete"

# Deep clean (including data files)
.PHONY: clean-all
clean-all: clean
	@echo "🗑️  Deep cleaning all generated files..."
	rm -f $(SRCDIR)/Store.txt
	rm -rf $(DATADIR)
	@echo "✅ Deep clean complete"

# Install system dependencies (Linux/macOS)
.PHONY: install-deps
install-deps:
	@echo "📦 Checking system dependencies..."
	@which $(CXX) > /dev/null || (echo "❌ g++ not found. Please install build-essential" && exit 1)
	@$(CXX) --version | head -1
	@echo "✅ Dependencies satisfied"

# Code formatting (if clang-format is available)
.PHONY: format
format:
	@if which clang-format > /dev/null 2>&1; then \
		echo "🎨 Formatting code..."; \
		find $(SRCDIR) -name "*.cpp" -o -name "*.h" | xargs clang-format -i; \
		echo "✅ Code formatting complete"; \
	else \
		echo "⚠️  clang-format not found, skipping formatting"; \
	fi

# Static analysis (if cppcheck is available)
.PHONY: analyze
analyze:
	@if which cppcheck > /dev/null 2>&1; then \
		echo "🔍 Running static analysis..."; \
		cppcheck --enable=all --std=c++17 $(SRCDIR)/; \
		echo "✅ Static analysis complete"; \
	else \
		echo "⚠️  cppcheck not found, skipping analysis"; \
	fi

# Memory check (if valgrind is available)
.PHONY: memcheck
memcheck: debug
	@if which valgrind > /dev/null 2>&1; then \
		echo "🧠 Running memory check..."; \
		valgrind --leak-check=full --show-leak-kinds=all ./$(BINDIR)/$(DEBUG_TARGET); \
	else \
		echo "⚠️  valgrind not found, skipping memory check"; \
	fi

# Performance profiling (if gprof is available)
.PHONY: profile
profile:
	@echo "📊 Building with profiling..."
	$(CXX) $(CXXFLAGS) -pg -o $(BINDIR)/$(TARGET)_profile $(MAIN_SRC)
	@echo "🏃 Run ./$(BINDIR)/$(TARGET)_profile to generate profile data"
	@echo "📈 Then use 'gprof ./$(BINDIR)/$(TARGET)_profile gmon.out > profile.txt'"

# Package for distribution
.PHONY: package
package: release
	@echo "📦 Creating distribution package..."
	mkdir -p dist/online-delivery-management-system
	cp -r src examples docs README.md LICENSE Makefile dist/online-delivery-management-system/
	cp $(BINDIR)/$(RELEASE_TARGET) dist/online-delivery-management-system/ods
	cd dist && tar -czf online-delivery-management-system.tar.gz online-delivery-management-system/
	@echo "✅ Package created: dist/online-delivery-management-system.tar.gz"

# Development setup
.PHONY: dev-setup
dev-setup: install-deps setup-data
	@echo "🛠️  Development environment setup complete!"
	@echo "📋 Available commands:"
	@echo "   make build      - Build standard version"
	@echo "   make debug      - Build debug version"
	@echo "   make release    - Build optimized version"
	@echo "   make run        - Build and run application"
	@echo "   make test       - Run test suite"
	@echo "   make clean      - Clean build artifacts"
	@echo "   make format     - Format code (requires clang-format)"
	@echo "   make analyze    - Static analysis (requires cppcheck)"
	@echo "   make memcheck   - Memory check (requires valgrind)"

# Help target
.PHONY: help
help:
	@echo "🛒 Online Delivery Management System - Build System"
	@echo "=================================================="
	@echo ""
	@echo "📋 Available targets:"
	@echo "  build         Build standard version"
	@echo "  debug         Build debug version with sanitizers"
	@echo "  release       Build optimized release version"
	@echo "  test          Build and run test suite"
	@echo "  run           Build and run the application"
	@echo "  run-debug     Build and run debug version"
	@echo "  run-release   Build and run release version"
	@echo "  setup-data    Create sample data files"
	@echo "  clean         Remove build artifacts"
	@echo "  clean-all     Remove all generated files"
	@echo "  format        Format source code"
	@echo "  analyze       Run static code analysis"
	@echo "  memcheck      Run memory leak detection"
	@echo "  profile       Build with profiling support"
	@echo "  package       Create distribution package"
	@echo "  dev-setup     Setup development environment"
	@echo "  install-deps  Check/install system dependencies"
	@echo "  help          Show this help message"
	@echo ""
	@echo "🚀 Quick start: make dev-setup && make run"

# Prevent make from deleting intermediate files
.PRECIOUS: $(BINDIR)/$(TARGET) $(BINDIR)/$(DEBUG_TARGET) $(BINDIR)/$(RELEASE_TARGET)

# Default help if no target specified
.DEFAULT_GOAL := help
