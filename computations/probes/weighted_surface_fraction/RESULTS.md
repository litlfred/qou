# Results: weighted surface fraction (bean qou-8d6i, lead 2)

Preregistration `PREREGISTRATION.md` (commit 1b491839f5), written before any number here. Run: `probe.py`, output
`probe.out.json`. One code bug was fixed before any result was read: the tetrahedron loop double-counted (unsorted
neighbour list; it gave a tetrahedron fraction above 1, which is impossible). Counts after the fix: A = 28, 65, 120, 200 have
(contacts, triangles, tetrahedra) = (96, 96, 23), (266, 292, 64), (532, 608, 135), (921, 1074, 245).

## Predictions

| prediction | outcome |
|---|---|
| W1 L1, L2 compile in Lean, sorry-free | holds (`QOU/Nuclear/WeightedSurfaceFraction.lean`; axioms propext, Classical.choice, Quot.sound) |
| W2 contact fraction reproduces the bean's float64 value | holds: distance 1.168 (bean 1.17) |
| W3 no weighting reaches the decoy 5th percentile | **fails**: the triangle-only corner reaches 0.836, below the 5th percentile 0.889 |
| W4 q-dimension points within 0.05 of equal weights | holds: largest gap 0.040 |
| W5 shape only, nothing wired | holds |

## Per-type shapes (distance to the band target; lower is closer)

| cell type | fraction at A = 28 / 65 / 120 / 200 | distance |
|---|---|---|
| contact | 0.571 / 0.682 / 0.739 / 0.768 | 1.168 |
| triangle | 0.429 / 0.562 / 0.633 / 0.671 | **0.836** |
| tetrahedron | 0.411 / 0.492 / 0.563 / 0.613 | 0.916 |

Named weightings (contact, triangle, tetrahedron): q-dimensions [2], [3], [4] at q0 0.922; [1], [2], [3] 0.909; integers
2, 3, 4 0.923; equal 0.949. Decoys 1/(1 + k A^(-1/3)), k log-uniform on [0.1, 10]: 5th / 50th / 95th percentile 0.889 /
1.576 / 1.899. Simplex (step 1/40): minimum 0.836 at the triangle corner, maximum 1.168 at the contact corner, as L2 requires.

## Reading

1. **The q-dimension weighting changes nothing that matters.** By L1 a single-type fraction is weight-free, and by L2 a
   weighted one stays inside the per-type hull. At q0 the q-dimensions sit within 4 % of the integers, so the named
   q-points land within 0.04 of the equal-weight point. None of them is below the decoy 5th percentile.
2. **W3 failed, and the failure is weak evidence.** The only point below the 5th percentile is the triangle-only corner,
   which is a best case over a scanned simplex, not a q-dimension reading. Post hoc (not preregistered): the best member
   of the decoy family itself reaches 0.865, at the range edge k = 10. The band target simply prefers the steepest
   softening on offer, and anything steep enough passes. Four bands cannot separate the candidates.
3. **Size and scale stay underived** (W5). This tests a shape against a four-point target read from AME. It supplies no
   coefficient, so nothing here can be wired.

Scope (a). The q-dimension variant of lead 2 is closed by L1 and L2: it cannot leave the per-type hull. The per-type
shapes themselves remain an untested reading of the surface softening, with no derived coefficient.
