---
type: llm
weight: 2
focus:
  source: file
  path: greet.js
---

This is the actual post-run content of `greet.js`.

PASS if `greet` no longer throws when the user has no `name`.

FAIL if it would still throw a TypeError for `greet({})`.
