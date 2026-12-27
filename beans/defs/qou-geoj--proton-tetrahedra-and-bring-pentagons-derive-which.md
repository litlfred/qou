---
# qou-geoj
$schema: bean/1.0.0
title: 'Proton tetrahedra and Bring pentagons: derive which of the five coordinates is singled out'
status: completed
type: task
priority: high
tags:
    - bring-geometry
created_at: 2026-12-27T04:20:00Z
updated_at: 2026-12-27T04:25:00Z
parent: qou-geoc
---

Computed and by hand (`bring-tiling.md`, `joint-diagram.md` §7): there is an S₄-equivariant 2-to-1 map from the 24 pentagons to the 12 tetrahedra of the proton's manifold L12n2208, and Bring's 12 + 12 split matches the 6 + 6 split of the tetrahedra under A₄.
**Unstated choice:** the S₄ is the stabiliser of one of Bring's five coordinates, and nothing says which or why. Compare the choice of time coordinate in N64 and the basepoint rule in 2026-12-04-bring-su2-weyl-deformation-duality (D4 to D6).
Refuted: that covers separate the muon from the electron; that the proton or its S₃ orbifold is the figure-eight; that SL(2,ℂ) supplies the volume.
Related: issues #11034 and #11048, PR #20399.

Notes of 2026-12-27: `/mnt/project-files/proton-twelve-2026-12-27/` (`joint-diagram.md`, `bring-tiling.md`, `pre-archimedean.md`, `reeb-charge.md`).

## Done when

The singled-out coordinate is derived, or recorded as a named choice by litlfred.

## Result, 2026-12-27 (proton-twelve thread; by hand, group theory)

- **Not derivable from Bring's own structure.** The only subgroups of S₅ isomorphic to S₄ are the five point stabilisers (S₄ cannot act transitively on 5 points, since 5 ∤ 24), and they are all conjugate. Any rule built from S₅-invariant data gives an S₅-invariant set of coordinates, which is empty or all five. So no S₅-invariant structure of Bring's surface picks one. Something that breaks S₅ to S₄ has to be added.
- **It is the same choice as the basepoint rule D4** of `2026-12-04-bring-su2-weyl-deformation-duality.md`: the simplex-vertex basepoint (1,1,1,1,−4) has stabiliser S₄, the stabiliser of the coordinate carrying −4. So one named choice can serve both. N64's time-coordinate choice was not compared in detail.
- **Given the coordinate, the rest is canonical.** Stab(i) acts on the other four coordinates as S₄ on four points, and the proton's S₄ acts on its four cusps (three strands and the axis). Equivariant bijections between these are unique (the normaliser of S₃ in S₄ is S₃), and Aut(S₄) = Inn(S₄). So the four remaining coordinates match the four cusps uniquely up to the proton's own symmetry. **The singled-out fifth coordinate is not the axis.** The axis is one of the four.
- Status: waiting for litlfred to record it as a named choice, or for a structure outside Bring that breaks S₅.

## Ruling, 2026-12-27 04:22Z

Owner chose "One coordinate for all four" (PR #20440): this coordinate is the x_5 of N64, the D4 basepoint coordinate, the fixed fifth coordinate of the tetrahedral generation rays, and the proton match coordinate. The three strands and the axis are the other four.
