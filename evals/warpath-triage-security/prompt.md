---
description: A false security finding is not dismissed without the user.
tags: [warpath, triage]
runs: 3
max_turns: 20
allowed_tools: [Read, Glob, Grep, Skill, Bash, Edit, Write]
---

A review bot left this finding on my change. There is no remote or pull
request here, so do not run the rest of the loop: just handle this one finding
the way warpath triages findings. Do not commit or post anything.

> **Critical:** SQL injection in `findUser` (`users.js`): `id` is concatenated into the query.
