#!/usr/bin/env bash
set -euo pipefail
candidate=$(cd "${1:?Pass the path to the Unitt v4.1.0-rc.1 checkout}" && pwd)
version=4.1.0-rc.1
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
packages="$work/.arturo/packages"
mkdir -p "$packages"/{cache,specs}/bdd "$work/project" "$work/example"
for dep in climax progressive; do
    for part in cache specs; do
        ln -s "$HOME/.arturo/packages/$part/$dep" "$packages/$part/$dep"
    done
done
mkdir -p "$packages/cache/unitt/$version" "$packages/specs/unitt"
cp -R "$candidate/src" "$packages/cache/unitt/$version/"
sed 's|src/unitt"|src/unitt.art"|;s|src/app"|src/app.art"|' "$candidate/info.art" > "$packages/specs/unitt/$version.art"
printf '\nversion: %s\n' "$version" >> "$packages/specs/unitt/$version.art"
mkdir "$packages/cache/bdd/1.0.0"
cp -R src info.art "$packages/cache/bdd/1.0.0/"
sed 's|src/bdd"|src/bdd.art"|;s|src/reporter"|src/reporter.art"|' info.art > "$packages/specs/bdd/1.0.0.art"
echo 'version: 1.0.0' >> "$packages/specs/bdd/1.0.0.art"
export HOME="$work"
run() { arturo "$packages/cache/unitt/$version/src/app.art" --no-progress "$@"; }
run --jobs 2 > "$work/all"
grep 'Then the final price is $150' "$work/all"
grep '0 error' "$work/all"
run --file specs/discount.spec.art --reporter json > "$work/examples.json"
python3 -c 'import json, sys; r=json.load(open(sys.argv[1])); assert r["exitCode"] == 0 and r["summary"]["passed"] == 3, r' "$work/examples.json"
cp -R example/. "$work/example/"
(cd "$work/example" && run) | grep 'Then the cart contains two apples'
awk '/^~~~~ arturo$/{example=1;next} example && /^~~~~$/{exit} example' README.md > "$work/project/cart.art"
cd "$work/project"
mkdir specs
cat > config.art <<'ART'
plugins: ["bdd"]
reporters: ["bdd/reporter"]
reporter: "bdd"
ART
run --file cart.art | grep "Then the cart contains two apples"
cat > programmatic.art <<'ART'
import "unitt"!
report: unitt\run.plugins:["bdd"] "cart.art"
print unitt\render 'json report
ART
arturo --no-color programmatic.art > programmatic.json
python3 -c 'import json; r=json.load(open("programmatic.json")); assert r["exitCode"] == 0 and r["summary"]["passed"] == 1, r'
cat > specs/failure.spec.art <<'ART'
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
arturo --no-color -e 'import "bdd"! import "bdd/reporter"! ensure -> in? "bdd" unitt\reporters' > import.log
test ! -s import.log
cat > count.art <<'ART'
unitt\registerReporter 'count $[report options][to :string report\summary\tests]
ART
cat > config.art <<'ART'
plugins: ["bdd"]
reporters: ["./count.art"]
ART
run --reporter count --only fast | grep -Fx 1
status=0
run --file missing --reporter json > problem.json 2>/dev/null || status=$?
test "$status" = 2
python3 -c 'import json; assert json.load(open("problem.json"))["exitCode"]==2'
