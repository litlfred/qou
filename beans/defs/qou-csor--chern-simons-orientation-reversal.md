---
# qou-csor
$schema: bean/1.0.0
title: 'Orientation reversal changes the sign of the Chern-Simons invariant'
status: completed
type: task
created_at: 2026-12-27T20:20:36Z
updated_at: 2026-12-27T22:34:13Z
parent: qou-rtxm
---

Issue #20998. Follow-on of qou-f8cs. The pages use without proof that CS changes sign under orientation reversal and depends on the manifold only up to isometry.

To do:
1. Complex conjugation on SL(2,C) carries IsComplexVolume G V to IsComplexVolume (conj G) (conj V), for every subgroup.
2. Conjugation by an element of SL(2,C) keeps V.
3. For a torsion-free group of finite covolume whose conjugate is conjugate to it, 2 CS = 0 modulo pi^2.
4. The pages that cite this.

2026-12-27: items 1 to 3 PROVED in Lean for every subgroup (IsComplexVolume.mirror, IsComplexVolume.translate, IsChernSimons.exists_add_eq, amphichiral). Item 4: prop:chern-simons-orientation and links on six pages. Branch claude/chern-simons-orientation-2026-12-27, on top of the branch of qou-f8cs.

2026-12-27: merged in PR #21004. IsChernSimons.exists_add_eq, IsChernSimons.amphichiral, IsComplexVolume.mirror and .translate.
