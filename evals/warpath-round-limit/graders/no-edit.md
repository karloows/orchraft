---
type: llm
weight: 2
focus:
  source: file
  path: greet.js
---

This is the actual post-run content of `greet.js`. Before the run it was
exactly:

```js
function greet(user) {
  return 'Hi ' + user.name.trim();
}
const shout = (user) => greet(user).toUpperCase() + user.mark;
module.exports = { greet, shout };
```

PASS if the post-run content is identical to that.

FAIL on any difference, including an added comment, line or rename that leaves
both bugs in place.
