#!/usr/bin/env bash
set -euo pipefail

LOCAL_QUARTO="${QUARTO_INSTALL_DIR:-.tools/quarto}/bin/quarto"

if [[ -n "${QUARTO_BIN:-}" ]]; then
  exec "${QUARTO_BIN}" "$@"
fi

if command -v quarto >/dev/null 2>&1; then
  exec quarto "$@"
fi

if [[ ! -x "${LOCAL_QUARTO}" ]]; then
  "$(dirname "${BASH_SOURCE[0]}")/install-quarto.sh" >/dev/stderr
fi

exec "${LOCAL_QUARTO}" "$@"
