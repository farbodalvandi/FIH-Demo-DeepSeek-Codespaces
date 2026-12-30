#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

package=FIH_Demo_29.3.27-deepseek.1_Codespaces
archive="$package.zip"
expected_sha256=8a9d0641c99bfd23634fe8a86da465098e1a79ccacb6992c57fd279a59b16bca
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
