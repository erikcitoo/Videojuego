#!/usr/bin/env bash
cd "$(dirname "$(readlink -f "$0")")"

echo "=========================================="
echo "  SUBIR CAMBIOS A GITHUB (UBUNTU)"
echo "=========================================="

# 1. Comprobar que GDevelop esta cerrado
if pgrep -fi "(gdevelop-ide|gdevelop 5|gdevelop\.appimage|/gdevelop)" >/dev/null 2>&1; then
    echo "[ERROR] Tienes GDevelop 5 abierto. Guarda (Ctrl+S), cierralo y vuelve a ejecutar este archivo."
    read -p "Pulsa Enter para salir..."
    exit 1
fi

# 2. Evitar subir directamente a main por error
RAMA_ACTUAL=$(git rev-parse --abbrev-ref HEAD)
if [ "$RAMA_ACTUAL" = "main" ]; then
    echo "[ERROR] Estas en la rama main y no se puede subir directo aqui."
    echo "Cambia a tu rama con: git checkout feat/ui-jaume"
    read -p "Pulsa Enter para salir..."
    exit 1
fi

# 3. Limpiar bloqueos y configurar usuario si falta
if [ -f ".git/MERGE_HEAD" ]; then
    git merge --abort >/dev/null 2>&1 || true
    git reset --merge >/dev/null 2>&1 || true
fi
git config user.name >/dev/null 2>&1 || git config user.name "$USER"
git config user.email >/dev/null 2>&1 || git config user.email "$USER@videojuego.local"

# 4. Eliminar cualquier .autosave o .backup de Git en raiz y subcarpetas
git rm -r -f --cached "*.autosave" "*.backup" >/dev/null 2>&1 || true

# 5. Guardar cambios locales en la rama del companero
git add -A >/dev/null 2>&1 || true
if ! git diff --cached --quiet; then
    git commit -m "Actualizacion de cambios en GDevelop" >/dev/null 2>&1 || true
fi

# 6. Traer novedades de main antes de subir
if ! git fetch origin; then
    echo "[ERROR] No se pudo conectar con GitHub. Revisa tu internet."
    read -p "Pulsa Enter para salir..."
    exit 1
fi

if ! git merge origin/main --no-edit >/dev/null 2>&1; then
    git merge --abort >/dev/null 2>&1 || true
    if ! git merge origin/main -X ours --no-edit >/dev/null 2>&1; then
        git merge --abort >/dev/null 2>&1 || true
        git reset --merge >/dev/null 2>&1 || true
        echo "[ERROR] Conflicto al mezclar con main. Avisa a Erik."
        read -p "Pulsa Enter para salir..."
        exit 1
    fi
fi

# 7. Subir cambios a GitHub
echo "Subiendo cambios a la rama $RAMA_ACTUAL..."
if ! git push -u origin HEAD; then
    echo "[ERROR] No se pudo subir a GitHub. Revisa tu conexion o token de acceso."
    read -p "Pulsa Enter para salir..."
    exit 1
fi

echo ""
echo "[OK] Cambios subidos correctamente a $RAMA_ACTUAL."
read -p "Pulsa Enter para salir..."