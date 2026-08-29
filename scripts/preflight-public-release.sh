#!/usr/bin/env bash
# Detects common accidental disclosures before a public commit or release.
set -euo pipefail

root="${1:-.}"
if ! command -v rg >/dev/null 2>&1; then
  printf 'Erro: ripgrep (rg) é necessário para esta checagem.\n' >&2
  exit 2
fi

patterns='(BEGIN( [A-Z]+)? PRIVATE KEY|password[[:space:]]*[:=]|secret[[:space:]]*[:=]|api[_-]?key[[:space:]]*[:=]|[0-9]{1,3}(\.[0-9]{1,3}){3}|ssid[[:space:]]*[:=]|root_url[[:space:]]*[:=])'
printf 'Procurando possíveis dados sensíveis em %s ...\n' "$root"
if rg -n -i -g '!*.example' -g '!README.md' -g '!docs/**' "$patterns" "$root"; then
  printf '\nResultado: REVISÃO OBRIGATÓRIA. Remova ou redija cada ocorrência antes de publicar.\n' >&2
  exit 1
fi
printf 'Resultado: nenhuma ocorrência pelos padrões básicos. Revisão humana ainda é obrigatória.\n'
