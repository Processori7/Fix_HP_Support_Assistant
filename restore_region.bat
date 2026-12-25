@echo off
setlocal

rem Restore Windows Home Location to Russia (GeoId 203) or a custom GeoId passed as %1
set "GEOID=%~1"
if "%GEOID%"=="" set "GEOID=203"

echo [HPSA] Closing HP Support Assistant...
powershell -NoProfile -Command "Get-Process WWAHost -ErrorAction SilentlyContinue | Stop-Process -Force"

echo [HPSA] Restoring Windows Home Location to GeoId %GEOID%...
powershell -NoProfile -Command "Set-WinHomeLocation -GeoId %GEOID%"

timeout /t 1 /nobreak >nul

echo [HPSA] Starting HP Support Assistant...
powershell -NoProfile -Command "$app = Get-StartApps | Where-Object { $_.AppID -like 'AD2F1837.HPSupportAssistant*' } | Select-Object -First 1; if ($app) { Start-Process explorer.exe ('shell:AppsFolder\' + $app.AppID) } else { Start-Process explorer.exe 'shell:AppsFolder\AD2F1837.HPSupportAssistant_v10z8vjag6ke6!AD2F1837.HPSupportAssistant' }"

endlocal
