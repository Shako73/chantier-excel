# Installe le complément « Mode chantier » pour Excel (utilisateur courant uniquement).
# Télécharge manifest.xml et indique son emplacement à Office (clé « Developer » de WEF).
$dossier = "$env:LOCALAPPDATA\ModeChantier"
$cle = "HKCU:\Software\Microsoft\Office\16.0\WEF\Developer"
New-Item -ItemType Directory -Force -Path $dossier | Out-Null
Invoke-WebRequest "https://raw.githubusercontent.com/Shako73/chantier-excel/main/manifest.xml" -OutFile "$dossier\manifest.xml" -UseBasicParsing
if (-not (Test-Path $cle)) { New-Item -Path $cle -Force | Out-Null }
New-ItemProperty -Path $cle -Name "2083a0e1-26b4-47d6-9b94-2aa463c4d1ab" -Value "$dossier\manifest.xml" -PropertyType String -Force | Out-Null
Write-Host "Mode chantier installé. Fermez complètement Excel puis rouvrez-le."
