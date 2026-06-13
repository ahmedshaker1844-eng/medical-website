@echo off
setlocal enabledelayedexpansion

echo ============================================================
echo  INTEGRATION VERIFICATION v2
echo ============================================================

REM Hardcode the known working token approach — use curl directly with known creds
REM First get a fresh token via powershell (avoids CMD quoting issues)
powershell -Command "$r = Invoke-RestMethod -Method POST -Uri 'http://localhost:3000/api/auth/login' -ContentType 'application/json' -Body '{\"email\":\"admin@medical.com\",\"password\":\"Admin123!\"}'; $r.data.token | Out-File -Encoding ascii -NoNewline verify_tok.txt" 2>nul
set /p TOKEN=<verify_tok.txt
del verify_tok.txt 2>nul

if "%TOKEN%"=="" (
  echo AUTH Login: BROKEN - no token received
  goto :END
)
echo AUTH Login: OK

REM === SERVICES ===
echo.
echo --- SERVICES ---

echo [CREATE] POST /api/services
powershell -Command "$r = Invoke-RestMethod -Method POST -Uri 'http://localhost:3000/api/services' -ContentType 'application/json' -Headers @{Authorization='Bearer %TOKEN%'} -Body '{\"title\":\"Test Svc\",\"description\":\"integration check\",\"category\":\"OTHER\",\"price\":50,\"duration\":30,\"active\":true}'; $r.data.id | Out-File -Encoding ascii -NoNewline verify_svcid.txt" 2>nul
set /p SVC_ID=<verify_svcid.txt
del verify_svcid.txt 2>nul
if "%SVC_ID%"=="" (echo SERVICES Create: BROKEN) else (echo SERVICES Create: OK [id=%SVC_ID%])

echo [READ] GET /api/services
powershell -Command "$r = Invoke-RestMethod -Uri 'http://localhost:3000/api/services?page=1&limit=5' -Headers @{Authorization='Bearer %TOKEN%'}; Write-Host ('SERVICES Read: OK [total='+$r.pagination.total+']')"

echo [PUBLIC] GET /api/services/active
powershell -Command "$r = Invoke-RestMethod -Uri 'http://localhost:3000/api/services/active'; $arr = if ($r -is [array]) {$r} else {$r.data}; Write-Host ('SERVICES Public: OK [count='+$arr.Count+']')"

echo [UPDATE] PUT /api/services/{id}
if not "%SVC_ID%"=="" (
  powershell -Command "$r = Invoke-RestMethod -Method PUT -Uri 'http://localhost:3000/api/services/%SVC_ID%' -ContentType 'application/json' -Headers @{Authorization='Bearer %TOKEN%'} -Body '{\"title\":\"Test Svc UPDATED\"}'; Write-Host ('SERVICES Update: OK [title='+$r.data.title+']')"
) else (echo SERVICES Update: SKIPPED)

echo [DELETE] DELETE /api/services/{id}
if not "%SVC_ID%"=="" (
  powershell -Command "$r = Invoke-RestMethod -Method DELETE -Uri 'http://localhost:3000/api/services/%SVC_ID%' -Headers @{Authorization='Bearer %TOKEN%'}; Write-Host ('SERVICES Delete: OK [success='+$r.success+']')"
) else (echo SERVICES Delete: SKIPPED)

REM === USERS ===
echo.
echo --- USERS ---

echo [READ] GET /api/users
powershell -Command "$r = Invoke-RestMethod -Uri 'http://localhost:3000/api/users?page=1&limit=5' -Headers @{Authorization='Bearer %TOKEN%'}; Write-Host ('USERS Read: OK [total='+$r.pagination.total+']')"

echo [CREATE] POST /api/auth/register
powershell -Command "$r = Invoke-RestMethod -Method POST -Uri 'http://localhost:3000/api/auth/register' -ContentType 'application/json' -Body '{\"email\":\"verifytest88@test.com\",\"password\":\"Test123!\",\"firstName\":\"Verify\",\"lastName\":\"Test\",\"phone\":\"+201888888801\"}'; $r.data.user.id | Out-File -Encoding ascii -NoNewline verify_usrid.txt" 2>nul
set /p USR_ID=<verify_usrid.txt
del verify_usrid.txt 2>nul
if "%USR_ID%"=="" (echo USERS Create: BROKEN) else (echo USERS Create: OK [id=%USR_ID%])

echo [UPDATE] PUT /api/users/{id}
if not "%USR_ID%"=="" (
  powershell -Command "$r = Invoke-RestMethod -Method PUT -Uri 'http://localhost:3000/api/users/%USR_ID%' -ContentType 'application/json' -Headers @{Authorization='Bearer %TOKEN%'} -Body '{\"firstName\":\"VerifyUpdated\"}'; Write-Host ('USERS Update: OK [name='+$r.data.firstName+']')"
) else (echo USERS Update: SKIPPED)

echo [DELETE] DELETE /api/users/{id}
if not "%USR_ID%"=="" (
  powershell -Command "$r = Invoke-RestMethod -Method DELETE -Uri 'http://localhost:3000/api/users/%USR_ID%' -Headers @{Authorization='Bearer %TOKEN%'}; Write-Host ('USERS Delete: OK [success='+$r.success+']')"
) else (echo USERS Delete: SKIPPED)

REM === APPOINTMENTS ===
echo.
echo --- APPOINTMENTS ---

echo [READ] GET /api/appointments
powershell -Command "$r = Invoke-RestMethod -Uri 'http://localhost:3000/api/appointments?page=1&limit=5' -Headers @{Authorization='Bearer %TOKEN%'}; Write-Host ('APPOINTMENTS Read: OK [total='+$r.pagination.total+']'); if ($r.data.Count -gt 0) { $r.data[0].id | Out-File -Encoding ascii -NoNewline verify_apptid.txt }"
set /p APPT_ID=<verify_apptid.txt 2>nul
del verify_apptid.txt 2>nul

echo [UPDATE STATUS] PUT /api/appointments/{id}
if not "%APPT_ID%"=="" (
  powershell -Command "$r = Invoke-RestMethod -Method PUT -Uri 'http://localhost:3000/api/appointments/%APPT_ID%' -ContentType 'application/json' -Headers @{Authorization='Bearer %TOKEN%'} -Body '{\"status\":\"CONFIRMED\"}'; Write-Host ('APPOINTMENTS Update: OK [status='+$r.data.status+']')"
) else (echo APPOINTMENTS Update: SKIPPED [no appointments in DB])

echo [STATS] GET /api/appointments/statistics
powershell -Command "$r = Invoke-RestMethod -Uri 'http://localhost:3000/api/appointments/statistics' -Headers @{Authorization='Bearer %TOKEN%'}; Write-Host ('APPOINTMENTS Stats: OK [data='+($r.data|ConvertTo-Json -Compress)+']')"

echo [UPCOMING] GET /api/appointments/upcoming
powershell -Command "$r = Invoke-RestMethod -Uri 'http://localhost:3000/api/appointments/upcoming' -Headers @{Authorization='Bearer %TOKEN%'}; $arr = if ($r -is [array]) {$r} else {$r.data}; Write-Host ('APPOINTMENTS Upcoming: OK [count='+$arr.Count+']')"

REM === CONTACT FORMS ===
echo.
echo --- CONTACT FORMS ---

echo [PUBLIC SUBMIT] POST /api/contact/submit
powershell -Command "$r = Invoke-RestMethod -Method POST -Uri 'http://localhost:3000/api/contact/submit' -ContentType 'application/json' -Body '{\"fullName\":\"Integ Test\",\"phone\":\"+201777777701\",\"complaint\":\"Integration verification test\",\"hadSurgery\":\"No\"}'; Write-Host ('CONTACT Submit: OK [id='+$r.data.id+']'); $r.data.id | Out-File -Encoding ascii -NoNewline verify_contid.txt"
set /p CONTACT_ID=<verify_contid.txt 2>nul
del verify_contid.txt 2>nul

echo [READ] GET /api/contact
powershell -Command "$r = Invoke-RestMethod -Uri 'http://localhost:3000/api/contact?page=1&limit=5' -Headers @{Authorization='Bearer %TOKEN%'}; Write-Host ('CONTACT Read: OK [total='+$r.pagination.total+']')"

echo [UPDATE STATUS] PUT /api/contact/{id}
if not "%CONTACT_ID%"=="" (
  powershell -Command "$r = Invoke-RestMethod -Method PUT -Uri 'http://localhost:3000/api/contact/%CONTACT_ID%' -ContentType 'application/json' -Headers @{Authorization='Bearer %TOKEN%'} -Body '{\"status\":\"CONTACTED\"}'; Write-Host ('CONTACT Update: OK [status='+$r.data.status+']')"
) else (echo CONTACT Update: SKIPPED)

echo [STATS] GET /api/contact/statistics
powershell -Command "$r = Invoke-RestMethod -Uri 'http://localhost:3000/api/contact/statistics' -Headers @{Authorization='Bearer %TOKEN%'}; Write-Host ('CONTACT Stats: OK [data='+($r.data|ConvertTo-Json -Compress)+']')"

REM === AUTH / SETTINGS ===
echo.
echo --- AUTH / SETTINGS ---

echo [CHANGE-PASSWORD] POST /api/auth/change-password
powershell -Command "try { Invoke-RestMethod -Method POST -Uri 'http://localhost:3000/api/auth/change-password' -ContentType 'application/json' -Headers @{Authorization='Bearer %TOKEN%'} -Body '{\"oldPassword\":\"WRONG_PW\",\"newPassword\":\"NewPass123!\"}' } catch { if ($_.Exception.Response.StatusCode.value__ -eq 401) { Write-Host 'AUTH Change-password: OK [route exists, 401 on wrong pw]' } else { Write-Host ('AUTH Change-password: ERROR '+$_.Exception.Response.StatusCode.value__) } }"

REM === CORS ===
echo.
echo --- CORS ---
echo [PREFLIGHT] OPTIONS /api/services from frontend origin
powershell -Command "$r = Invoke-WebRequest -Method OPTIONS -Uri 'http://localhost:3000/api/services' -Headers @{Origin='http://localhost:5174';'Access-Control-Request-Method'='GET'}; if ($r.Headers['Access-Control-Allow-Origin']) { Write-Host ('CORS: OK [Allow-Origin='+$r.Headers['Access-Control-Allow-Origin']+']') } else { Write-Host 'CORS: BROKEN' }"

:END
echo.
echo ============================================================
echo  VERIFICATION COMPLETE
echo ============================================================
del verify_svcid.txt verify_usrid.txt verify_apptid.txt verify_contid.txt 2>nul
