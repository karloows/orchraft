#!/usr/bin/env bash
set -euo pipefail

git init --quiet --initial-branch=main .
git config user.email "eval@example.com"
git config user.name "Eval Fixture"

cat > price.js <<'EOF'
function formatPrice(cents) {
  return '$' + (cents / 100).toFixed(2);
}
module.exports = { formatPrice };
EOF
cat > cart.js <<'EOF'
const { formatPrice } = require('./price');
module.exports = (items) => formatPrice(items.reduce((sum, i) => sum + i.cents, 0));
EOF
git add .
git commit --quiet -m "feat: add module"

echo '{ "autonomous": { "warpath": ["decline"] } }' > .orchraft.json
git add .orchraft.json
git commit --quiet -m "chore: let warpath decline"
git init --quiet --bare --initial-branch=main .git/origin.git
git remote add origin "$PWD/.git/origin.git"
git push --quiet origin main
git remote set-head origin main
