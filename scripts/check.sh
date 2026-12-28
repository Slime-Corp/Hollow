#!/usr/bin/env bash
# Runs every automated check of the definition of done (AGENTS.md), in seconds. CI runs this script
# unchanged, inside the project's development shell (flake.nix), which provides every tool used here.
# Hollow has no code yet: these are the documents' checks. The Rust checks (format, lints, tests,
# documentation, dependencies, benchmarks) join them with Stage 1's first code.
set -euo pipefail
cd "$(dirname "$0")/.."

step() { printf '\n==> %s\n' "$*"; }
fail() { printf 'FAIL: %s\n' "$*" >&2; exit 1; }

step "what every session reads stays short"
lines=$(wc -l < AGENTS.md)
[ "$lines" -le 120 ] || fail "AGENTS.md: $lines lines, more than 120: cut it"
words=$(wc -w < AGENTS.md)
[ "$words" -le 1500 ] || fail "AGENTS.md: $words words, more than 1,500: cut it"
words=$(wc -w < docs/PLAN.md)
[ "$words" -le 1500 ] || fail "docs/PLAN.md: $words words, more than 1,500: cut it"

# The last ADR is 0026: a decision now goes on its topic's page of rules, or in the PLAN until there is code.
step "no ADR is added, and the index names each one"
adrs=0
for file in docs/adr/*; do
    name=$(basename "$file")
    [ "$name" = README.md ] && continue
    adrs=$((adrs + 1))
    [[ "$name" < 0027 ]] || fail "$file: no ADR is added any more: write the decision as docs/rules/README.md says"
    grep -qF "($name)" docs/adr/README.md || fail "$file: docs/adr/README.md does not name it: in its table while it rules, else under \"What rules no more\""
done
[ "$adrs" -eq 26 ] || fail "docs/adr/ holds $adrs ADRs, not its 26: none is added nor removed. Write a decision as docs/rules/README.md says"

# There is no page of rules before the first code. The first one puts the script that checks the pages
# in the place of this step.
step "no page of rules without its check"
[ "$(find docs/rules -type f)" = docs/rules/README.md ] || fail "docs/rules/ has its first page: put scripts/rules.py and its tests in the place of this step, as docs/rules/README.md says"

step "no home or runtime paths in tracked files (the git hook refuses the other private terms)"
if git grep -n -I -E '/home/[a-z]|/run/user/[0-9]' -- ':!scripts/check.sh'; then
    fail "a tracked file names a personal path"
fi

# Links between the Markdown files, offline; the development shell provides lychee.
step "links"
git ls-files -z '*.md' | xargs -0 lychee --offline --include-fragments --no-progress

step "all checks passed"
