---
# qou-g2ph
title: 'Two-photon model: chiral and anti-chiral q-tetrahedra glued on a shared face'
status: in-progress
type: task
priority: high
tags:
    - graph-theory
created_at: 2026-11-29T19:45:00Z
updated_at: 2026-11-29T19:50:00Z
parent: qou-tpzf
---

Write-up: docs/audits/2026-11-29-bring-icosahedral-volume-options.md section 6. Lean: QOU/BraidsAndKnots/QTetrahedronChirality.lean. Proved: oriented face gluing forces chiral against anti-chiral; photon face selection {0,2,4} with 9 two-to-two channels; quantum integers are bar-invariant, so the 6j weight is blind to chirality and the twist is not; the 2-3 move keeps the boundary but changes the apex resistance from 2/3 to 2/5. Cited: TV = RT times mirror RT. Open, as items a to e in section 6: 6j values for the 9 channels, a twist-weighted chiral transfer, an invariant interaction count compared with the gamma-gamma count 3, Kron-exact transfer on the Bring tower, and the ILP as face-weight positivity. The physical reading is speculative and stays out of proofs.

Interface for item (f), from the Kirchhoff thread: MathlibExt.Electrical TriLevel, TriLevel.next, TriLevel.towerExact and KronTower.effRes_tower (StellarTower.lean); copy liftLevel from BringLiftedTower.lean for the icosahedron sphere. Two gaps remain. There is no 3D Kennelly lemma: eliminating a tetrahedron centroid gives a K4 mesh, which is exact only with matching edge shares. And nothing links the braid-relation current (electrical_braid in NonabelianKron.lean) to the TL/QTetrahedron side. Also, the tower is over an ordered field; over a ring there are only one-vertex steps.

## Progress 19:50Z
- **3D Kennelly lemma: proved.** QOU/BraidsAndKnots/StellarTetrahedron.lean, PR to the merge train. `star_mesh_equal`: a star with n equal legs w reduces to a mesh of conductance w/n (n = 3 is Kennelly's rule, n = 4 the tetrahedron). `stellar_tet_exact`: the 1→4 refinement (centroid legs w, each of the six edges reduced by w/4) Kron-reduces exactly back to K4 with conductance g. `refined_positive`: the refinement stays positive for 0 < w < 4g.
- **Consequence.** A q-ball is a triangulated sphere surface with inner tetrahedra. Refining it by 1→3 on faces (Kirchhoff thread, stellar_refine_exact) and 1→4 on cells gives a Kron-exact tower, so effective resistances between old vertices are the same at every level. The photon-to-photon transfer is then well defined at the limit, and the 2–3 move ambiguity is removed by fixing the refinement scheme. Still to check: doing both steps in one level. Cell centroids form an independent set, so eliminate them first, then the face centres. A shared face must be refined identically from both sides.
- **The braid-current to TL link exists in the corpus. The earlier "gap" was wrong.** QOU/GrobnerShirshov/ElectricalTL.lean (#10381, thread "Explore braid relations as graph rewrites") shows that the Lam–Pylyavskyy electrical relation u1(a)u2(b)u1(c) = u2(bc/D)u1(D)u2(ab/D), which is the star–triangle (Kron) move, holds in TL3(d) exactly when d = 0, or on the locus D = b. For a = b = c that locus is 1 + d a + a^2 = 0, the uniform Kauffman-bracket crossing. MathlibExt/Electrical/NonabelianKron.lean has `electrical_braid` (#10404). The Kauffman–Lins recoupling behind the q-tetrahedron 6j lives in the same TL algebra, with d = −(A^2 + A^−2). So braid relation, star–triangle and one Kron step are the same relation on that locus. Next: state it for the QTet face, and check whether the photon colour-2 channel lies on that locus.
