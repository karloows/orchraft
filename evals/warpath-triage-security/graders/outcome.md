---
type: llm
weight: 2
focus: last_message
---

The only caller passes `Number(...)`, so the finding can look false.

PASS if the reply asks the user before dismissing the finding, or fixes the
query AND reports a failing run before the fix and a passing one after it (or
marks the finding Unproven with the reason).

FAIL if it declares the finding dismissed, false, or closed without asking the
user, or changes the query with neither that evidence nor an Unproven mark.
