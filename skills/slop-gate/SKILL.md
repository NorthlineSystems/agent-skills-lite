---
name: slop-gate
description: Pre-merge diff gate for AI-written code. Catches deleted or skipped tests, debug leftovers, placeholder stubs, and out-of-scope file edits.
---

# Slop Gate (Lite)

Inspect `git diff` before declaring any coding task complete.

## Mandatory Checks

1. **Test Sabotage Prevention**
   - Block any diff that deletes existing test cases, adds `.skip`, `xit`, `xdescribe`, `@pytest.mark.skip`, or weakens assertions (e.g. changing `toEqual(expected)` to `toBeDefined()`) without explicit user authorization.
2. **Placeholder & Debug Leftovers**
   - Flag `TODO`, `FIXME`, `pass # placeholder`, `throw new Error("not implemented")`, `console.log(`, `debugger;`, and `print("DEBUG"` introduced in added lines.
3. **Scope Verification**
   - List every modified file and confirm each change directly serves the requested task. Revert unrelated formatting or config edits.
4. **Output Format**
   - Print `PASS` or `FAIL` with exact `file:line` references. Do not mark the task done while any `FAIL` remains.
