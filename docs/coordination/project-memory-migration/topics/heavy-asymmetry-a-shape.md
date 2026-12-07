---
name: heavy-asymmetry-a-shape
description: 2026-12-06 which term carries heavy asymmetry A-shape error; PR 12345, issue 12338
---
- Probe computations/probes/heavy_asymmetry_a_shape/, audit docs/audits/2026-12-06-heavy-asymmetry-a-shape.md. Coulomb col = corpus c=q0^2; ladder a_kin=11.673 (leftover heavy -20..-25, not -38 which used a_kin 8.025).
- A-shape loss of model c2*A (16-40 -> 151-250, 28 MeV): tets ~half, faces ~third, edges ~7%. Cusp (6.4x AME) is cell-made; Coulomb has no |Tz| part.
- Coulomb c=0.829 (cited, not derived) removes 22-45% of leftover. Weyl Dirichlet (BC sign not derived) right sign, 26-28% at A>=91, falls with A while leftover doesn't; Neumann wrong sign. Prereg P2, P4 failed.
- Trap: mp.findroot counts nonexact; use Cardano. My first "green" audit was on an unmerged tree.
- Next: derive why mixed 2-proton tets/faces vanish at fixed Tz for A>=91 (placement, qou-o16c).
