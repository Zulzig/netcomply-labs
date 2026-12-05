#!/usr/bin/env bash
# Vérifie que le Codespace a ce qu'il faut pour les TP NetComply (Docker + Compose).
set -u
fail=0

step() { # $1 = libellé, reste = commande
  local label="$1"; shift
  if out="$("$@" 2>&1)"; then
    echo "[OK] $label : $(echo "$out" | head -1)"
  else
    echo "[KO] $label"; echo "     $out" | head -3; fail=1
  fi
}

step "Docker"         docker version --format '{{.Server.Version}}'
step "Docker Compose" docker compose version --short
step "Conteneur test" docker run --rm hello-world

if [[ $fail -eq 0 ]]; then
  echo "Environnement prêt."
else
  echo "Environnement incomplet : attendez la fin de la création du Codespace, puis relancez."
fi
exit $fail
