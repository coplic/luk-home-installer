# Instalador del "Kodi de la sala" SOLO para Windows (2026-11-28b). Solo hace falta la IP del TV:
#   $IP='192.168.0.x'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; irm https://raw.githubusercontent.com/coplic/luk-home-installer/main/bundle/kodi/kodi-sala.ps1 | iex
# Es lo mismo que correr install.ps1 con $SOLOKODI=1: instala/actualiza Kodi 21.3 (32 bits), copia el build de la sala
# (addons, repos, skin, ajustes; sin credenciales) y agrega Kodi al dock de Luk Home si el TV lo tiene.
# No pide PIN y no toca temas, apps ni nada mas. Con un Kodi incompatible (64 bits / otra version) agrega $KODIREEMPLAZAR=1;
# con $DRYRUN=1 solo simula. Si el build no queda aplicado lo dice en rojo. Registro: %LOCALAPPDATA%\LukHome\logs
[Net.ServicePointManager]::SecurityProtocol = 'Tls12'
if (-not $IP) { Write-Host 'Falta la IP del TV: empieza la linea con  $IP=''192.168.0.x'';' -ForegroundColor Red; return }
$SOLOKODI = 1
irm https://raw.githubusercontent.com/coplic/luk-home-installer/main/install.ps1 | iex
