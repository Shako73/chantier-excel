# Retire le complément « Mode chantier ».
Remove-ItemProperty -Path "HKCU:\Software\Microsoft\Office\16.0\WEF\Developer" -Name "2083a0e1-26b4-47d6-9b94-2aa463c4d1ab" -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force "$env:LOCALAPPDATA\ModeChantier" -ErrorAction SilentlyContinue
Write-Host "Mode chantier retiré. Fermez complètement Excel puis rouvrez-le."
