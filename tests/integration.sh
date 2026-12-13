#!/usr/bin/env bash
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
packages="$work/.arturo/packages"
mkdir -p "$packages"/{cache,specs}/unitt-bdd "$work/project"
for dep in unitt climax progressive; do
    for part in cache specs; do
        ln -s "$HOME/.arturo/packages/$part/$dep" "$packages/$part/$dep"
    done
done
mkdir "$packages/cache/unitt-bdd/0.1.0"
cp -R src info.art "$packages/cache/unitt-bdd/0.1.0/"
sed 's|src/bdd"|src/bdd.art"|;s|src/reporter"|src/reporter.art"|' info.art > "$packages/specs/unitt-bdd/0.1.0.art"
echo 'version: 0.1.0' >> "$packages/specs/unitt-bdd/0.1.0.art"
export HOME="$work"
run() { unitt --no-progress "$@"; }
run --jobs 2 > "$work/all"
grep 'Then the final price is $150' "$work/all"
grep '0 error' "$work/all"
awk '/^```arturo/{n++;next} /^```/{if(n==1)exit} n==1' README.md > "$work/cart.spec.art"
run --file "$work/cart.spec.art" | grep "Then the cart contains two apples"
cd "$work/project"
mkdir specs
cat > config.art <<'ART'
reporters: ["unitt-bdd/reporter"]
reporter: "bdd"
ART
cat > specs/failure.spec.art <<'ART'
import "unitt-bdd"!
feature "Failures" [
    scenario "Mismatch" [
        then "wrong" [expects.be: 'equal? @[1 2]]
        then "not executed" [ensure -> false]
    ]
    scenario "Boolean failure" [
        then "a false result" -> false
        then "unreachable" -> true
    ]
    scenario "Exception" [when "throws" [ensure -> false] then "skipped" []]
    scenario.tags: [fast] "Continues" [then "passes" [expects -> true]]
]
ART
echo 'it "ordinary" [expects -> true]' > specs/ordinary.spec.art
status=0
run > result || status=$?
test "$status" = 1
grep 'SKIP.*Then not executed' result
grep 'FAIL.*Then a false result' result
grep 'SKIP.*Then unreachable' result
grep 'PASS.*ordinary' result
grep 'PASS.*Continues' result
id=$(awk '/unitt --file/ {print $NF;exit}' result)
run --file specs/failure.spec.art --case "$id" --silent > rerun
grep '1 tests' rerun
run --only fast --reporter json > result.json
python3 -c 'import json; r=json.load(open("result.json")); assert r["summary"]["passed"]==1 and r["files"][0]["tree"]["children"][0]["children"][0]["attachments"]["bdd"][0]["status"]=="passed"'
run --file specs/ordinary.spec.art --reporter terminal | grep '1 tests'
arturo --no-color -e 'import "unitt-bdd"! import "unitt-bdd/reporter"! ensure -> in? "bdd" unitt\reporters' > import.log
test ! -s import.log
cat > count.art <<'ART'
unitt\registerReporter 'count $[report options][to :string report\summary\tests]
ART
echo 'reporters: ["./count.art"]' > config.art
run --reporter count --only fast | grep -Fx 1
status=0
run --file missing --reporter json > problem.json 2>/dev/null || status=$?
test "$status" = 2
python3 -c 'import json; assert json.load(open("problem.json"))["exitCode"]==2'
