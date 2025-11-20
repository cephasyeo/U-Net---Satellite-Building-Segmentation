# Setup script for Windows PowerShell
# This script activates the virtual environment and sets up the project

Write-Host "Setting up U-Net Satellite Building Segmentation project..." -ForegroundColor Green

# Check if venv exists
if (-Not (Test-Path "venv")) {
    Write-Host "Creating virtual environment with Python 3.12..." -ForegroundColor Yellow
    py -3.12 -m venv venv
}

# Activate virtual environment
Write-Host "Activating virtual environment..." -ForegroundColor Yellow
& .\venv\Scripts\Activate.ps1

# Check if packages are installed
Write-Host "Checking dependencies..." -ForegroundColor Yellow
$packagesInstalled = python -c "import jupyter, torch, numpy, matplotlib" 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "Installing dependencies..." -ForegroundColor Yellow
    pip install --upgrade pip
    pip install -r requirements.txt
    
    Write-Host "Registering Jupyter kernel..." -ForegroundColor Yellow
    python -m ipykernel install --user --name=unet-segmentation --display-name "Python (U-Net Segmentation)"
} else {
    Write-Host "Dependencies already installed!" -ForegroundColor Green
}

Write-Host "`nSetup complete! You can now:" -ForegroundColor Green
Write-Host "  1. Activate the environment: .\venv\Scripts\Activate.ps1" -ForegroundColor Cyan
Write-Host "  2. Launch Jupyter: jupyter notebook" -ForegroundColor Cyan
Write-Host "  3. Select the 'Python (U-Net Segmentation)' kernel in your notebooks" -ForegroundColor Cyan

