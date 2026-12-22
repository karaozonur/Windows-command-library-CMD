@echo off
setlocal
set "BACKUP_DIR=D:\DatabaseBackups"
set "DB_HOST=192.168.1.100"
set "DB_PORT=3306"
set "DB_USER=root"
set "DB_NAME=uygulama_db"
set "DUMP_EXE=C:\Program Files\MariaDB 11.0\bin\mariadb-dump.exe"
if not exist "%BACKUP_DIR%" mkdir "%BACKUP_DIR%"
for /f %%i in ('powershell -NoProfile -Command "Get-Date -Format yyyy-MM-dd_HH-mm-ss"') do set "DATETIME=%%i"
echo Veritabani yedekleme baslatiliyor...
"%DUMP_EXE%" -h "%DB_HOST%" -P %DB_PORT% -u "%DB_USER%" -p --single-transaction --routines --triggers --events --databases "%DB_NAME%" -r "%BACKUP_DIR%\backup_%DATETIME%.sql"
if errorlevel 1 (
    echo Yedekleme basarisiz!
    exit /b 1
)
echo Yedekleme basariyla tamamlandi.
echo Dosya: %BACKUP_DIR%\backup_%DATETIME%.sql
pause