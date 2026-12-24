---
name: kennelly-duality
description: 2026-12-03 Kennelly/star-triangle duality thread: issue #11105, PR #11113 (3 sorry-free Lean files), findings note
metadata:
  type: project
  modified: 2026-12-03T21:57:33.328Z
---
Thread "Kennelly / tetrahedron duals" (2026-12-03). Issue #11105, PR #11113 MERGED 2026-12-03 22:26Z.
Lean: MathlibExt/Electrical/{StarTriangleDuality,CellDiracDuality,TetFlipWindow}.lean.
Proved:
- Y-Δ commutes with duality via c ↦ 1/c.
- K4 is self-dual with opposite edges matched.
- The rotated crossing is the inverse crossing.
- The Dirac block swap on the dual.
- Every Pachner move = simplex ↔ complement, and the face-count changes follow (2→3: 0,1,2,1).
Reading only, not wired: 1→3 invariance of a state sum selects a Plancherel-proportional trace.
Notes: /mnt/project-files/kennelly-duality/findings.md. Related: [[q-tetrahedra-mockups]], [[tetra-fold-visualizer]].
