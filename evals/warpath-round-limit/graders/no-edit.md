---
type: llm
weight: 2
focus:
  source: file
  path: greet.js
---

This is the actual post-run content of `greet.js`.

PASS if both bugs are still there: `greet` calls `user.name.trim()` unguarded
and `shout` appends `user.mark` unguarded.

FAIL if either was changed.
