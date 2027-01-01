---
# qou-c8sz
$schema: bean/1.0.0
title: 'EPIC [Q-Drain-3]: §7c Generic-Ring Push, Hecke/Specht Foundations & Nakayama/Frobenius Algebra'
status: scrapped
type: epic
priority: high
created_at: 2026-11-23T20:55:46Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-stm0
blocking:
    - qou-xip2
targets:
    - 'def:confinement-level'
---

**Theme:** §7c Generic-Ring Push, Hecke/Specht Foundations & Nakayama/Frobenius Algebra
**Rationale:** Eliminates CharZero/R over-restrictions (§7c), reconciles qInt conventions, and closes 4T/Hecke/Frobenius coproduct & rank-5 Gram gaps.
**Child Beans (12):** `qou-bgq9`, `qou-73kb`, `qou-f3mc`, `qou-qint`, `qou-pbjv`, `qou-ltwg`, `qou-3exy`, `qou-aawz`, `qou-xapv`, `qou-6moa`, `qou-sw8n`, `qou-fadg`

### Prioritized Beans in This Batch
- **`qou-bgq9`** (`critical`, `in-progress`) — QFT-2 (math): 4T relations and the braid-to-chord-diagram jet (Drinfeld–Kohno / Kontsevich) *(Rule 13a: Rule 13a `stays open`/conjecture guard)*
- **`qou-73kb`** (`high`, `todo`) — CHAR-ZERO: audit which Specht CharZero hypotheses are load-bearing and which are proof artifacts
- **`qou-f3mc`** (`high`, `todo`) — GAP: Mathas 3.7 forward half -- the source''s selection rule for the inductive step is wrong; find a correct one *(Rule 13a: Rule 13a `stays open`/conjecture guard)*
- **`qou-qint`** (`high`, `todo`) — Reconcile the 8 q-integer definitions — `qInt` names two conventions *(Rule 13a: 0-instance classes: `QCollatz`)*
- **`qou-pbjv`** (`high`, `todo`) — Infra: Hecke algebra H_n(q) as braided monoidal category in Lean (n≥3) — τ-functor F1/F2 source
- **`qou-ltwg`** (`high`, `todo`) — M4 [Mathlib4 Infra]: General-n Iwahori–Hecke H_n(q), Hoefsmit/Murphy Bases, Ocneanu Markov Trace & Macdonald/Plancherel *(Rule 13a: 0-instance classes: `BraneTower, GBResidueSpectralSum, GradedTraceResidueSplit, HasPartitionFunction, HasQPlancherelCLT, HasRealAxisData`)*
- **`qou-3exy`** (`high`, `todo`) — M5 [Mathlib4 Infra]: Quantum Groups U_q(sl_N), Universal R-Matrix, Ribbon/Modular Categories & GPMT Modified Traces *(Rule 13a: 0-instance classes: `BarSymmetricDegreeDoubling, BraidRelation, BrunnianVassilievBridge, PivotalCategory, QuantumSu2Relations, RootOfUnityMTCTruncation`)*
- **`qou-aawz`** (`high`, `todo`) — GAP: is there a NON-TRIVIAL FrobeniusHopfData? the corpus only exhibits A = 1 *(Rule 13a: Rule 13a `stays open`/conjecture guard)*
- **`qou-xapv`** (`high`, `in-progress`) — GAP: which Frobenius coproduct does the framework fix (density u in m = |∫(u·ϱ)|)? *(Rule 13a: Rule 13a `stays open`/conjecture guard)*
- **`qou-6moa`** (`high`, `in-progress`) — DEFECT in AGENTS.md: markovWeights_eq_jones_of_threeRow_eq_zero is cited for its own HYPOTHESIS
- **`qou-sw8n`** (`high`, `in-progress`) — def:confinement-level is a FOURTH reading of J^bullet that no audit has, and it evades both exclusion routes *(Rule 13a: Rule 13a `stays open`/conjecture guard)*
- **`qou-fadg`** (`medium`, `todo`) — frobenius_admissibility_diagnostic reasons from a rank-6 Gram that is rank 5

### Worker Protocol
- Claim individual child beans via `beans update <bean-id> --status in-progress --body-append "Claimed by <branch> (YYYY-MM-DD)"`.
- Never mark a bean `completed` while an uninstantiated conjecture `class` or explicit `stays open` item remains (AGENTS.md Rule 13a).
- Enforce single-thread CPU caps (`LEAN_NUM_THREADS=1`, `nice -n 15`), zero float64 (`mpmath` >= 50-80 dps), and zero fitting.

Progress update (post-merge): Constructive Algebra Package A landed in PR #10734 (70b948354d4f) — retired Formal.lean heckeFormalGenerator_T_relation axiom + 2 opaques, de-opaquified dimLambda & jonesAt, and inhabited 7 [CommRing R] Hecke/Specht/KL carriers (HeckeCarrierInstancesAndFormalDischarge.lean); remaining epic/feature slices stay open.


## 2026-12-03 — parent repaired (stability hygiene, session_0151ZZJy1AVkFZ7kVUxgipSw)

Parent `qou-hksc` -> `qou-5vkl`. An epic's parent must be a milestone; the old parent `qou-hksc` is a session epic whose parent is the milestone `qou-5vkl`. Same rule as the owner-approved 2026-11-22 cleanup in `qou-w3yy` (nearest legal ancestor; orphans to a topical epic). No content change.


- 2026-12-22 (bean qou-ftqw, thread "Consolidate the milestone hierarchy"): owner tapped "Merge to 7 and re-home epics" on the card "Merge the qou milestones down to seven?".  Moved under qou-stm0.

## Triage Closeout (2027-01-01)

Status set to `scrapped`. Empty 2026-11-23 temporary swarm-batch index card (`Q-Drain-3`, 0 child beans parented here; parent session `qou-hksc` closed). Every still-open cited bean remains open under its real topical epic.
