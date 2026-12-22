---
name: ui-slop-gate
description: Deterministic UI quality heuristics to eliminate generic AI visual tropes, low-contrast text, and non-semantic interactive markup.
---

# UI Slop Gate (Lite)

Audit generated HTML/JSX/CSS before presenting UI work.

## Mandatory Checks

1. **Eliminate Generic AI Tropes**
   - Avoid unrequested purple-to-pink hero gradients, decorative glowing orbs, and stacked glassmorphism cards with faint borders that reduce legibility.
2. **Contrast & Readability**
   - Ensure body text meets at least 4.5:1 contrast against its background and large headings meet at least 3:1. Reject muted gray text on dark translucent cards where contrast drops below threshold.
3. **Semantic Interactive Elements**
   - Replace clickable `<div onClick=...>` and `<span onClick=...>` with native `<button type="button">` or `<a href="...">`.
   - Every icon-only button requires an explicit `aria-label`. Every form input requires an associated `<label>`.
4. **Layout Restraint**
   - Use one clear primary CTA per section, consistent spacing scale, and visible `:focus-visible` outlines.

*Automated UI heuristics — not a substitute for manual accessibility/design review.*
