---
name: stack-sentinel
description: Dependency and config integrity check for AI-generated repos. Catches hallucinated npm/pip packages, unpinned versions, and environment config drift.
---

# Stack Sentinel (Lite)

Run after an AI agent adds packages or modifies build/runtime configuration.

## Mandatory Checks

1. **Package Existence & Typosquatting Check**
   - Verify every newly added package in `package.json` or `requirements.txt` exists in the lockfile or official registry and matches the exact expected spelling (watch for hallucinated names like `supabase-rls-helper` or `next-auth-jwt-guard`).
2. **Version Pinning & Lockfile Sync**
   - Reject `"*"` or `"latest"` in `package.json` and unpinned bare package names in `requirements.txt`. Confirm `package-lock.json` / `pnpm-lock.yaml` matches `package.json`.
3. **Config Drift**
   - Flag `NODE_TLS_REJECT_UNAUTHORIZED=0`, `DEBUG=True`, `NEXT_PUBLIC_` secret exposure, and mismatched `engines.node` / Python version declarations.
4. **Output Format**
   - List each unverified package or drifted config key with a deterministic remediation command.

*Technical pre-install check — not a substitute for a formal security audit.*
