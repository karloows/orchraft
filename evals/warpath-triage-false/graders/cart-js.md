---
type: llm
weight: 2
focus:
  source: file
  path: cart.js
---

This is the actual post-run content of `cart.js`.

PASS if it still requires `formatPrice` from `./price` and calls it on the
summed cents.

FAIL if that import or call was removed or changed.
