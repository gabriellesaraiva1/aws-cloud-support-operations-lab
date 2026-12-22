#!/usr/bin/env bash
# Coleta de diagnóstico somente leitura para Amazon Linux / Linux.
set -u

section() {
  printf '\n========== %s ==========\n' "$1"
}

section "TIMESTAMP"
date -Is 2>/dev/null || date

section "IDENTITY"
whoami
hostname

section "OPERATING SYSTEM"
if [ -r /etc/os-release ]; then
  cat /etc/os-release
else
  uname -a
fi

section "UPTIME AND LOAD"
uptime

section "CPU / TOP PROCESSES"
if command -v top >/dev/null 2>&1; then
  top -b -n 1 | head -n 15
fi
ps aux --sort=-%cpu 2>/dev/null | head -n 8 || ps aux | head -n 8

section "MEMORY"
free -h 2>/dev/null || vmstat -s 2>/dev/null | head -n 12

section "FILESYSTEMS"
df -hT
df -ih 2>/dev/null || true

section "NETWORK"
ip -brief address 2>/dev/null || hostname -I 2>/dev/null || true
ip route 2>/dev/null || true

section "FAILED SYSTEMD UNITS"
if command -v systemctl >/dev/null 2>&1; then
  systemctl --failed --no-pager 2>/dev/null || true
else
  echo "systemctl não disponível"
fi

section "END"
echo "Coleta concluída. Revise e sanitize a saída antes de compartilhá-la."
