---
# qou-7crn
$schema: bean/1.0.0
title: 'Wenzl branching recursion: close branching_recursion field'
status: todo
type: task
priority: normal
tags:
    - lean
    - reorg-2026-10-04
created_at: 2026-08-24T06:35:58Z
updated_at: 2026-12-27T05:06:32Z
parent: qou-0cyu
---

WenzlAOperator.branching_recursion in OperatorValuedCombiner.lean. Check if WenzlBridgeConcrete provides the needed recursion.

### Progress Update (Round 67 — PR litlfred/qou#8346)
- **PR:** https://github.com/litlfred/qou/pull/8346 (`2c3a7bfb0c79ccd01acb2c398dcf5d428cbb2d13`)
- **Lean 4 Module:** `QOU.Foundations.ProjectorBranchingThreeRowCornerDeletionGenerictyEquivalenceQuotientPairingDiagonalTrace` (`LEAN_EXIT=0`, `0` warnings, `0` `sorry`, `0` `axiom`, `0 CRITICAL, 0 major, 0 advisory` across all 6 directory-mode static vacuity & borrowed-name audits)
- **Numerical Probe & Witness:** `computations/probes/projector_branching_three_row_corner_deletion_genericity_equivalence_quotient_pairing_diagonal_trace_probe.py` & `computations/probes/projector-branching-three-row-corner-deletion-genericity-equivalence-quotient-pairing-diagonal-trace.witness.json` (`COMMIT1 = cb6750d2375a33fa0ecc4e3b1af425657b51686d`, `scriptHash = fc06654c2e67`, `allPassed = True`, `dps = 80`)



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-07 — Wenzl-weight audit (thread "Write the Markov trace as weighted characters", branch claude/project-thread-b83pp0)
The Markov trace as a Wenzl-weighted character sum is proved on main at every z: `SeminormalRep.ocneanuMarkovTraceEveryZ` (tr = wtraceW (ocneanuWeight q z)), uniqueness `eq_ocneanuWtrace_of_markov`, Wenzl lattice `ocneanuWeight_wenzlZ`, gl_d case `JimboGL.jimboTrace_eq_wenzl`. New on the branch (sorry-free, standard axioms, preregistered in docs/audits/2026-12-07-markov-row-weight-prereg.md): `RowColumnWeight.ocneanuWeight_row` [k]!·w_(k) = Π_{j<k}(1+zq[j]_{q²}), `ocneanuWeight_col` (z ↦ h−z), `wenzlWeight_row` (level d), and `CableSymmetriser.tr_symL_eq_rowWeight` tr(SymL 0 k) = [k+1]!·w_(k+1) on H_∞ at every z.
NOT closed by the Wenzl weights. `WenzlAOperator.branching_recursion` is the nucleon combiner recursion `combinerValue (A+1) = lrWeight A · combinerValue A`; the class docstring says the missing instance IS the conjecture. The Wenzl weights are explicit (above) but they do not supply `combinerValue`. Keep open; re-scope to the combiner conjecture.


## 2026-12-22, backlog lane 2 (evening)

Claimed by backlog lane 2 (evening): measuring the branching_recursion field against sum_addable_wenzlWeight and the seventeen-result branch.


## 2026-12-22, backlog lane 2 (evening)

Claim released. This item duplicates qou-qkev. `WenzlAOperator.branching_recursion` is the statement of conj:operator-valued-combiner-convergence, and the block text says it "is not proved and enters only as a hypothesis". qou-qkev tracks that conjecture and records that w(A) and lambda(A) need definitions from the owner first. The Wenzl weights do not supply it (note of 2026-12-07 above). Suggestion: close this one in favour of qou-qkev.



## 2026-12-27 05:08Z
Not dispatched: it duplicates qou-qkev, per the note of 2026-12-22. It needs the owner's definitions of w(A) and lambda(A).
