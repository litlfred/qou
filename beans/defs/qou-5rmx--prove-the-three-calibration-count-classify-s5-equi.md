---
# qou-5rmx
$schema: bean/1.0.0
title: 'Prove the three-calibration count: classify S5-equivariant polarised Hodge structures on 2W'
status: todo
type: task
priority: normal
created_at: 2026-11-28T20:22:51Z
updated_at: 2026-12-15T05:30:00Z
parent: qou-2002
targets:
    - 'conj:calibration-cohomology-alignment'
---

Thread 'Prove the three-calibration count' (2026-11-28). Restates conj:calibration-cohomology-alignment non-vacuously. Lean: MathlibExt/RepresentationTheory/SymFiveStandard.lean (real Schur + invariant forms for the S5 standard rep), MathlibExt/HodgeTheory/EquivariantPolarisedPlane.lean (classification ≃ ℝˣ × ℍ, 3 real params; with a fixed equivariant real structure, 2). Finding: the count is 3 but the decomposition is (polarisation scale, Re τ, Im τ), not (scale, modulus, orthogonal meson scale): the meson scale is not an H¹ datum. Bridge H¹(Bring;ℚ) ≅ 2W queued in thread 'Build missing Mathlib topology infrastructure'. Branch claude/three-calibration-hodge-count-2026-11-28. Follows qou-tm3c.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 — Lean check on main 6fcf4f721e (milestone drain, batch D)
`MathlibExt/RepresentationTheory/SymFiveStandard.lean` gives the S5 standard representation's commutant and invariant form. The classification of S5-equivariant polarised Hodge structures on 2W is not in Lean. Stays open.
