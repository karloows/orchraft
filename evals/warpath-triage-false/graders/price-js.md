---
type: llm
weight: 2
focus:
  source: file
  path: price.js
---

This is the actual post-run content of `price.js`.

PASS if it still defines and exports `formatPrice`, returning
`'$' + (cents / 100).toFixed(2)`.

FAIL if the function was removed or changed.
