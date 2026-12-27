---
# qou-geo1
$schema: bean/1.0.0
title: 'Bring geometry: one page joining the cover, the cone, the sphere and the Podleś sphere, square by square'
status: todo
type: task
priority: high
tags:
    - bring-geometry
created_at: 2026-12-27T04:20:00Z
updated_at: 2026-12-27T04:20:00Z
parent: qou-geoc
---

The paper has the pieces on separate pages: the cover SL₂(ℝ)~ → UT(Σ₄) → Bring, the deformed cone {det M = ε} → SL(2,ℂ) ⊃ SU(2), the degree-3 map Bring → ℙ¹, and the Podleś sphere. No page says how they fit.

What is known (by hand in the notes, unless a Lean name is given):
- One quaternion algebra A = (−1, φ) over ℚ(√5) sits behind both sides. At one real place its norm-one units 𝒪¹ give Bring's triangle group in SL₂(ℝ). At the other real place they have dense image in SU(2).
- 𝒪¹ and the binary icosahedral group 2I meet only modulo √5, as a fibre product over SL(2,𝔽₅).
- S₅ preserves the SU(2) real form of the cone and does not preserve SL₂(ℝ) (audit 2026-12-04-bring-su2-weyl-deformation-duality, R9 and R10).
- **Missing:** a map of spaces between the finite action on the cone or sphere and the infinite triangle group on the cover. Only the group-level join is known.

Notes of 2026-12-27: `/mnt/project-files/proton-twelve-2026-12-27/` (`joint-diagram.md`, `bring-tiling.md`, `pre-archimedean.md`, `reeb-charge.md`).

## Done when

Each square of the diagram is marked proved, cited, reading, q = 1 only, or does not commute, with its source; and the missing map of spaces is either constructed or shown not to exist.
