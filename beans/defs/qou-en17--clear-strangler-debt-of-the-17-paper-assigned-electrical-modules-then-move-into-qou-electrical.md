---
# qou-en17
$schema: bean/1.0.0
title: Clear strangler debt of the 17 paper-assigned electrical modules, then move each into QOU/Electrical
status: in-progress
type: task
priority: normal
tags:
    - lean-hierarchy
    - strangler
created_at: 2026-12-28T03:50:00Z
updated_at: 2026-12-28T03:52:00Z
parent: qou-tcvs
---

Ruling (2026-12-28, volume-structure card option C, then the follow-up card A+B via swarm manager): the 17 QOU-specific network modules belong to the paper as `QOU.Electrical.<name>`, but stay at their old paths (`MathlibExt/Electrical/`, `ToricConicOpt/ElectricalCollisionSaddle`) until each is clean, so the paper's strangler baselines never grow. Recorded in `scripts/lean-placement-plan.py` `PAPER_MODULES` and `folio/lean-electrical-networks/structure.md` §"Assigned to the paper". PR #21091 (commits 71c36b5370, 350d13a2e1).

Measured when moved into `QOU/Electrical/` (strangler-ratchet-diff vs origin/main a531120392): ten files become new `pre-transcription` crossings:
CartanMaxwellContinuumLimit (stage 4), ConstructiveStrataClassification (4), ElectricalCollisionSaddle (4), FacetSqrt3Flip (4), FacetStellarCotan (4), MarkovKron (3), MarkovKronBlock (3), MarkovKronLadder (3), TetFlipWindow (4), TopologicalFoldingRebound (4).
Under `QOU/Transcendental/Electrical/` instead: `transcendental-per-theorem` (counts 4 to 29) and `matrix-use` (CartanMaxwell 51, ConstructiveStrata 19, CollisionSaddle 18, TetFlipWindow 8).
The other seven (DiracConeCount, DiracConeGoldenRule, DiracConeAbsorbance, HoneycombGapless, DoubletChargeTrace, FacetBrocardSpiral, FacetSqrt3FlipEnergy) cross nothing and can move now.

Done when: each of the 17 lives under `QOU/` (or `QOU/Transcendental/`) with strangler-ratchet-diff clean, importers rewritten, ledgers re-keyed (`scripts/lean-move-theme.py rekey_ledgers`), and `PAPER_MODULES` emptied. Per file: restate over a generic ring / End, or split the analytic step into one Transcendental statement; never grow a baseline.


## 2026-12-28T03:52Z claimed by slice 4 (thread cmsg_011bkBLBMGfXd4kzKFRJBWKuSqZmVrmeCzQBd6t8sw8WCJ, branch claude/project-thread-ss4mbr, on top of #21091)
