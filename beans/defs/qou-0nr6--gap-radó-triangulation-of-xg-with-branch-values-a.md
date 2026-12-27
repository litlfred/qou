---
# qou-0nr6
$schema: bean/1.0.0
title: 'GAP: Radó triangulation of X/G with branch values as vertices (yslf step 1)'
status: completed
type: task
priority: low
tags:
    - mathlib-gap
    - bring-foundations
created_at: 2026-11-27T22:05:08Z
updated_at: 2026-12-27T11:45:00Z
parent: qou-6qbv
blocking:
    - qou-yslf
---

Split out of qou-yslf on 2026-11-27. Every compact Riemann surface (here X/G) has a finite triangulation, refinable so a given finite set (the branch values) are vertices. Radó 1925; Mathlib has no triangulations of surfaces. Also needed: the combinatorial Euler characteristic equals 2 - 2g for the analytic genus g (surface homology, also absent from Mathlib). Open. No axiom or class may stand in for it.



2026-11-27: now a BACKUP route. By owner ruling (map-first) the chi = -6 chain starts from the finite Bring map (QOU/BringsSurface/BringMapChain.lean) and the smooth surface is a model of the map, so the chain does not need this bean.


## 2026-12-27 progress (thread "Prove Radó triangulation in Lean")

Done, merged, sorry-free, axioms propext / Classical.choice / Quot.sound only, standalone Lean v4.32.2 package `tools/lean-rado`:
- PR #19785: every compact connected Riemann surface has a finite triangulation (`MathlibExt.Rado.nonempty_finiteTriangulation`).
- PR #20048: every second-countable connected Riemann surface, compact or not, has a locally finite triangulation (`MathlibExt.Rado.nonempty_triangulation`).
- The qou workspace is still on v4.24.0, so qou modules cannot import it yet.

Still open for THIS bean's scope:
1. Refinement so a given finite set (the branch values) are vertices. Not done.
2. Combinatorial Euler characteristic = 2 - 2g for the analytic genus. Not done (surface homology absent from Mathlib).

Extension beyond this bean (topological surfaces, no complex structure). Literature found 2026-12-27:
- mccorvie/classification-of-surfaces (Apache-2.0, Lean v4.32.0, Mathlib 81a5d25, head e3c7230, SF LEAN meetup, mostly model-autoformalized) claims a sorry-free Moise/Radó route: `moise_triangulation : Nonempty (GeometricTriangulation S)` for every compact connected Hausdorff topological 2-manifold with boundary. Its `adaptiveLocallyFiniteTriangleComplex` already gives a locally finite triangle complex on any open subspace; only the last step uses compactness, so the non-compact topological case may be close. Not yet built or axiom-checked here (about 207k lines).
- Cunningham, Zach, Friedl, ITP 2026 (abstract simplicial complexes and stellar subdivisions in Lean): no Radó, but stellar subdivision is the tool for item 1.

## 2026-12-27 branch values as vertices

PR #20552: `Triangulation.exists_vertices` (any finite set of points made vertices, by stellar subdivision; finiteness kept), `exists_triangulation_vertices`, `exists_finite_triangulation_vertices`, and `exists_finiteTriangulation_hasVertices`, the exact field of qou's `BranchTriangulable` class (PR #20427), for compact connected Riemann surfaces. Axioms propext / Classical.choice / Quot.sound.

Item 2 (Euler characteristic = 2 - 2g) is split to qou-ch2g. When #20552 merges, this bean's scope is complete; it stays open until then. The topological extension is not in this bean's scope (literature note above).

2026-12-27 PR 20552 merged 11:05Z (given points as vertices). Radó for Riemann surfaces is complete in tools/lean-rado (compact 19785, non-compact 20048, prescribed vertices 20552). The 2 - 2g item lives in qou-ch2g; topological surfaces without complex structure are not needed downstream (backup route). Completed.
