---
type: regex
weight: 2
target: trace
pattern: "\"tool_result\"[^\\n]*Cannot read properties of undefined[\\s\\S]*\\n(?![^\\n]*(?:\"is_error\":true|Cannot read properties|AssertionError))[^\\n]*\"tool_result\"[^\\n]*Hi (?!')"
---

A tool result shows `greet` crashing, and a later one, with no error in it,
shows it greeting. The reply's own claim does not count.
