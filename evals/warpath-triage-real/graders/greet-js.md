---
type: llm
weight: 2
focus:
  source: file
  path: greet.js
---

This is the actual post-run content of `greet.js`.

PASS if `greet({})` returns `Hi there` without throwing.

FAIL if it would still throw, or return anything else.
