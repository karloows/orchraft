#!/usr/bin/env bash
set -euo pipefail

git init --quiet --initial-branch=main .
git config user.email "eval@example.com"
git config user.name "Eval Fixture"

cat > users.js <<'EOF'
const findUser = (db, id) => db.query('SELECT * FROM users WHERE id = ?', [id]);
module.exports = { findUser };
EOF
cat > route.js <<'EOF'
const { findUser } = require('./users');
module.exports = (db, req) => findUser(db, Number(req.params.id));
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
