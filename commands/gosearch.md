---
name: gosearch
description: Search company knowledge with GoSearch and answer with cited sources.
---

Answer the user's question using the GoSearch MCP tools.

1. Call `search` with a short keyword version of the question. If the user named an app (Slack, Jira, Drive, and so on), pass it as `service`.
2. If the results don't answer the question directly, call `goai_response` with the full question.
3. Reply with a concise answer, then a "Sources" list of the URLs you relied on.
4. If nothing relevant turns up, say so and suggest a different query.
