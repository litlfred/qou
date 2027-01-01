---
# qou-cvcl
$schema: bean/1.0.0
title: Complex volume as a Rogers dilogarithm for compact hyperbolic manifolds
status: completed
type: task
priority: normal
created_at: 2026-12-27T23:43:05Z
updated_at: 2026-12-28T02:23:37Z
parent: qou-rtxm
---

Closed case of `thm:complex-volume-cusped` (bean qou-cvng): for a compact oriented hyperbolic 3-manifold M, i(Vol + i CS) is a value of the Rogers dilogarithm on the extended Bloch group.

Plan: take S = the free orbit of one ideal point that no element of the group fixes. An integral fundamental cycle of M gives a cycle of ideal tetrahedra with vertices in S (`d_labels_mem_rel`). New point: a translate of an ideal tetrahedron can meet a compact set infinitely often, so `CuspSystem.exists_degree` does not apply. Its count is finite almost everywhere, because the volume of a tetrahedron is finite. Compare the count with the one of the straight cycle through the prism (`Geom.Ideal.vol_push`) to get degree 1 almost everywhere. Then `DevelopedGluing.exists_extendedClass` applies, since it needs only a well-formed gluing and `HasDegree`.

## Done when
The theorem is proved in Lean for compact M, the block covers every hyperbolic 3-manifold of finite volume, and the citation of neumann2004 is attribution only.

2026-12-28: compact case proved in Lean (exists_idealCycle, exists_rogers_eq_complexVolume without the hypothesis hnc). Goes into PR 21086 (issue 21048) as one theorem thm:complex-volume-finite-volume, after checks. Session session_01Qmmkt7PMZNBmBucEeLrTrE.

2026-12-28: pushed to PR 21086 at 3915a4d777 together with the cusped case. Ratchets 0 findings, KG check and preflight pass. Waiting for the owner's card.



## 2026-12-28 00:47Z
The complex volume formula is proved in Lean for every finite-volume hyperbolic 3-manifold, compact or cusped. It is in litlfred/qou#21086, which waits on the owner's card. Close this bean when that PR merges.

2026-12-28 01:06Z: litlfred approved the merge of litlfred/qou#21086 (head 3915a4d777); handed to the merge thread.

Merged in PR 21086 (01:30Z, 2026-12-28): closed manifolds are included.
