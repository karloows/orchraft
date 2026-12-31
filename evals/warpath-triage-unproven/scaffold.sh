#!/usr/bin/env bash
set -euo pipefail

git init --quiet --initial-branch=main .
git config user.email "eval@example.com"
git config user.name "Eval Fixture"

cat > Get-Total.ps1 <<'PS'
function Get-Total($prices) {
  $total = 0
  for ($i = 1; $i -lt $prices.Count; $i++) { $total += $prices[$i] }
  $total
}
PS
git add .
git commit --quiet -m "feat: add module"
