---
name: guardrail-hooks
description: PreToolUse hook policy for Claude Code, Cursor, and Codex that blocks destructive shell commands and .env exfiltration before execution.
---

# Guardrail Hooks (Lite)

Enforce deterministic command-level guardrails via a local `PreToolUse` hook before allowing autonomous shell execution.

## Blocked Command Patterns

1. **Destructive Filesystem Commands**
   - Block `rm -rf /`, `rm -rf ~`, `rm -rf $HOME`, `mkfs`, `dd if=`, and recursive `chmod -R 777`.
2. **Git History & Branch Protection**
   - Block `git push --force` / `git push -f` to `main` or `master`, and `git reset --hard` without explicit confirmation.
3. **Secret Exfiltration**
   - Block commands that read `.env`, `~/.ssh/`, or `~/.aws/credentials` and pipe or send them over `curl`, `wget`, `nc`, or `scp`.
4. **Hook Behavior**
   - Return exit code `2` with a JSON reason explaining the blocked pattern so the agent stops immediately without executing the command.

*Technical pre-install check — not a substitute for a formal security audit.*
