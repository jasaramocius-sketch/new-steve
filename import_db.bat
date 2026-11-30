@echo off
echo Starting import of new_steve.sql into database new_steve...
"C:\wamp64\bin\mysql\mysql8.4.7\bin\mysql.exe" -u root --max_allowed_packet=512M new_steve < "C:\wamp64\www\new-steve\new_steve.sql"
if %ERRORLEVEL% == 0 (
    echo Import completed successfully!
) else (
    echo Import failed with error code %ERRORLEVEL%
)
