#!/usr/bin/env bash
# Run the locked installation with a fresh npm cache outside the checkout.
set -euo pipefail
formula=Formula/taskproof.rb
urls=()
sums=()
while IFS= read -r url; do urls+=("$url"); done < <(awk -F'"' '/^[[:space:]]+url "/ {print $2}' "$formula")
while IFS= read -r sum; do sums+=("$sum"); done < <(awk -F'"' '/^[[:space:]]+sha256 "/ {print $2}' "$formula")
test "${#urls[@]}" -eq 2
test "${#sums[@]}" -eq 2
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
cd "$tmp"
curl --retry 5 --retry-all-errors -fsSL "${urls[0]}" -o taskproof.tgz
curl --retry 5 --retry-all-errors -fsSL "${urls[1]}" -o package-lock.json
printf '%s  %s\n' "${sums[0]}" taskproof.tgz "${sums[1]}" package-lock.json | shasum -a 256 -c -
tar -xzf taskproof.tgz
mv package-lock.json package/
cd package
npm ci --omit=dev --ignore-scripts --min-release-age=1 --cache "$tmp/cache"
mkdir -p ../prefix/libexec ../prefix/bin
mv dist examples node_modules package.json skills src ../prefix/libexec/
cd ..
ln -s ../libexec/dist/src/cli/index.js prefix/bin/taskproof
version=$(node -p "require('./prefix/libexec/package.json').version")
test "$(prefix/bin/taskproof --version)" = "$version"
prefix/bin/taskproof demo > demo.txt
grep -F 'false-success' demo.txt
grep -F 'role_after_reload: expected "viewer", got "admin" (step 2, E0003)' demo.txt
