---
# qou-sy41
$schema: bean/1.0.0
title: 'Cited result in Lean: Sauloy 2004, Proposition 4.1 (the Lie algebra sheaf of the Stokes sheaf is a vector bundle)'
status: completed
type: task
priority: normal
created_at: 2026-12-27T17:30:00Z
updated_at: 2026-12-27T20:40:00Z
---

Lane R5-N1 of the stabilization milestone (issue #17388). Claim `arxiv-math-0409393v1#proposition:4.1`, cited in `MathlibExt/RSZIsoformalInterface.lean`, rung not-extracted.

**Goal.** Ring-first where algebraic: sections of the sheaf are the holomorphic sections of the bundle of End^{>0}(M_0), and the flatness filtration is the one given by the grading by slopes.

**Done when.** The audit reports the claim as proved and the pull request is merged.

2026-12-27: Proved: sauloy_proposition_4_1 (standard axioms). Installing on branch claude/cited-results-sauloy-4-1 (local) and running the checks; then a decision card.

2026-12-27: proved (`sauloy_proposition_4_1`); 16 ratchets, KG check and paper preflight pass on base c619f61f64, head 2dc408444a. Patch in the project files under cited-results/sauloy-4-1; decision card posted.

2026-12-27: owner card tap 19:32:53Z, "Open it, merge when checks pass" (DR-3400). PR 20976 opened, head 59eb9b2651, handed to the merge steward. Close on merge.

2026-12-27: done. PR 20976 (head 59eb9b2651, DR-3400) merged to main at 20:16Z as b62506bfc3; the tagged theorem for Sauloy, Proposition 4.1, is on main.
