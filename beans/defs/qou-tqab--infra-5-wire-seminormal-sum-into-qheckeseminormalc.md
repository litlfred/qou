---
# qou-tqab
$schema: bean/1.0.0
title: 'Infra 5: wire seminormal-sum into QHeckeSeminormalCharacterClosure + PieceASpechtCharacter downstream'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-13T15:53:23Z
updated_at: 2026-12-22T15:59:01Z
parent: qou-1oif
---


## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-07-14 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

### Progress Update (Round 67 — PR litlfred/qou#8346)
- **PR:** https://github.com/litlfred/qou/pull/8346 (`2c3a7bfb0c79ccd01acb2c398dcf5d428cbb2d13`)
- **Lean 4 Module:** `QOU.Foundations.ProjectorBranchingThreeRowCornerDeletionGenerictyEquivalenceQuotientPairingDiagonalTrace` (`LEAN_EXIT=0`, `0` warnings, `0` `sorry`, `0` `axiom`, `0 CRITICAL, 0 major, 0 advisory` across all 6 directory-mode static vacuity & borrowed-name audits)
- **Numerical Probe & Witness:** `computations/probes/projector_branching_three_row_corner_deletion_genericity_equivalence_quotient_pairing_diagonal_trace_probe.py` & `computations/probes/projector-branching-three-row-corner-deletion-genericity-equivalence-quotient-pairing-diagonal-trace.witness.json` (`COMMIT1 = cb6750d2375a33fa0ecc4e3b1af425657b51686d`, `scriptHash = fc06654c2e67`, `allPassed = True`, `dps = 80`)



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


- 2026-12-22 drum thread: closed with evidence. (1) QOU/BraidsAndKnots/QHeckeSeminormalCharacterClosure.lean on main (8e2a805994a) now has `character_closure` and `character_closure_wenzl`, proved from `SeminormalRep.eq_wtrace_of_markov`: every convention-D Markov trace equals the Ocneanu-weighted seminormal character sum. That is the wiring this item asked for. (2) PieceASpechtCharacter's identity, Σh² = Σc² + n² (`pieceA_hook_sq_eq_content_sq_add_n_sq`), is proved outright by the combinatorial route, so nothing downstream waits on the seminormal sum. The trace route there (`trace_centralC2_regular_rep`) still rests on the Specht-module bricks' straightening/spanning stubs (SpechtFinrankWired, OVTopAssembly). That is Specht-module work, not the seminormal sum, and belongs to those bricks' own items.
