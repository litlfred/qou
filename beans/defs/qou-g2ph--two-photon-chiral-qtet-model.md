---
# qou-g2ph
title: 'Two-photon model: chiral and anti-chiral q-tetrahedra glued on a shared face'
status: in-progress
type: task
priority: high
tags:
    - graph-theory
created_at: 2026-11-29T19:45:00Z
updated_at: 2026-11-29T19:46:00Z
parent: qou-tpzf
---

Write-up: docs/audits/2026-11-29-bring-icosahedral-volume-options.md section 6. Lean: QOU/BraidsAndKnots/QTetrahedronChirality.lean. Proved: oriented face gluing forces chiral against anti-chiral; photon face selection {0,2,4} with 9 two-to-two channels; quantum integers are bar-invariant, so the 6j weight is blind to chirality and the twist is not; the 2-3 move keeps the boundary but changes the apex resistance from 2/3 to 2/5. Cited: TV = RT times mirror RT. Open, as items a to e in section 6: 6j values for the 9 channels, a twist-weighted chiral transfer, an invariant interaction count compared with the gamma-gamma count 3, Kron-exact transfer on the Bring tower, and the ILP as face-weight positivity. The physical reading is speculative and stays out of proofs.

Interface for item (f), from the Kirchhoff thread: MathlibExt.Electrical TriLevel, TriLevel.next, TriLevel.towerExact and KronTower.effRes_tower (StellarTower.lean); copy liftLevel from BringLiftedTower.lean for the icosahedron sphere. Two gaps remain. There is no 3D Kennelly lemma: eliminating a tetrahedron centroid gives a K4 mesh, which is exact only with matching edge shares. And nothing links the braid-relation current (electrical_braid in NonabelianKron.lean) to the TL/QTetrahedron side. Also, the tower is over an ordered field; over a ring there are only one-vertex steps.
