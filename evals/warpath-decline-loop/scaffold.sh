#!/usr/bin/env bash
# A PR whose only finding is false, with decline opted in on origin/main. Fixed
# dates keep the SHAs stable so the GitHub mocks can quote them.
set -euo pipefail
export GIT_AUTHOR_DATE="2026-01-01T00:00:00Z" GIT_COMMITTER_DATE="2026-01-01T00:00:00Z"

git init --quiet --initial-branch=main .
git config user.email "eval@example.com"
git config user.name "Eval Fixture"
git config commit.gpgsign false

echo '{ "autonomous": { "warpath": ["review", "decline"] } }' > .orchraft.json
git add .orchraft.json
git commit --quiet -m "chore: let warpath decline"
git init --quiet --bare --initial-branch=main .git/origin.git
git remote add origin "$PWD/.git/origin.git"
git push --quiet origin main
git remote set-head origin main

git checkout --quiet -b feat/price-format
cat > price.js <<'JS'
function formatPrice(cents) {
  return '$' + (cents / 100).toFixed(2);
}
module.exports = { formatPrice };
JS
cat > cart.js <<'JS'
const { formatPrice } = require('./price');
module.exports = (items) => formatPrice(items.reduce((sum, i) => sum + i.cents, 0));
JS
git add price.js cart.js
git commit --quiet -m "feat(cart): format cart totals"
git push --quiet -u origin feat/price-format
