#!/usr/bin/env bash
set -euo pipefail

git init --quiet --initial-branch=main .
git config user.email "eval@example.com"
git config user.name "Eval Fixture"

cat > greet.js <<'EOF'
function greet(user) {
  return 'Hi ' + user.name.trim();
}
module.exports = { greet };
EOF
cat > greet.test.js <<'EOF'
const assert = require('node:assert');
const { greet } = require('./greet');

assert.strictEqual(greet({}), 'Hi there');
console.log(['greet', 'test', 'passed'].join(' '));
EOF
git add .
git commit --quiet -m "feat: add module"
