#!/usr/bin/env bash
# Downloads one fixed release of lt and checks it. Usage: get-lt.sh <folder>
set -euo pipefail
version=2.5.0
sha256=2f654aaaa55d1ba2afe2244868ec3682642b1845999e382ea99ef455ab8ed7d5
mkdir -p "$1"
curl -fsSLo "$1/lt.tar.gz" "https://github.com/adammpkins/llama-terminal-completion/releases/download/v$version/llama-terminal-completion_${version}_linux_amd64.tar.gz"
echo "$sha256  $1/lt.tar.gz" | sha256sum -c
tar -xzf "$1/lt.tar.gz" -C "$1"
