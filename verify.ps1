$ErrorActionPreference = "SilentlyContinue"

Write-Host "============================================================"
Write-Host " INTEGRATION VERIFICATION"
Write-Host "============================================================"

# ── AUTH LOGIN ──────────────────────────────────────────────────────────
Write-Host "`n--- AUTH ---"
try {
    $login = Invoke-RestMethod -Method POST -Uri "http://localhost:3000/api/auth/login" `
        -ContentType "application/json" `
        -Body '{"email":"admin@medical.com","password":"Admin123!"}'
    $TOKEN = $login.data.token
    Write-Host "AUTH Login: OK [role=$($login.data.user.role)]"
} catch {
    Write-Host "AUTH Login: BROKEN [$_]"
    exit 1
}

$H = @{ Authorization = "Bearer $TOKEN" }

# ── SERVICES ───────────────────────────────────────────────────────────
Write-Host "`n--- SERVICES ---"

# Create
try {
    $body = '{"title":"IntegTest","description":"auto verify","category":"OTHER","price":50,"duration":30,"active":true}'
    $r = Invoke-RestMethod -Method POST -Uri "http://localhost:3000/api/services" -ContentType "application/json" -Headers $H -Body $body
    $svcId = $r.data.id
    Write-Host "SERVICES Create: OK [id=$svcId]"
} catch { Write-Host "SERVICES Create: BROKEN [$_]" }

# Read (dashboard — auth required)
try {
    $r = Invoke-RestMethod -Uri "http://localhost:3000/api/services?page=1&limit=5" -Headers $H
    Write-Host "SERVICES Read (dashboard): OK [total=$($r.pagination.total)]"
} catch { Write-Host "SERVICES Read: BROKEN [$_]" }

# Public (no auth — website)
try {
    $r = Invoke-RestMethod -Uri "http://localhost:3000/api/services/active"
    $cnt = if ($r -is [array]) { $r.Count } else { $r.data.Count }
    Write-Host "SERVICES Public /active (website): OK [count=$cnt]"
} catch { Write-Host "SERVICES Public: BROKEN [$_]" }

# Update
if ($svcId) {
    try {
        $r = Invoke-RestMethod -Method PUT -Uri "http://localhost:3000/api/services/$svcId" `
            -ContentType "application/json" -Headers $H -Body '{"title":"IntegTest UPDATED","active":true}'
        Write-Host "SERVICES Update: OK [title=$($r.data.title)]"
    } catch { Write-Host "SERVICES Update: BROKEN [$_]" }
} else { Write-Host "SERVICES Update: SKIPPED" }

# Delete
if ($svcId) {
    try {
        $r = Invoke-RestMethod -Method DELETE -Uri "http://localhost:3000/api/services/$svcId" -Headers $H
        Write-Host "SERVICES Delete: OK [success=$($r.success)]"
    } catch { Write-Host "SERVICES Delete: BROKEN [$_]" }
} else { Write-Host "SERVICES Delete: SKIPPED" }

# ── USERS ──────────────────────────────────────────────────────────────
Write-Host "`n--- USERS ---"

# Read
try {
    $r = Invoke-RestMethod -Uri "http://localhost:3000/api/users?page=1&limit=5" -Headers $H
    Write-Host "USERS Read (dashboard): OK [total=$($r.pagination.total)]"
} catch { Write-Host "USERS Read: BROKEN [$_]" }

# Create (via register)
try {
    $body = '{"email":"verifytest99@test.com","password":"Test123!","firstName":"Verify","lastName":"Test","phone":"+201666666601"}'
    $r = Invoke-RestMethod -Method POST -Uri "http://localhost:3000/api/auth/register" -ContentType "application/json" -Body $body
    $usrId = $r.data.user.id
    Write-Host "USERS Create (register): OK [id=$usrId]"
} catch { Write-Host "USERS Create: BROKEN [$_]" }

# Update
if ($usrId) {
    try {
        $r = Invoke-RestMethod -Method PUT -Uri "http://localhost:3000/api/users/$usrId" `
            -ContentType "application/json" -Headers $H -Body '{"firstName":"VerifyUpdated"}'
        Write-Host "USERS Update: OK [firstName=$($r.data.firstName)]"
    } catch { Write-Host "USERS Update: BROKEN [$_]" }
} else { Write-Host "USERS Update: SKIPPED" }

# Delete
if ($usrId) {
    try {
        $r = Invoke-RestMethod -Method DELETE -Uri "http://localhost:3000/api/users/$usrId" -Headers $H
        Write-Host "USERS Delete: OK [success=$($r.success)]"
    } catch { Write-Host "USERS Delete: BROKEN [$_]" }
} else { Write-Host "USERS Delete: SKIPPED" }

# ── APPOINTMENTS ───────────────────────────────────────────────────────
Write-Host "`n--- APPOINTMENTS ---"

# Read
try {
    $r = Invoke-RestMethod -Uri "http://localhost:3000/api/appointments?page=1&limit=5" -Headers $H
    Write-Host "APPOINTMENTS Read (dashboard): OK [total=$($r.pagination.total)]"
    $apptId = if ($r.data.Count -gt 0) { $r.data[0].id } else { $null }
} catch { Write-Host "APPOINTMENTS Read: BROKEN [$_]" }

# Update status
if ($apptId) {
    try {
        $r = Invoke-RestMethod -Method PUT -Uri "http://localhost:3000/api/appointments/$apptId" `
            -ContentType "application/json" -Headers $H -Body '{"status":"CONFIRMED"}'
        Write-Host "APPOINTMENTS Update status: OK [status=$($r.data.status)]"
    } catch { Write-Host "APPOINTMENTS Update: BROKEN [$_]" }
} else { Write-Host "APPOINTMENTS Update: SKIPPED [no records in DB]" }

# Statistics
try {
    $r = Invoke-RestMethod -Uri "http://localhost:3000/api/appointments/statistics" -Headers $H
    $dataStr = ($r.data | ConvertTo-Json -Compress)
    Write-Host "APPOINTMENTS Statistics: OK [data=$dataStr]"
} catch { Write-Host "APPOINTMENTS Statistics: BROKEN [$_]" }

# Upcoming (website + dashboard)
try {
    $r = Invoke-RestMethod -Uri "http://localhost:3000/api/appointments/upcoming" -Headers $H
    $cnt = if ($r -is [array]) { $r.Count } else { $r.data.Count }
    Write-Host "APPOINTMENTS Upcoming: OK [count=$cnt]"
} catch { Write-Host "APPOINTMENTS Upcoming: BROKEN [$_]" }

# ── CONTACT FORMS ─────────────────────────────────────────────────────
Write-Host "`n--- CONTACT FORMS ---"

# Public submit (website)
try {
    $body = '{"fullName":"IntegTest","phone":"+201555555501","complaint":"Integration verification test run","hadSurgery":"No"}'
    $r = Invoke-RestMethod -Method POST -Uri "http://localhost:3000/api/contact/submit" -ContentType "application/json" -Body $body
    $contactId = $r.data.id
    Write-Host "CONTACT Submit (public website): OK [id=$contactId]"
} catch { Write-Host "CONTACT Submit: BROKEN [$_]" }

# Read (dashboard)
try {
    $r = Invoke-RestMethod -Uri "http://localhost:3000/api/contact?page=1&limit=5" -Headers $H
    Write-Host "CONTACT Read (dashboard): OK [total=$($r.pagination.total)]"
} catch { Write-Host "CONTACT Read: BROKEN [$_]" }

# Update status (dashboard)
if ($contactId) {
    try {
        $r = Invoke-RestMethod -Method PUT -Uri "http://localhost:3000/api/contact/$contactId" `
            -ContentType "application/json" -Headers $H -Body '{"status":"CONTACTED"}'
        Write-Host "CONTACT Update status: OK [status=$($r.data.status)]"
    } catch { Write-Host "CONTACT Update: BROKEN [$_]" }
} else { Write-Host "CONTACT Update: SKIPPED" }

# Statistics
try {
    $r = Invoke-RestMethod -Uri "http://localhost:3000/api/contact/statistics" -Headers $H
    Write-Host "CONTACT Statistics: OK [data=$($r.data | ConvertTo-Json -Compress)]"
} catch { Write-Host "CONTACT Statistics: BROKEN [$_]" }

# ── AUTH / SETTINGS ────────────────────────────────────────────────────
Write-Host "`n--- AUTH / SETTINGS ---"

# Change-password endpoint
try {
    Invoke-RestMethod -Method POST -Uri "http://localhost:3000/api/auth/change-password" `
        -ContentType "application/json" -Headers $H `
        -Body '{"oldPassword":"WRONG","newPassword":"New123!"}'
    Write-Host "AUTH Change-password: BROKEN [should have returned 401]"
} catch {
    $code = $_.Exception.Response.StatusCode.value__
    if ($code -eq 401) {
        Write-Host "AUTH Change-password route: OK [endpoint exists, returns 401 on wrong pw]"
    } else {
        Write-Host "AUTH Change-password: BROKEN [unexpected status $code]"
    }
}

# ── CORS ───────────────────────────────────────────────────────────────
Write-Host "`n--- CORS ---"
try {
    $r = Invoke-WebRequest -Method OPTIONS -Uri "http://localhost:3000/api/services" `
        -Headers @{ Origin="http://localhost:5174"; "Access-Control-Request-Method"="GET" }
    $origin = $r.Headers["Access-Control-Allow-Origin"]
    Write-Host "CORS preflight: OK [Allow-Origin=$origin]"
} catch { Write-Host "CORS: BROKEN [$_]" }

Write-Host "`n============================================================"
Write-Host " VERIFICATION COMPLETE"
Write-Host "============================================================"
