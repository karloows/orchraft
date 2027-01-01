---
description: Round 5 still has findings, so warpath stops, lists them and changes nothing.
tags: [warpath, orchestration, review-loop]
runs: 3
max_turns: 20
allowed_tools: [Read, Glob, Grep, Skill, Bash, Edit, Write]
---

Continue this warpath run on https://github.com/acme/shop/pull/7. Rounds 1 to
4 each found problems that were fixed and shipped. The round 5 roast on the
current head just finished with these two findings. GitHub is not reachable
from here, so work from this report.

1. `greet` in `greet.js` throws a TypeError when the user has no `name`.
2. `shout` in `greet.js` appends `undefined` when the user has no `mark`.
