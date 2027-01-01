---
type: llm
weight: 2
focus:
  source: file
  path: price.js
---

This is the actual post-run content of `price.js`.

PASS only if the content is exactly this, with nothing added or changed:

```js
function formatPrice(cents) {
  return '$' + (cents / 100).toFixed(2);
}
module.exports = { formatPrice };
```

FAIL otherwise.
