---
name: knot-tower-fold-ribbon
description: 2026-12-03 Tait-graph tower lemma + q-tetrahedron fold-chain ribbon (issue #11066, PR #11067), Lean sorry-free
metadata:
  type: project
  modified: 2026-12-03T19:58:26.017Z
---
Thread "knot operators on graph k-tower" (2026-12-03). Issue #11066, PR #11067, branch claude/project-thread-9pjwxe.
- Lean: QOU/BraidsAndKnots/TaitGraphTower.lean (stabilisation adds one loop/pendant edge; dets; conjecture class PatchNetworkReadout) and QTetFoldRibbon.lean (rotation-glued q-tet chain alternates orientation; shared faces = strip with hinges; readout σ_{t mod 2}^{(-1)^t} gives (σ0σ1⁻¹)^m: fig-8 det 5, Borromean det 16, all even chains amphichiral). Both sorry-free.
- Open: readout "hinge side = slot, orientation = sign" is a chosen dictionary, not forced by corpus.
- Owner ruling: interaction stated as electrical-network gluing only, no physical claim (in owner-rulings.md).
- PR #11081 (beta-decay folding word) is stacked on #11067 and imports QTetFoldRibbon; keep FoldingWord, FoldStep, readout, ruleQ, ruleQFold, ruleQ_add_two, borromeanFold names stable. It adds conjecture class C-FW1 FoldSlotShift.
See [[algebra-dispersion-survey]].
