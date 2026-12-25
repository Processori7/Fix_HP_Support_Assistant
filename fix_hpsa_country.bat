@echo off
setlocal

echo [HPSA] Closing HP Support Assistant...
powershell -NoProfile -Command "Get-Process WWAHost -ErrorAction SilentlyContinue | Stop-Process -Force"

echo [HPSA] Setting Windows Home Location to Kazakhstan (GeoId 137 = KZ)...
powershell -NoProfile -Command "Set-WinHomeLocation -GeoId 137; Set-ItemProperty -Path 'HKCU:\Control Panel\International\Geo' -Name 'Name' -Value 'KZ' -ErrorAction SilentlyContinue"

timeout /t 1 /nobreak >nul

echo [HPSA] Starting HP Support Assistant...
powershell -NoProfile -Command "$app = Get-StartApps | Where-Object { $_.AppID -like 'AD2F1837.HPSupportAssistant*' } | Select-Object -First 1; if ($app) { Start-Process explorer.exe ('shell:AppsFolder\' + $app.AppID) } else { Start-Process explorer.exe 'shell:AppsFolder\AD2F1837.HPSupportAssistant_v10z8vjag6ke6!AD2F1837.HPSupportAssistant' }"

endlocal
