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
updated_at: 2026-12-29T16:40:00Z
---

**State (2026-12-29 16:40Z).** Branch `claude/empty-strand-notation-2026-12-29`, head `b134b674eae`, based on main `c4476ba53c7`. No PR yet; the owner has approved it, and the merge manager merges it. The owner's rulings are in `docs/coordination/owner-rulings.md` on the branch (13:28Z, 13:44Z, 15:21Z).

**Waits on** PR 21542 (axioms, branch `claude/aether-from-strands-2026-12-29`).

**Done.** ∅ (`\emptystrand`) and ◯ (`\unknot`) on every page except those of PR 21542; notation table rows; "the vacuum" = ∅, ◯ = "the vacuum loop"; reviews of 105 results carried over by the owner's tap.

**Next steps, once 21542 is merged.**
1. Merge main into the branch (about 22 pages overlap). Outside tikz write `\emptystrand` where 21542 writes `\varnothing` for the unit. Keep ∅ as the empty set in `component-vacuum-sheaf`.
2. In `introduction/intro-named-choices`, rows N18 and N24: unknot as ◯, and "unknot vacuum" becomes "vacuum loop".
3. Regenerate the index: `bun run folio-assistant-sci/pipeline/generate-index.ts quantum-observable-universe --out notation/definition-index.md --headings h2`, then `bun scripts/gen-volume-indices.ts`.
4. Fresh independent review of `prop:quantum-ideal-gas-law` (words changed, `agreement:stale`) and of any other page the completeness ratchet lists. The owner's carry-over covers only the 105.
5. Run `scripts/kg-update-check.sh`, the result-completeness ratchet, `scripts/paper-preflight.sh` and the strangler ratchet; open one PR, ready for review.

**Also open:** PR 21537 (index of definitions, ready, waits for the merge manager).
