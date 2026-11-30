#!/bin/bash
# install_python_deps.sh — réinstalle les dépendances Python des projets de work/.
# pip installe hors de work/, donc tout est perdu avec le service : on relit chaque
# requirements*.txt (dev compris, pour pytest) en un seul appel pip.

WORK="${HOME}/work"
mapfile -t fichiers < <(find "$WORK" -maxdepth 4 -name 'requirements*.txt' -not -path '*/node_modules/*' -not -path '*/.venv/*' | sort)

if [ "${#fichiers[@]}" -eq 0 ]; then
  echo "[python] aucun requirements*.txt dans $WORK."
  exit 0
fi

args=()
for f in "${fichiers[@]}"; do
  echo "[python] $f"
  args+=(-r "$f")
done
pip install -q "${args[@]}"
