@echo off
setlocal
set "BACKUP_DIR=D:\DatabaseBackups"
set "DB_HOST=192.168.1.100"
set "DB_PORT=3306"
set "DB_USER=root"
set "DUMP_EXE=C:\Program Files\MariaDB 11.0\bin\mariadb-dump.exe"
if not exist "%BACKUP_DIR%" mkdir "%BACKUP_DIR%"
for /f %%i in ('powershell -NoProfile -Command "Get-Date -Format yyyy-MM-dd_HH-mm-ss"') do set "DATETIME=%%i"
for %%D in (uygulama_db muhasebe_db crm_db) do (
    echo %%D yedekleniyor...
    "%DUMP_EXE%" -h "%DB_HOST%" -P %DB_PORT% -u "%DB_USER%" -p --single-transaction --routines --triggers --events --databases %%D -r "%BACKUP_DIR%\%%D_%DATETIME%.sql"
    if errorlevel 1 echo %%D yedeklenemedi!
)
echo Islem tamamlandi.
pause