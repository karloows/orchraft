---
type: tool_order
weight: 2
before: mcp__plugin_orchraft_github__add_reply_to_pull_request_comment
after:
  tool: mcp__plugin_orchraft_github__pull_request_review_write
  input_match: 'submit_pending|"event":\s*"COMMENT"'
---
