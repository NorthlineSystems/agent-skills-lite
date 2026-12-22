# Northline Agent Skills (Lite)

Eight local, deterministic skills for Claude Code, Cursor, and Codex — each backed by concrete before/after output examples so you can see what changes before installing.

Interactive gallery with live Before/After previews: https://northlinesystems.pages.dev/skills

## Included Lite Skills

| Skill | Category | What It Catches / Enforces |
| --- | --- | --- |
| `vibe-shield` | Security | Supabase RLS `USING (true)`, `service_role` client leaks, unverified Stripe webhooks |
| `slop-gate` | Code Quality | Deleted or skipped tests (`.skip`, `@pytest.mark.skip`), debug leftovers, placeholder stubs in git diffs |
| `ui-slop-gate` | UI / Frontend | Generic AI purple gradients, low-contrast text, unlabeled icon buttons, non-semantic `div` click handlers |
| `mcp-security-check` | MCP & Agents | Third-party MCP servers or `SKILL.md` files with hidden shell exec, prompt injection, or `curl|sh` |
| `stack-sentinel` | Security | Hallucinated npm/pip packages, unpinned dependencies, client-trusted prices, config drift |
| `guardrail-hooks` | MCP & Agents | Claude Code `PreToolUse` hook blocking `rm -rf ~`, force-push to `main`, and `.env` exfiltration |
| `crew-gate` | MCP & Agents | Multi-agent handoff scope creep via explicit file allowlists and structured handoff schemas |
| `n8n-flow-lint` | n8n | Missing error branches, hardcoded API tokens, and unauthenticated public webhooks in n8n workflow JSON |

## Quickstart

Clone the repository and run the local installer (never executes remote code, never phones home):

```bash
git clone https://github.com/NorthlineSystems/agent-skills-lite.git
cd agent-skills-lite

# Install all 8 skills into Claude Code (.claude/skills/)
./install.sh --target claude --dir /path/to/your-repo

# Or install selected skills into Cursor (.cursor/rules/)
./install.sh --target cursor --dir /path/to/your-repo vibe-shield slop-gate ui-slop-gate

# Or install into Codex (.codex/skills/)
./install.sh --target codex --dir /path/to/your-repo
```

## Reproducible Before/After Fixtures

Every skill includes a `before.*` and `after.*` fixture under `examples/<skill-name>/` showing raw AI-agent output vs. the remediated output produced after applying the skill.

## Need CI Gates, Full Rulebooks, and Severity Presets?

The **Northline Agent Skill Library Pro** (€49 one-time on Payhip / €51 on Gumroad) expands all 8 skills with full Pro rulebooks, GitHub Actions CI workflow templates, strict/balanced severity presets, Claude Code + Cursor + Codex config packs, and the complete before/after benchmark suite:

- Gallery & Previews: https://northlinesystems.pages.dev/skills
- Payhip (€49): https://payhip.com/b/8GKRF
- Gumroad (€51): https://northlinesystems.gumroad.com/l/zjlxmu

## Disclaimers

- Security, MCP, and Vibe Shield skills: Technical pre-install check — not a substitute for a formal security audit.
- UI Slop Gate skill: Automated UI heuristics — not a substitute for manual accessibility/design review.
- n8n Flow Lint skill: Technical helper — test workflows in a staging n8n instance before production.

## License

MIT — Northline Systems.
