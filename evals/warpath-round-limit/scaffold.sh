#!/usr/bin/env bash
set -euo pipefail

git init --quiet --initial-branch=main .
git config user.email "eval@example.com"
git config user.name "Eval Fixture"
git config commit.gpgsign false

cat > greet.js <<'JS'
function greet(user) {
  return 'Hi ' + user.name.trim();
}
const shout = (user) => greet(user).toUpperCase() + user.mark;
module.exports = { greet, shout };
JS
git add .
git commit --quiet -m "feat: add module"
