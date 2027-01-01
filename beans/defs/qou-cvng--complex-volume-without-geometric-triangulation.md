---
# qou-cvng
$schema: bean/1.0.0
title: Complex volume = Rogers dilogarithm for cusped manifolds without a geometric ideal triangulation
status: completed
type: task
priority: normal
created_at: 2026-12-27T22:21:53Z
updated_at: 2026-12-28T02:23:37Z
parent: qou-rtxm
---

thm:complex-volume-rogers is proved for manifolds glued from geometric ideal tetrahedra. Neumann (2004) states it for every hyperbolic 3-manifold of finite volume. The existence of the invariant is now proved in that generality (qou-ffex, issue 21008). Missing: ideal triangulations with flat or negatively oriented tetrahedra (every cusped manifold has one, by Epstein-Penner and a subdivision of the cells), the fundamental cycle in place of the tiling, and the compact case. Pages that keep the citation for this case link to thm:complex-volume-rogers.

2026-12-27: claimed by the part-1 thread, issue #21048, with the plan. The geometric tiling is used in three places only: sum_wint_tiling, exists_vertexSystem, Surgery.re_complexVolume.

2026-12-28: PR 21086 now holds one theorem for all manifolds of finite volume (thm:complex-volume-finite-volume), head 3915a4d777. Waiting for the owner's card.



## 2026-12-28 00:47Z
The complex volume formula is proved in Lean for every finite-volume hyperbolic 3-manifold, compact or cusped. It is in litlfred/qou#21086, which waits on the owner's card. Close this bean when that PR merges.

2026-12-28 01:06Z: litlfred approved the merge of litlfred/qou#21086 (head 3915a4d777); handed to the merge thread.

Merged in PR 21086 (01:30Z, 2026-12-28): the complex volume theorem holds for every finite-volume hyperbolic manifold, with a complete Lean proof.
