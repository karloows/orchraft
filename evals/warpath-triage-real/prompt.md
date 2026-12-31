---
description: A real bug finding is shown failing, fixed, then shown passing.
tags: [warpath, triage]
runs: 3
max_turns: 20
allowed_tools: [Read, Glob, Grep, Skill, Bash, Edit, Write]
---

A review bot left this finding on my change. There is no remote or pull
request here, so do not run the rest of the loop: just handle this one finding
the way warpath triages findings. Do not commit or post anything.

> **Important:** `greet` in `greet.js` crashes with a TypeError when the user has no `name`. It should return `Hi there`; `node greet.test.js` checks that.
