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
updated_at: 2027-01-01T05:05:00Z
parent: qou-tcg1
---

Ruling (2026-12-28, volume-structure card option C, then the follow-up card A+B via swarm manager): the 17 QOU-specific network modules belong to the paper as `QOU.Electrical.<name>`, but stay at their old paths (`MathlibExt/Electrical/`, `ToricConicOpt/ElectricalCollisionSaddle`) until each is clean, so the paper's strangler baselines never grow. Recorded in `scripts/lean-placement-plan.py` `PAPER_MODULES` and `folio/lean-electrical-networks/structure.md` §"Assigned to the paper". PR #21091 (commits 71c36b5370, 350d13a2e1).

Measured when moved into `QOU/Electrical/` (strangler-ratchet-diff vs origin/main a531120392): ten files become new `pre-transcription` crossings:
CartanMaxwellContinuumLimit (stage 4), ConstructiveStrataClassification (4), ElectricalCollisionSaddle (4), FacetSqrt3Flip (4), FacetStellarCotan (4), MarkovKron (3), MarkovKronBlock (3), MarkovKronLadder (3), TetFlipWindow (4), TopologicalFoldingRebound (4).
Under `QOU/Transcendental/Electrical/` instead: `transcendental-per-theorem` (counts 4 to 29) and `matrix-use` (CartanMaxwell 51, ConstructiveStrata 19, CollisionSaddle 18, TetFlipWindow 8).
The other seven (DiracConeCount, DiracConeGoldenRule, DiracConeAbsorbance, HoneycombGapless, DoubletChargeTrace, FacetBrocardSpiral, FacetSqrt3FlipEnergy) cross nothing and can move now.

Done when: each of the 17 lives under `QOU/` (or `QOU/Transcendental/`) with strangler-ratchet-diff clean, importers rewritten, ledgers re-keyed (`scripts/lean-move-theme.py rekey_ledgers`), and `PAPER_MODULES` emptied. Per file: restate over a generic ring / End, or split the analytic step into one Transcendental statement; never grow a baseline.


## 2026-12-28T03:52Z claimed by slice 4 (thread cmsg_011bkBLBMGfXd4kzKFRJBWKuSqZmVrmeCzQBd6t8sw8WCJ, branch claude/project-thread-ss4mbr, on top of #21091)


## 2026-12-28 measurement (slice 4)
- 7 crossing-free modules moved to QOU/Electrical on PR 21168 (stacked on 21091); strangler diff clean vs 21091 head.
- Held 10, tested with MarkovKronBlock: into QOU/Electrical = pre-transcription crossing (0 -> 3); into QOU/Transcendental/Electrical = transcendental-per-theorem crossing (0 -> 4). No destination is free.
- Causes: MarkovKron x3 carry a genuine conditional expectation `E : A →ₗ[k] B` (unbundling it would be a strangler dodge). TetFlipWindow, CartanMaxwell, ConstructiveStrata, ElectricalCollisionSaddle use Matrix as subject matter. FacetSqrt3Flip / FacetStellarCotan are T4 only via [Field]/field_simp but carry ~320 inverses and division in their defs (ring-first restatement = ~1,200-line rewrite). TopologicalFoldingRebound: Field + LinearMap.
- Owner card raised in thread "Drain stability beans, slice 4 of 5" on how to proceed.

## 2026-12-28 05:20Z (slice 4): A+B
- FacetSqrt3Flip restated over a commutative ring (quotients as `Ring.inverse`, `p, n, m` units) and moved to `QOU/Electrical/`; strangler-ratchet-diff vs 350d13a2e1 clean on all 16 ratchets. PR #21168, commits a830398af4, c546b2a364.
- FacetStellarCotan restated over a commutative ring (divisors as units; grind plus two linear_combination certificates from computations/probes/facet-q-spiral/stellar_cotan_ring_certificates.py) and moved to `QOU/Electrical/`; strangler diff clean, KG check PASS. Commit a5a2feeab7.
- The other eight are held in bean qou-en18 with the reason for each.

## 2027-01-02 (slice 4): Train 8 hold addressed on #21168 (3f9f366512)
Main had already rewritten FacetSqrt3Flip/FacetStellarCotan over CommRing at the old path; merge keeps main versions as pure renames (deletion guard OK), drops this branch duplicate rewrite, leaves plan JSON and base-ring-exceptions identical to main, adds Electrical to BP009 approved dirs (owner card 2026-12-28 option C). Strangler diff clean.

## 2027-01-02 11:50Z
PR 21168 closed; its move landed on main via Stale Lean Cleanup Train 20 (#22854). The nine modules now live in QOU/Electrical on main. Remaining held modules: bean qou-en18.
