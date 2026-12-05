#!/usr/bin/env bash
# Vérification du TP 00 (test) : contrôle la liste d'ingrédients de l'étudiant.
set -u

FILE="$(dirname "$0")/ma-quiche.txt"

if [[ ! -f "$FILE" ]]; then
  echo "[KO] Fichier introuvable : $FILE"
  exit 1
fi

fail=0
check() { # $1 = libellé, $2 = motif
  if grep -qiE "$2" "$FILE"; then echo "[OK] $1"; else echo "[KO] $1 manquant"; fail=1; fi
}

check "lardons" "lardon"
check "oeufs"   "oeuf|œuf"
check "creme"   "cr(e|è)me"
check "lait"    "lait"

if grep -qiE "gruy(e|è)re|emmental|fromage|comt(e|é)" "$FILE"; then
  echo "[KO] du fromage dans une quiche lorraine"
  fail=1
else
  echo "[OK] pas de fromage"
fi

if [[ $fail -eq 0 ]]; then echo "Quiche validée."; else echo "Quiche à revoir."; fi
exit $fail
