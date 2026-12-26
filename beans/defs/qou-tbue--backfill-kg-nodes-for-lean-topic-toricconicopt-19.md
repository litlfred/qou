---
# qou-tbue
$schema: bean/1.0.0
title: Backfill KG nodes for Lean topic ToricConicOpt (19 modules)
status: completed
type: task
created_at: 2026-11-28T20:58:31Z
updated_at: 2026-12-26T08:00:00Z
parent: qou-qm2d
---

Library modules in topic `ToricConicOpt` with no block in the paper: 19 need a block, 0 already covered (measured 2026-11-28). List them with `python3 -I scripts/lean-kg-coverage.py --topic ToricConicOpt`. Definition of done and conventions: parent epic qou-qm2d.

## 2026-12-26 08:00Z — claimed (thread "Drain work items on epics")
Re-measured on main: 22 modules with no block. Triage first (helpers vs blocks), then the blocks go on a card for the owner.

## 2026-12-26 08:20Z
Triage: /mnt/project-files/kg-backfill-2026-12-25/toric-conic-opt-triage.md. 3 already backed through block siblings (ElectricalCollisionSaddle, FusionResonance, NuclearChamberGS), 1 broken ref (rationalized-dual-slack-certificate names the wrong namespace for SymmetryReducedDualCertificate), 3 helpers (ConcaveOnSum, MatrixFarkasInstance, LPDuality), 15 need blocks. Owner card cmsg_01CLiYvjTLE97k3bqmy2GDQMJdGYtxpNy3MM987EgiRgFX.

## 2026-12-26 08:45Z
Carl tapped "Write all 15, fix the broken ref" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMJdGYtxpNy3MM987EgiRgFX). PR https://github.com/litlfred/qou/pull/19648 adds the 15 blocks and relinks rationalized-dual-slack-certificate. Helpers (no block): ConcaveOnSum, MatrixFarkasInstance, LPDuality; ElectricalCollisionSaddle, FusionResonance, NuclearChamberGS backed via content siblings. Done when 19648 merges.

## 2026-12-26 09:10Z — follow-ups from the 19648 review
- Tait cap attainment for A = 1,2,3,7,9,10,11 proved in Lean: PR https://github.com/litlfred/qou/pull/19657. After 19648 and 19657 merge, extend part 2 of prop:tait-cap-upper-bound to every A <= 12.
- Strong duality appears twice: lean/QOU/MassTheory/OperatorSelectionStrongDuality.lean (ring-first restatement; imported by QOU.lean and by the sibling .lean in open PR 19511, qou-zyed, from the thread "Fill in Lean for the Vol drain beans") and lean/ToricConicOpt/OperatorSelectionStrongDuality.lean (backs the new block prop:lp-duality-hypothesis-iff-bounded in 19648). Neither file was changed. Consolidate after 19511 and 19648 merge: one file imports the other, and the retired copy goes to fsh-guts with the owner's consent.

## 2026-12-26 09:35Z
#19648 merged. #19657 (Tait cap attainment, Lean only) marked ready; strangler diff clean. Remaining: after 19657 merges, extend part 2 of prop:tait-cap-upper-bound to every A <= 12; strong-duality consolidation after 19511 merges.

## 2026-12-26 13:40Z — completed
All PRs merged (19648, 19657, 19701). Follow-up: consolidate the two OperatorSelectionStrongDuality modules after PR 19511 merges (noted above).
