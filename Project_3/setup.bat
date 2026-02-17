@echo off
REM Correlation Analysis Project - Windows Setup Script
REM SyntecxHub | February 2026

echo ==================================================
echo   Correlation Analysis Project - Setup Script
echo   SyntecxHub ^| February 2026
echo ==================================================
echo.

REM Check Python installation
echo Checking Python installation...
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Python not found! Please install Python 3.8 or higher.
    pause
    exit /b 1
)

for /f "tokens=*" %%i in ('python --version') do set PYTHON_VERSION=%%i
echo [SUCCESS] Python found: %PYTHON_VERSION%

REM Check pip installation
echo Checking pip installation...
pip --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] pip not found! Please install pip.
    pause
    exit /b 1
)
echo [SUCCESS] pip found

REM Create virtual environment
echo Creating virtual environment...
if exist "venv" (
    echo [INFO] Virtual environment already exists. Skipping creation.
) else (
    python -m venv venv
    if %errorlevel% neq 0 (
        echo [ERROR] Failed to create virtual environment
        pause
        exit /b 1
    )
    echo [SUCCESS] Virtual environment created successfully
)

REM Activate virtual environment
echo Activating virtual environment...
call venv\Scripts\activate.bat
if %errorlevel% neq 0 (
    echo [ERROR] Failed to activate virtual environment
    pause
    exit /b 1
)
echo [SUCCESS] Virtual environment activated

REM Upgrade pip
echo Upgrading pip...
python -m pip install --upgrade pip >nul 2>&1
echo [SUCCESS] pip upgraded

REM Install requirements
echo Installing required packages...
echo.
pip install -r requirements.txt
if %errorlevel% neq 0 (
    echo [ERROR] Failed to install some packages
    pause
    exit /b 1
)
echo [SUCCESS] All packages installed successfully

REM Create necessary directories
echo Creating project directories...
if not exist "data\raw" mkdir data\raw
if not exist "data\processed" mkdir data\processed
if not exist "outputs" mkdir outputs
if not exist "outputs\figures" mkdir outputs\figures
if not exist "docs" mkdir docs
echo [SUCCESS] Project directories created

REM Verify installation
echo.
echo Verifying installation...
python -c "import pandas, numpy, matplotlib, seaborn, scipy, jupyter; print('[SUCCESS] All core packages imported successfully')"
if %errorlevel% neq 0 (
    echo [ERROR] Installation verification failed
    pause
    exit /b 1
)

REM Print success message
echo.
echo ==================================================
echo Setup completed successfully!
echo ==================================================
echo.
echo Next Steps:
echo.
echo 1. Activate virtual environment (if not already active):
echo    venv\Scripts\activate
echo.
echo 2. Start Jupyter Notebook:
echo    jupyter notebook
echo.
echo 3. Open correlation_analysis.ipynb and start analyzing!
echo.
echo 4. For quick start guide:
echo    type QUICKSTART.md
echo.
echo Documentation:
echo    - README.md - Complete project documentation
echo    - QUICKSTART.md - 5-minute getting started guide
echo    - PROJECT_EXPLANATION.md - Detailed explanations
echo    - FILE_STRUCTURE.md - Project organization guide
echo.
echo Sample data included: data\raw\sample_business_data.csv
echo.
echo ==================================================
echo Happy Analyzing!
echo ==================================================
echo.
pause
