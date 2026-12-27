---
# qou-fbit
$schema: bean/1.0.0
title: Backfill KG nodes for Lean topic QOU.InformationTheory (42 modules)
status: in-progress
type: task
created_at: 2026-11-28T20:58:30Z
updated_at: 2026-11-28T20:58:30Z
parent: qou-qm2d
targets:
    - 'rem:three-euler-characteristics'
    - 'rem:euler-characteristic-of-the-regular-representation'
---

Library modules in topic `QOU.InformationTheory` with no block in the paper: 42 need a block, 20 already covered (measured 2026-11-28). List them with `python3 -I scripts/lean-kg-coverage.py --topic QOU.InformationTheory`. Definition of done and conventions: parent epic qou-qm2d.

## 2026-12-26 09:50Z — claimed
Thread "Drain work items on epics". Triage first (helpers vs blocks), then the blocks go on a card for the owner.

## 2026-12-26 10:05Z
Triage: /mnt/project-files/kg-backfill-2026-12-25/information-theory-triage.md. 27 already backed, 5 helpers, 1 block (WeylCentre), 11 owner call (5 orphaned P-vs-NP scaffolds with opaque Prop atoms, PvsNPBoundary has P!=NP as True; 3 thin skein modules; EnergyLengthMap; GCTPerRankObstruction; QGLPolyJetAndBringGaugeBridges). Relink candidates: rem:three-euler-characteristics -> hhEuler_curve, rem:euler-characteristic-of-the-regular-representation -> hadamard_eq_neg_six_iff. Owner card cmsg_01CLiYvjTLE97k3bqmy2GDQM2h6iSGvSPCo2fXBen72Ejh.

## 2026-12-26 10:45Z
Carl tapped "1 block, retire 5 P-vs-NP scaffolds". PR https://github.com/litlfred/qou/pull/19735 (ready): lem:weyl-centre-scalar, remark refs, 4 scaffolds retired (bin 7ccb2a1591). PvsNPBoundary kept: lean.ref of p-vs-np-boundary (speculative-open-problems). Remaining 38 modules are helpers by the card. Done when 19735 merges.
