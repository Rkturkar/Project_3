#!/bin/bash

# Correlation Analysis Project - Automated Setup Script
# This script sets up the complete environment for the project

echo "=================================================="
echo "  Correlation Analysis Project - Setup Script"
echo "  SyntecxHub | February 2026"
echo "=================================================="
echo ""

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Function to print colored output
print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_info() {
    echo -e "${BLUE}ℹ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

# Check Python installation
print_info "Checking Python installation..."
if command -v python3 &> /dev/null; then
    PYTHON_VERSION=$(python3 --version)
    print_success "Python found: $PYTHON_VERSION"
    PYTHON_CMD="python3"
elif command -v python &> /dev/null; then
    PYTHON_VERSION=$(python --version)
    print_success "Python found: $PYTHON_VERSION"
    PYTHON_CMD="python"
else
    print_error "Python not found! Please install Python 3.8 or higher."
    exit 1
fi

# Check pip installation
print_info "Checking pip installation..."
if command -v pip3 &> /dev/null; then
    PIP_CMD="pip3"
    print_success "pip3 found"
elif command -v pip &> /dev/null; then
    PIP_CMD="pip"
    print_success "pip found"
else
    print_error "pip not found! Please install pip."
    exit 1
fi

# Create virtual environment
print_info "Creating virtual environment..."
if [ -d "venv" ]; then
    print_info "Virtual environment already exists. Skipping creation."
else
    $PYTHON_CMD -m venv venv
    if [ $? -eq 0 ]; then
        print_success "Virtual environment created successfully"
    else
        print_error "Failed to create virtual environment"
        exit 1
    fi
fi

# Activate virtual environment
print_info "Activating virtual environment..."
if [[ "$OSTYPE" == "msys" ]] || [[ "$OSTYPE" == "win32" ]]; then
    # Windows
    source venv/Scripts/activate
else
    # macOS/Linux
    source venv/bin/activate
fi

if [ $? -eq 0 ]; then
    print_success "Virtual environment activated"
else
    print_error "Failed to activate virtual environment"
    exit 1
fi

# Upgrade pip
print_info "Upgrading pip..."
$PIP_CMD install --upgrade pip > /dev/null 2>&1
print_success "pip upgraded"

# Install requirements
print_info "Installing required packages..."
echo ""
$PIP_CMD install -r requirements.txt

if [ $? -eq 0 ]; then
    print_success "All packages installed successfully"
else
    print_error "Failed to install some packages"
    exit 1
fi

# Create necessary directories
print_info "Creating project directories..."
mkdir -p data/raw
mkdir -p data/processed
mkdir -p outputs
mkdir -p outputs/figures
mkdir -p docs

print_success "Project directories created"

# Verify installation
echo ""
print_info "Verifying installation..."
$PYTHON_CMD << EOF
import sys
try:
    import pandas
    import numpy
    import matplotlib
    import seaborn
    import scipy
    import jupyter
    print("✓ All core packages imported successfully")
    sys.exit(0)
except ImportError as e:
    print(f"✗ Import error: {e}")
    sys.exit(1)
EOF

if [ $? -eq 0 ]; then
    print_success "Installation verification passed"
else
    print_error "Installation verification failed"
    exit 1
fi

# Print success message and next steps
echo ""
echo "=================================================="
echo -e "${GREEN}Setup completed successfully!${NC}"
echo "=================================================="
echo ""
echo "📋 Next Steps:"
echo ""
echo "1. Activate virtual environment (if not already active):"
if [[ "$OSTYPE" == "msys" ]] || [[ "$OSTYPE" == "win32" ]]; then
    echo "   source venv/Scripts/activate"
else
    echo "   source venv/bin/activate"
fi
echo ""
echo "2. Start Jupyter Notebook:"
echo "   jupyter notebook"
echo ""
echo "3. Open correlation_analysis.ipynb and start analyzing!"
echo ""
echo "4. For quick start guide:"
echo "   cat QUICKSTART.md"
echo ""
echo "📚 Documentation:"
echo "   • README.md - Complete project documentation"
echo "   • QUICKSTART.md - 5-minute getting started guide"
echo "   • PROJECT_EXPLANATION.md - Detailed explanations"
echo "   • FILE_STRUCTURE.md - Project organization guide"
echo ""
echo "🎯 Sample data included: data/raw/sample_business_data.csv"
echo ""
echo "=================================================="
echo "Happy Analyzing! 🚀"
echo "=================================================="
