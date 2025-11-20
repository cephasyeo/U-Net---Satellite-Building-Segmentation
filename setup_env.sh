#!/bin/bash
# Setup script for Linux/Mac
# This script activates the virtual environment and sets up the project

echo "Setting up U-Net Satellite Building Segmentation project..."

# Check if venv exists
if [ ! -d "venv" ]; then
    echo "Creating virtual environment with Python 3.12..."
    python3.12 -m venv venv
fi

# Activate virtual environment
echo "Activating virtual environment..."
source venv/bin/activate

# Check if packages are installed
echo "Checking dependencies..."
python -c "import jupyter, torch, numpy, matplotlib" 2>/dev/null
if [ $? -ne 0 ]; then
    echo "Installing dependencies..."
    pip install --upgrade pip
    pip install -r requirements.txt
    
    echo "Registering Jupyter kernel..."
    python -m ipykernel install --user --name=unet-segmentation --display-name "Python (U-Net Segmentation)"
else
    echo "Dependencies already installed!"
fi

echo ""
echo "Setup complete! You can now:"
echo "  1. Activate the environment: source venv/bin/activate"
echo "  2. Launch Jupyter: jupyter notebook"
echo "  3. Select the 'Python (U-Net Segmentation)' kernel in your notebooks"

