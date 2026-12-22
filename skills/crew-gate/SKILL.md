---
name: crew-gate
description: Multi-agent handoff contract enforcing explicit file allowlists, structured JSON handoffs, and independent verification between planner, builder, and reviewer agents.
---

# Crew Gate (Lite)

Use this contract whenever one agent delegates implementation or review to another agent.

## Handoff Rules

1. **Explicit File Allowlist**
   - Every task handoff must declare `allowed_files` (exact paths or narrow globs). The builder agent must not edit files outside `allowed_files`.
2. **Structured Handoff Payload**
   - Require a JSON summary containing `task_id`, `allowed_files`, `modified_files`, `tests_run`, and `exit_code`.
3. **Independent Verification**
   - The reviewer agent must run the verification command itself and compare `git diff --name-only` against `allowed_files`. Reject any handoff where `modified_files` exceeds `allowed_files` or tests were not executed.
