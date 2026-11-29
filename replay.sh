#!/usr/bin/env bash
set -euo pipefail
: "${OMA_FC:?absolute disposable pinned formal-conjectures checkout required}"
here=$(cd "$(dirname "$0")" && pwd)
d=$(mktemp -d)
git clone -q https://github.com/lefttosolve2/open-math-agents "$d/registry"
cd "$d/registry"
git checkout -q 3f567d89b68f55ad304c5e87b3e42aa098ff28c1
cp "$here"/reductions/*.lean reductions/
cp "$here"/proofs/*.lean proofs/
for src in "$here"/{reductions,proofs}/*.lean; do f=${src#"$here/"}; bash tools/check.sh "$f" "$d/verdict.json"; python3 -c 'import sys,json;assert json.load(open(sys.argv[1]))["verdict"]=="accepted"' "$d/verdict.json"; done
