#!/usr/bin/env bash
cd "$(dirname "$(readlink -f "$0")")"

echo "=========================================="
echo "  LANZADOR GDEVELOP - SINCRONIZACION"
echo "=========================================="

# 1. Evitar sincronizar con GDevelop abierto
if pgrep -fi "(gdevelop-ide|gdevelop 5|gdevelop\.appimage|/gdevelop)" >/dev/null 2>&1; then
    echo "[AVISO] GDevelop 5 ya esta abierto. Cierralo antes de sincronizar."
    read -p "Pulsa Enter para salir..."
    exit 1
fi

# 2. Limpiar cualquier fusion o rebase atascado anterior
if [ -f ".git/MERGE_HEAD" ]; then
    git merge --abort >/dev/null 2>&1 || true
    git reset --merge >/dev/null 2>&1 || true
fi
[ -d ".git/rebase-merge" ] && git rebase --abort >/dev/null 2>&1 || true
[ -d ".git/rebase-apply" ] && git rebase --abort >/dev/null 2>&1 || true

# 3. Configurar usuario Git local si falta
git config user.name >/dev/null 2>&1 || git config user.name "$USER"
git config user.email >/dev/null 2>&1 || git config user.email "$USER@videojuego.local"

# 4. Sacar cualquier .autosave o .backup del rastreo de Git (sin borrar del PC)
git rm -r -f --cached "*.autosave" "*.backup" >/dev/null 2>&1 || true

# 5. Guardar cambios locales pendientes antes de mezclar
git add -A >/dev/null 2>&1 || true
if ! git diff --cached --quiet; then
    echo "Guardando cambios locales pendientes..."
    git commit -m "Autoguardado local antes de sincronizar" >/dev/null 2>&1 || true
fi

# 6. Descargar e integrar novedades de main
echo "Descargando ultimos cambios aprobados desde GitHub..."
if ! git fetch origin; then
    echo "[ERROR] No se pudo conectar con GitHub. Revisa tu internet."
    read -p "Pulsa Enter para salir..."
    exit 1
fi

if ! git merge origin/main --no-edit >/dev/null 2>&1; then
    git merge --abort >/dev/null 2>&1 || true
    echo "Resolviendo diferencias automaticas con main..."
    if ! git merge origin/main -X theirs --no-edit >/dev/null 2>&1; then
        git merge --abort >/dev/null 2>&1 || true
        git reset --merge >/dev/null 2>&1 || true
        echo "[ERROR] No se pudo completar la sincronizacion. Avisa a Erik."
        read -p "Pulsa Enter para salir..."
        exit 1
    fi
fi

chmod +x Abrir_Proyecto.sh Subir_Cambios.sh Instalar_Todo.sh 2>/dev/null || true

# 7. Buscar GDevelop 5 en Ubuntu y abrir el proyecto
PROYECTO="$(pwd)/Videojuego.json"
APPIMAGE=$(find "$HOME/Applications" "$HOME/Descargas" "$HOME/Downloads" "$HOME/Escritorio" "$HOME/Desktop" "$HOME" -maxdepth 2 -iname "*GDevelop*.AppImage" 2>/dev/null | head -n 1)

echo ""
if [ -n "$APPIMAGE" ]; then
    chmod +x "$APPIMAGE" 2>/dev/null || true
    echo "[OK] Todo sincronizado. Abriendo GDevelop (AppImage)..."
    nohup "$APPIMAGE" "$PROYECTO" >/dev/null 2>&1 &
elif command -v gdevelop >/dev/null 2>&1; then
    echo "[OK] Todo sincronizado. Abriendo GDevelop..."
    nohup gdevelop "$PROYECTO" >/dev/null 2>&1 &
elif [ -x "/snap/bin/gdevelop" ]; then
    echo "[OK] Todo sincronizado. Abriendo GDevelop (Snap)..."
    nohup /snap/bin/gdevelop "$PROYECTO" >/dev/null 2>&1 &
elif [ -x "/opt/GDevelop 5/gdevelop" ]; then
    echo "[OK] Todo sincronizado. Abriendo GDevelop 5..."
    nohup "/opt/GDevelop 5/gdevelop" "$PROYECTO" >/dev/null 2>&1 &
elif command -v flatpak >/dev/null 2>&1 && flatpak info io.gdevelop.ide >/dev/null 2>&1; then
    echo "[OK] Todo sincronizado. Abriendo GDevelop (Flatpak)..."
    nohup flatpak run io.gdevelop.ide "$PROYECTO" >/dev/null 2>&1 &
else
    echo "[OK] Todo sincronizado, pero no se encontro GDevelop 5 instalado."
    echo "Abre GDevelop 5 manualmente y carga: $PROYECTO"
    read -p "Pulsa Enter para salir..."
fi
