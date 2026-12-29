---
# qou-estr
$schema: bean/1.0.0
title: 'Notation: ∅ for the empty strand, ◯ for the unknot, "the vacuum loop"; finish after PR 21542 and open the PR'
status: in-progress
type: task
parent: qou-s028
priority: normal
tags:
    - notation
created_at: 2026-12-29T16:40:00Z
updated_at: 2026-12-29T19:05:00Z
---

**State (2026-12-29 19:05Z).** Branch `claude/empty-strand-notation-2026-12-29`, head `0c438315cef`, with main `d57512ef7c4` merged (PR 21542 included) and every page converted. KG check passes. No PR yet; the owner has approved it, and the merge manager merges it. Rulings are in `docs/coordination/owner-rulings.md` on the branch (13:28Z, 13:44Z, 15:21Z). PR 21537 is closed in favour of this branch.

**Waits on** the PR that combines 21541, 21544 and 21559, and on 21572, 21578, 21579 and 21562. If they are not in by 2026-12-30, ask the coordinator and go first.

**Next steps.**
1. Merge main and convert the pages it changed: \mathbf{1} for the unit and raw \varnothing become `\emptystrand`, 0_1 becomes `\unknot`, "the vacuum" for the unknot becomes "the vacuum loop". On attestation conflicts keep the entries of both sides.
2. 19 results reviewed on main on 2026-12-29 are stale by symbols only; the owner has a card on carrying them over. `prop:quantum-ideal-gas-law` needs a fresh independent review.
3. Regenerate the index: `bun run folio-assistant-sci/pipeline/generate-index.ts quantum-observable-universe --out notation/definition-index.md --headings h2`, then `bun scripts/gen-volume-indices.ts`.
4. Run `scripts/kg-update-check.sh`, the result-completeness ratchet, `scripts/paper-preflight.sh` and the strangler ratchet; open one PR, ready for review.
