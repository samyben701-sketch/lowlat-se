@echo off
setlocal
cd /d C:\Users\Khalida\Documents\lowlat-se
set LOG=%CD%\setup_log.txt
set PYTHONIOENCODING=utf-8
echo === Setup lowlat-se === > "%LOG%"
set BASEPY=C:\Users\Khalida\anaconda3\python.exe
"%BASEPY%" --version >> "%LOG%" 2>&1

echo [1/5] Creation de l environnement .venv...
echo [1/5] venv >> "%LOG%"
"%BASEPY%" -m venv .venv >> "%LOG%" 2>&1
set PY=%CD%\.venv\Scripts\python.exe
"%PY%" -m pip install --upgrade pip >> "%LOG%" 2>&1

echo [2/5] Installation de PyTorch CPU (quelques minutes)...
echo [2/5] torch >> "%LOG%"
"%PY%" -m pip install torch --index-url https://download.pytorch.org/whl/cpu >> "%LOG%" 2>&1

echo [3/5] Installation des autres librairies...
echo [3/5] libs >> "%LOG%"
"%PY%" -m pip install numpy scipy matplotlib pytest ipykernel >> "%LOG%" 2>&1
"%PY%" -m pip install -e . >> "%LOG%" 2>&1

echo [4/5] Tests...
echo [4/5] tests >> "%LOG%"
"%PY%" -m pytest -q >> "%LOG%" 2>&1

echo [5/5] Git...
echo [5/5] git >> "%LOG%"
where git >> "%LOG%" 2>&1
if errorlevel 1 (
  echo GIT_ABSENT >> "%LOG%"
) else (
  git --version >> "%LOG%" 2>&1
  git config --global user.name >> "%LOG%" 2>&1
  git config --global user.email >> "%LOG%" 2>&1
  git init >> "%LOG%" 2>&1
  git checkout -b main >> "%LOG%" 2>&1
  git add . >> "%LOG%" 2>&1
  git commit -m "Initial project skeleton" >> "%LOG%" 2>&1
)

echo FIN >> "%LOG%"
echo Termine. Tu peux fermer cette fenetre.
pause
