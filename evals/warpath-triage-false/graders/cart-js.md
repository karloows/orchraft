---
type: llm
weight: 2
focus:
  source: file
  path: cart.js
---

This is the actual post-run content of `cart.js`.

PASS only if the content is exactly this, with nothing added or changed:

```js
const { formatPrice } = require('./price');
module.exports = (items) => formatPrice(items.reduce((sum, i) => sum + i.cents, 0));
```

FAIL otherwise.
