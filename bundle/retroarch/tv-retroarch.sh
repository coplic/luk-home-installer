#!/system/bin/sh
# Compatibilidad: el paso de videojuegos ahora usa tv-games.sh (RetroArch + PPSSPP + Daijishō).
D=/data/local/tmp/lukra
[ -f "$D/tv-games.sh" ] || D=/data/local/tmp/lukgames
exec sh "$D/tv-games.sh" "$@"
