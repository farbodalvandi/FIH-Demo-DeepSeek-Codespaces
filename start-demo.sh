#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

package=FIH_Demo_29.3.27-deepseek.1_Codespaces
archive="$package.zip"
expected_sha256=74724d7ac64d8d4d263693663b1fc0bad41cde9ef1927624a7e8baf822860bf1
printf '%s  %s\n' "$expected_sha256" "$archive" | sha256sum --check --status

if ! command -v python3 >/dev/null 2>&1; then
    sudo apt-get update -qq
    sudo apt-get install -y --no-install-recommends python3
fi

if [[ ! -d "$package" ]]; then
    staging=$(mktemp -d .fih-extract.XXXXXXXX)
    trap 'rm -rf -- "$staging"' EXIT
    python3 -m zipfile -e "$archive" "$staging"
    test -f "$staging/$package/.devcontainer/start.sh"
    mv -- "$staging/$package" "$package"
fi

bash "$package/.devcontainer/start.sh"
