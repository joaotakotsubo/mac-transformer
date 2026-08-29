#!/usr/bin/env bash
# Mac Transformer: audit only. Run on the Debian host after SSH is available.
# This script intentionally avoids hostname, IP, SSID, serial and usernames.
set -euo pipefail

section() { printf '\n== %s ==\n' "$1"; }

section "MAC TRANSFORMER — AUDITORIA LOCAL"
printf 'Sistema: %s\n' "$(. /etc/os-release 2>/dev/null && printf '%s %s' "${NAME:-Linux}" "${VERSION_ID:-?}")"
printf 'Arquitetura: %s\n' "$(uname -m)"
printf 'Memória total: '
awk '/MemTotal:/ {printf "%.1f GiB\n", $2/1024/1024}' /proc/meminfo
printf 'Memória disponível: '
awk '/MemAvailable:/ {printf "%.1f GiB\n", $2/1024/1024}' /proc/meminfo
printf 'Espaço livre na raiz: '
df -hP / | awk 'NR==2 {print $4}'
printf 'Virtualização de CPU: '
if grep -qm1 -E '(vmx|svm)' /proc/cpuinfo; then printf 'disponível\n'; else printf 'não detectada\n'; fi

section "REDE SEM IDENTIFICADORES"
printf 'Interfaces de rede detectadas: '
find /sys/class/net -mindepth 1 -maxdepth 1 -printf '%f\n' | wc -l | tr -d ' '
printf 'Rota padrão: '
if ip route show default 2>/dev/null | grep -q .; then printf 'presente\n'; else printf 'ausente\n'; fi
printf 'Wi-Fi: '
if find /sys/class/net -mindepth 1 -maxdepth 1 -printf '%f\n' | grep -Eq '^(wl|wlan)'; then printf 'interface detectada\n'; else printf 'não detectado\n'; fi

section "SERVIÇOS"
for service in ssh docker forgejo; do
  if systemctl list-unit-files "${service}.service" --no-legend 2>/dev/null | grep -q .; then
    printf '%s: %s\n' "$service" "$(systemctl is-active "$service" 2>/dev/null || true)"
  else
    printf '%s: não instalado\n' "$service"
  fi
done
printf 'Unidades com falha: '
systemctl --failed --no-legend 2>/dev/null | wc -l | tr -d ' '

section "PRÓXIMO GATE"
printf 'Revise capacidade e falhas antes de instalar ou alterar serviços.\n'
