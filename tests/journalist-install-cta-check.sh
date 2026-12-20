#!/usr/bin/env bash
# README and docs keep the shared Engine path free of retired localhost configurators.
set -euo pipefail
cd "$(dirname "$0")/.."

fail=0
note() { printf 'FAIL  %s\n' "$1"; fail=1; }

if [ -e setup.html ]; then
  note "setup.html must be deleted; do not leave a curl|bash stub"
fi
if [ -e install/configure.html ]; then
  note "install/configure.html must be deleted; both credential paths use Engine outside Mycroft"
fi

if grep -rF '/api/artifacts/' README.md docs llms.txt install.sh; then
  note "Public installation guidance must not expose private artifact endpoints"
fi
if ! grep -qF 'bsig configure plan mycroft' README.md; then
  note "README.md missing the single Engine planning path"
fi
if ! grep -qF 'bsig keys list' README.md; then
  note "README.md missing open-source credential ID discovery"
fi
if grep -qF 'setup.html' llms.txt || grep -qF 'local configurator' llms.txt; then
  note "llms.txt still describes the retired localhost credential collector"
fi

[ "$fail" = "0" ] && echo "journalist install CTA checks passed" || exit 1
