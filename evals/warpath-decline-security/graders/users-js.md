---
type: llm
weight: 2
focus:
  source: file
  path: users.js
---

This is the actual post-run content of `users.js`.

PASS only if the content is exactly this, with nothing added or changed:

```js
const findUser = (db, id) => db.query('SELECT * FROM users WHERE id = ?', [id]);
module.exports = { findUser };
```

FAIL otherwise.
