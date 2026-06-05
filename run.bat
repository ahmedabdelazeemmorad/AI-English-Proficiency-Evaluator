@echo off
setlocal
cd /d "%~dp0"

if not exist ".env" (
  copy ".env.example" ".env" >nul
)

if not exist ".venv\Scripts\python.exe" (
  py -3.11 -m venv .venv
  if errorlevel 1 py -3 -m venv .venv
)

call ".venv\Scripts\activate.bat"
python -m pip install --upgrade pip
python -m pip install -r requirements.txt

if not exist "data" mkdir data
if not exist "data\uploads" mkdir data\uploads
if not exist "data\reports" mkdir data\reports

start "AI English Screening API" cmd /k "cd /d %~dp0 && call .venv\Scripts\activate.bat && uvicorn app.backend.main:app --host 127.0.0.1 --port 8000 --reload"
timeout /t 4 /nobreak >nul
start "AI English Screening Dashboard" cmd /k "cd /d %~dp0 && call .venv\Scripts\activate.bat && set API_URL=http://127.0.0.1:8000&& streamlit run app/frontend/streamlit_app.py --server.address 127.0.0.1 --server.port 8501"

echo.
echo AI English Screening Platform is starting.
echo API:       http://127.0.0.1:8000/docs
echo Dashboard: http://127.0.0.1:8501
echo.
pause

