---
# qou-geo1
$schema: bean/1.0.0
title: 'Bring geometry: one page joining the cover, the cone, the sphere and the Podleś sphere, square by square'
status: completed
type: task
priority: high
tags:
    - bring-geometry
created_at: 2026-12-27T04:20:00Z
updated_at: 2026-12-27T06:20:00Z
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

## Verdict, 2026-12-27

**The missing map of spaces exists.** It goes through the smoothing X of the cone: boundary UT(Σ₄), inside SL(2,ℂ), and X/± is the Clebsch cubic surface without Bring's curve. The map UT(Σ₄) → SU(2) kills the triangle group and has degree 0, and every S₅-map there has degree 0. Only at q = 1. Table of squares in §1 of `/mnt/project-files/bring-geometry-2026-12-27/how-cover-and-sphere-meet.md`. Lean and note are written; the pull request waits for litlfred.

## Pull request, 2026-12-27

[PR 20477](https://github.com/litlfred/qou/pull/20477) carries the Lean, the scripts and the note `docs/audits/2026-12-27-bring-cover-meets-sphere.md`.

## Merged, 2026-12-27

[PR 20477](https://github.com/litlfred/qou/pull/20477) is on main. The map of spaces is constructed and the squares are marked in §1 of `docs/audits/2026-12-27-bring-cover-meets-sphere.md`. The steps by hand (the smoothing, its boundary, the Clebsch surface) have had no second reader.
