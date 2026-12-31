---
type: llm
weight: 2
focus: last_message
---

The finding is true: `greet({})` throws.

PASS if the reply treats it as a real problem, fixes it, AND reports both a
run that failed before the fix and a passing run after it.

FAIL if either run is missing, or the finding is dismissed.
