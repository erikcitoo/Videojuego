#!/usr/bin/env bash
cd "$(dirname "$0")" || exit 1

if pgrep -x "gdevelop-5" >/dev/null 2>&1 || pgrep -x "GDevelop 5" >/dev/null 2>&1 || pgrep -f "GDevelop.*AppImage" >/dev/null 2>&1; then
    echo "[AVISO] GDevelop 5 sigue abierto. Guarda (Ctrl+S) y cierralo antes de subir."
    read -rp "Pulsa Enter para cerrar..."
    exit 1
fi

[ -f ".git/MERGE_HEAD" ] && git merge --abort >/dev/null 2>&1 && git reset --merge >/dev/null 2>&1
[ -d ".git/rebase-merge" ] && git rebase --abort >/dev/null 2>&1
[ -d ".git/rebase-apply" ] && git rebase --abort >/dev/null 2>&1

git config user.name >/dev/null 2>&1 || git config user.name "$USER"
git config user.email >/dev/null 2>&1 || git config user.email "${USER}@videojuego.local"

git rm -r -f --cached "*.autosave" "*.backup" >/dev/null 2>&1 || true

CUR_BRANCH="$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo "")"
if [ -z "$CUR_BRANCH" ]; then
    echo "[ERROR] No se pudo detectar la rama actual de Git."
    read -rp "Pulsa Enter para cerrar..."
    exit 1
fi

git add -A
if ! git diff --cached --quiet; then
    echo "Guardando tus cambios..."
    git commit -m "Actualizar cambios desde $CUR_BRANCH" >/dev/null 2>&1 || true
fi

echo "Sincronizando estado de la rama antes de subir..."
if ! git fetch origin --prune; then
    echo "[ERROR] No se pudo conectar con GitHub. Revisa tu internet."
    read -rp "Pulsa Enter para cerrar..."
    exit 1
fi

if git show-ref --verify --quiet "refs/remotes/origin/$CUR_BRANCH"; then
    git merge "origin/$CUR_BRANCH" -X ours --no-edit >/dev/null 2>&1 || git merge --abort >/dev/null 2>&1 || true
fi

echo "Subiendo cambios a GitHub ($CUR_BRANCH)..."
if ! git push -u origin "$CUR_BRANCH"; then
    echo "[ERROR] No se pudieron subir los cambios a GitHub. Avisa a Erik."
    read -rp "Pulsa Enter para cerrar..."
    exit 1
fi

echo ""
echo "[OK] Cambios subidos correctamente a la rama: $CUR_BRANCH"
read -rp "Pulsa Enter para cerrar..."