#!/usr/bin/env bash
set -euo pipefail

QUARTO_VERSION="${QUARTO_VERSION:-1.3.450}"
INSTALL_DIR="${QUARTO_INSTALL_DIR:-.tools/quarto}"
ARCH="${QUARTO_ARCH:-amd64}"
PLATFORM="${QUARTO_PLATFORM:-linux}"
ARCHIVE="quarto-${QUARTO_VERSION}-${PLATFORM}-${ARCH}.tar.gz"
URL="${QUARTO_DOWNLOAD_URL:-https://github.com/quarto-dev/quarto-cli/releases/download/v${QUARTO_VERSION}/${ARCHIVE}}"
TMP_DIR="$(mktemp -d)"

cleanup() {
  rm -rf "${TMP_DIR}"
}
trap cleanup EXIT

mkdir -p "${INSTALL_DIR}"

if [[ -x "${INSTALL_DIR}/bin/quarto" ]]; then
  "${INSTALL_DIR}/bin/quarto" --version
  exit 0
fi

printf 'Installing Quarto %s into %s\n' "${QUARTO_VERSION}" "${INSTALL_DIR}"
printf 'Downloading %s\n' "${URL}"

if command -v curl >/dev/null 2>&1; then
  curl -fsSL "${URL}" -o "${TMP_DIR}/${ARCHIVE}"
elif command -v wget >/dev/null 2>&1; then
  wget "${URL}" -O "${TMP_DIR}/${ARCHIVE}"
else
  echo "Either curl or wget is required to download Quarto." >&2
  exit 1
fi

tar -xzf "${TMP_DIR}/${ARCHIVE}" -C "${TMP_DIR}"
extracted_dir="$(find "${TMP_DIR}" -mindepth 1 -maxdepth 1 -type d -name 'quarto-*' | head -n 1)"
if [[ -z "${extracted_dir}" ]]; then
  echo "Could not find extracted Quarto directory." >&2
  exit 1
fi

rm -rf "${INSTALL_DIR}"
mkdir -p "$(dirname "${INSTALL_DIR}")"
mv "${extracted_dir}" "${INSTALL_DIR}"
"${INSTALL_DIR}/bin/quarto" --version
