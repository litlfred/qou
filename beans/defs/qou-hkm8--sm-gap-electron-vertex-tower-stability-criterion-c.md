---
# qou-hkm8
$schema: bean/1.0.0
title: 'SM gap: electron-vertex tower-stability criterion C2 (g = 2 stable) (N-table F12)'
status: completed
type: task
priority: normal
tags:
    - sm-closure
created_at: 2026-12-13T12:23:50Z
updated_at: 2026-12-23T11:32:31Z
parent: qou-4iop
---

## Gap
The criterion selecting the stable vertex is chosen, not derived.

## Lean class / file
PR 14046

## What would discharge it
Derive C2 or name it. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
unowned

## Source
PR 14071 F12. Epic qou-4iop, milestone qou-htfv.

## 2026-12-13 — recorded as a chosen reading (thread "Fix SM bookkeeping beans")
C2 (charge part = centre projection in H_3 of the Markov conditional expectation) is a **chosen reading, not derived**: PR #14046 (open, preregistered, exact in Q(q), n = 3,4,5, scope a) states so itself. Under C2 the (σ₀,σ₁) vertex has F2 = 0 at every n, so g = 2 is tower-stable; a vertex touching a strand outside the electron gives F2 = −q/(q²+1)³. No anomaly derivation; CODATA not used. The N-table row F12 (PR #14071, open) tracks it as "Open". Naming it as an N-row of `intro-named-choices.md` is a content change put to the owner on a card in this thread; until then this bean stays open (rule 13a: the criterion is underived).

## 2026-12-13 12:44Z — owner ruling: name it
Owner tapped "Add N54 after 14046 merges" (card cmsg_011bkBLBMGfXd4kzKFRJBWKuXWj9dEfEoJc4r8ZV3rpuJo). N54 is taken (relabelled fit, ruling 2026-12-12), so the row is **N55**. Recorded in docs/coordination/owner-rulings.md (PR #14085). Next: after PR #14046 merges, add N55 to intro-named-choices.md (and move F12 in PR #14071's table to the N-row), then close this bean.

## 2026-12-13 12:53Z — number is N62
The register thread allocated N62 (N55–N58 to PR #14089, N59–N61 to PR #14095). Use N62, not N55.
- **Closed 2026-12-16T14:51:53Z:** Rebase-merged on `main` via PR `#15185` (`8a915ac474a`).

## 2026-12-19 — N69
The register thread allocated **N69** (N54 and N62 are used labels). PR #14085 (commit e824bccc88) adds the N69 row, points F12 at it, raises the count 14 → 15 via `named-choices-ratchet.py --update --admit`, places N69 as a root with no dependents, and records the ruling in `docs/coordination/owner-rulings.md`. Close this bean when #14085 merges.

## 2026-12-23: N69 narrowed (PR #18232)

Proved in Lean (`QOU/StandardModel/ElectronVertexChargePart.lean`): the form factors do not depend on the projection, and the second form factor of the electron vertex is zero for every trace and every number of strands. Still chosen: that the charge part commutes with `H_3` and keeps the trace against the shapes `(3)` and `(1,1,1)`. Audit: `docs/audits/2026-12-23-n69-charge-part-forced.md`.
