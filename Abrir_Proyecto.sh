#!/usr/bin/env bash
cd "$(dirname "$0")" || exit 1

if pgrep -x "gdevelop-5" >/dev/null 2>&1 || pgrep -x "GDevelop 5" >/dev/null 2>&1 || pgrep -f "GDevelop.*AppImage" >/dev/null 2>&1; then
    echo "[AVISO] GDevelop 5 ya esta abierto. Cierralo antes de sincronizar."
    read -rp "Pulsa Enter para cerrar..."
    exit 1
fi

[ -f ".git/MERGE_HEAD" ] && git merge --abort >/dev/null 2>&1 && git reset --merge >/dev/null 2>&1
[ -d ".git/rebase-merge" ] && git rebase --abort >/dev/null 2>&1
[ -d ".git/rebase-apply" ] && git rebase --abort >/dev/null 2>&1

git config user.name >/dev/null 2>&1 || git config user.name "$USER"
git config user.email >/dev/null 2>&1 || git config user.email "${USER}@videojuego.local"

git rm -r -f --cached "*.autosave" "*.backup" >/dev/null 2>&1 || true

git add -A >/dev/null 2>&1
if ! git diff --cached --quiet; then
    echo "Guardando cambios locales pendientes..."
    git commit -m "Autoguardado local antes de sincronizar" >/dev/null 2>&1 || true
fi

echo "Descargando ultimos cambios desde GitHub..."
if ! git fetch origin --prune; then
    echo "[ERROR] No se pudo conectar con GitHub. Revisa tu internet."
    read -rp "Pulsa Enter para cerrar..."
    exit 1
fi

CUR_BRANCH="$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo "")"
if [ -n "$CUR_BRANCH" ] && [ "$CUR_BRANCH" != "main" ]; then
    if git show-ref --verify --quiet "refs/remotes/origin/$CUR_BRANCH"; then
        git merge "origin/$CUR_BRANCH" -X theirs --no-edit >/dev/null 2>&1 || git merge --abort >/dev/null 2>&1 || true
    fi
fi

if ! git merge origin/main --no-edit >/dev/null 2>&1; then
    git merge --abort >/dev/null 2>&1 || true
    echo "Resolviendo diferencias automaticas con main..."
    if ! git merge origin/main -X theirs --no-edit >/dev/null 2>&1; then
        git diff --name-only --diff-filter=U 2>/dev/null | while IFS= read -r f; do
            [ -n "$f" ] && git checkout origin/main -- "$f" >/dev/null 2>&1 || true
        done
        git add -A >/dev/null 2>&1
        if ! git commit -m "Sincronizar con main" --no-edit >/dev/null 2>&1; then
            git merge --abort >/dev/null 2>&1 || true
            git reset --merge >/dev/null 2>&1 || true
            echo "[ERROR] No se pudo completar la sincronizacion. Avisa a Erik."
            read -rp "Pulsa Enter para cerrar..."
            exit 1
        fi
    fi
fi

PROJ_FILE="$(pwd)/Videojuego.json"
GD_CMD=""

for candidate in gdevelop-5 gdevelop GDevelop; do
    if command -v "$candidate" >/dev/null 2>&1; then
        GD_CMD="$(command -v "$candidate")"
        break
    fi
done

if [ -z "$GD_CMD" ]; then
    GD_CMD="$(find "$HOME/Applications" "$HOME/Descargas" "$HOME/Downloads" "$HOME/Escritorio" "$HOME/Desktop" /opt -maxdepth 3 -iname "GDevelop*.AppImage" -type f 2>/dev/null | head -n 1)"
    [ -n "$GD_CMD" ] && chmod +x "$GD_CMD" >/dev/null 2>&1 || true
fi

echo ""
if [ -n "$GD_CMD" ]; then
    echo "[OK] Todo sincronizado. Abriendo GDevelop 5..."
    nohup "$GD_CMD" "$PROJ_FILE" >/dev/null 2>&1 &
    exit 0
elif command -v flatpak >/dev/null 2>&1 && flatpak list --app 2>/dev/null | grep -qi "gdevelop"; then
    echo "[OK] Todo sincronizado. Abriendo GDevelop 5 (Flatpak)..."
    nohup flatpak run io.gdevelop.ide "$PROJ_FILE" >/dev/null 2>&1 &
    exit 0
else
    echo "[OK] Todo sincronizado, pero no se encontro GDevelop 5 automaticamente."
    echo "Abre GDevelop manualmente y carga: $PROJ_FILE"
    read -rp "Pulsa Enter para cerrar..."
    exit 0
fi