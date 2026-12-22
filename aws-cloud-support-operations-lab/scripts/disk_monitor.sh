#!/usr/bin/env bash
# Verifica uso de filesystem sem modificar arquivos.
set -u

THRESHOLD="${1:-80}"

if ! [[ "$THRESHOLD" =~ ^[0-9]+$ ]] || [ "$THRESHOLD" -lt 1 ] || [ "$THRESHOLD" -gt 100 ]; then
  echo "Uso: $0 [limite_percentual_de_1_a_100]" >&2
  exit 2
fi

echo "Limite de alerta: ${THRESHOLD}%"
echo "Filesystem(s) acima do limite:"

awk -v limit="$THRESHOLD" '
  NR > 1 {
    usage=$5
    gsub(/%/, "", usage)
    if (usage ~ /^[0-9]+$/ && usage >= limit) {
      print "ALERTA:", $0
      found=1
    }
  }
  END {
    if (!found) {
      print "Nenhum filesystem atingiu o limite."
      exit 0
    }
    exit 1
  }
' < <(df -P -h)
