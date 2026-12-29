---
# qou-axsp
title: 'Axiom split: fundamental strand; degree three is a theorem'
status: in-progress
type: task
priority: high
tags:
    - axioms
    - coordinate-free
created_at: 2026-12-29T16:40:00Z
updated_at: 2026-12-29T16:40:00Z
parent: qou-x2v3
---

**Done.** Owner rulings of 2026-12-29 (15:21:23Z, 15:22:01Z, 15:30:57Z, 15:41:15Z; "go ahead and implement those changes and merge", 15:39:02Z; "Yes, all three", 15:41:17Z), rows in `docs/coordination/owner-rulings.md`.
- PR #21546: a Noetherian ring of first derivatives on three or more letters forces degree at most three.
- PR #21557: fundamental strand (volume form, N0, W2, W3); universe = N1, W0, W1 and V of degree two; Volume II adds a second strand W bigger than V. Degree three, rank three and non-self-duality of W are results.
- PR #21558: `rem:sm-new-observations` and the restated table of assumptions.

**Waits on.** The merge steward, in this order: #21542, #21546, #21515, #21525, #21557, #21558. All open and mergeable at 16:36Z; none merged.

**Next step.**
1. When #21515 lands: retarget #21525 from `claude/forces-and-sectors-2026-12-29` to `main`, label it `ready-to-merge`, keep its branch (#21541 is stacked on it). #21541 and #21544 are not covered by the owner's merge tap.
2. When all six are in: tell the thread that renames Volume II; it then moves the general parts of five chapters to Volume I.

**If one conflicts.** Merge `main` into the head, no rebase.
- `docs/coordination/owner-rulings.md`: keep the rows of both sides.
- `notation/*index*.md` and `.jsonld`: regenerate (`generate-index.ts quantum-observable-universe --out notation/definition-index.md --headings h2`, then `gen-volume-indices.ts`; `scripts/kg-update-check.sh`). A checkout without the Mathlib fork drops about 90 Lean links from the definition index: keep those rows from `main`.
- The three definition pages: #21557's text wins over #21542's.
- Then run `strangler-ratchet-diff.py --fast`, `paper-preflight.sh`, `kg-update-check.sh --check`.

**Open, not started.** Independence of V and W is an assumption: "bigger than V" is not shown to give it. For degree three or more no relation between the coform and the volume form is asked.
