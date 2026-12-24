---
# qou-gws5
$schema: bean/1.0.0
title: "Prove that the Garoufalidis-Wheeler cocycle at S extends to the cut plane (OmegaSModular)"
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
created_at: 2026-12-22T21:05:23Z
updated_at: 2026-12-22T21:36:27Z
parent: qou-pcit
---

`OmegaSModular` (QOU/Transcendental/QCalculus/GaroufalidisWheelerPochhammerModuleReal.lean, statement as repaired on claude/cited-statement-repairs-9k2x) is the cited half of Garoufalidis-Wheeler Theorem 1.5: the ratio of q-Pochhammer products at S extends analytically in both variables to all tau off the negative real axis.

Route: Faddeev's contour integral in the symmetric variable b = sqrt(tau); its two shift equations; equality with the product by moving inside the strip towards +i infinity; continuation in z by the shift equation; Osgood's lemma for joint analyticity.

## Done when

`OmegaSModular` is a theorem with standard axioms.

Claimed 2026-12-22 by thread "Prove cited information and knot results in Lean" (lane R5-N7).

Proved with standard axioms: `Complex.Faddeev.exists_analytic_extension`, and `OmegaSModular` in the form of PR 17597 follows by one line (compiled against that branch). Patch in round5/omega-s-modular; card follows once PR 17613 is merged. With `JacobiTripleProduct` (PR 17615) this makes Garoufalidis-Wheeler Theorem 1.5 unconditional.

Merged to main in PR 17695.

2026-12-22: merged to main in PR 17695.
