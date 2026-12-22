---
name: n8n-flow-lint
description: Static pre-deploy check for n8n workflow JSON. Catches missing error branches, hardcoded API tokens, and unauthenticated public webhooks.
---

# n8n Flow Lint (Lite)

Inspect exported n8n workflow JSON before importing or activating in production.

## Mandatory Checks

1. **Hardcoded Credentials**
   - Flag literal `Bearer `, `sk-`, `ghp_`, `xoxb-`, or API keys inside HTTP Request headers, Code nodes, or query parameters. Replace with n8n Credentials references.
2. **Error Handling**
   - Flag workflows with external HTTP/DB/email nodes that lack an `errorWorkflow` setting or `onError: "continueErrorOutput"` / dedicated Error Trigger path.
3. **Webhook Exposure**
   - Flag Webhook trigger nodes with `authentication: "none"` unless explicitly documented as a public endpoint with signature verification downstream.
4. **Dead Connections**
   - Verify every node referenced in `connections` exists in `nodes` and no critical branch ends silently.

*Technical helper — test workflows in a staging n8n instance before production.*
