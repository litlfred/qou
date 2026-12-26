---
# qou-8imb
$schema: bean/1.0.0
title: Backfill KG nodes for Lean topic QOU.EightfoldWay (59 modules)
status: in-progress
type: task
created_at: 2026-11-28T20:58:29Z
updated_at: 2026-12-26T10:20:00Z
parent: qou-qm2d
---

Library modules in topic `QOU.EightfoldWay` with no block in the paper: 59 need a block, 12 already covered (measured 2026-11-28). List them with `python3 -I scripts/lean-kg-coverage.py --topic QOU.EightfoldWay`. Definition of done and conventions: parent epic qou-qm2d.

## Progress 2026-12-26 (thread "Derive why flavour picks conductor 7", via coordinator)

- Groups 8, 9, 10 merged: PRs #19645, #19644, #19643.
- Group 11 (obstruction class) and group 12 (CircleBundleBettiObstruction, MirrorSwapCompatibility, DualityIntertwinerIsHermitianForm; 5 blocks): reviewed, KG check passes; no PR yet, each waits on an owner card.
- No block needed for three modules: ObstructionArithmeticCore and RadiativeRemainders are helpers; SelfDualSectorConfinement only restates sym2-gate-self-dual-scope.
- Group 13 in drafting: USpinColemanGlashowLambdaSigma, Sym2AdjointSpinTwo, the meson 3×4 modules.

## Progress 2026-12-26 09:00Z (same thread, via coordinator)

- Group 13 (USpinColemanGlashowLambdaSigma, MesonThreeByFourCharacterization; 4 blocks): reviewed, KG check passes; no PR yet, waits on an owner card.
- No block for Sym2AdjointSpinTwo: restates sym2-adjoint-traceless-spin-two.
- Open small fix: the authorNote in eightfold-way/u-spin-coleman-glashow.ts says the Lean is over a Field with rational functions; it is over a CommRing and the results are polynomial.
- Group 14 next: PivotSplitOrder, SplitLeviPointedLine, JointVolumeForm.

## Progress 2026-12-26 10:15Z (same thread, via coordinator)

- Group 13 = PR #19720; group 14 = PR #19726.
- Group 15 (one remark on PivotSplitOrder) waits on an owner card.
- The pass over modules the paper cites is finished. DressedMassFromSubstrateSplit needs no block (flavor-dressed-mass-from-substrate-split states it).
- Next: sorting the ~80 modules the paper never mentions.

## 2026-12-26T14:02Z (thread "Write paper blocks for the physics clusters")

Physics clusters 8 to 11 are merged: PRs #19761, #19762, #19795, #19797. The Lean fixes found on the way are merged as #19794. The other clusters are with the thread "Derive why flavour picks conductor 7".
