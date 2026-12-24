---
# qou-qua1
$schema: bean/1.0.0
title: 'Unify the two cited semisimplicity bridges: WenzlCriterion (genericity) vs SchurElementCriterion (Schur non-vanish) — one implies/consistent-with other via concrete schurElement'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-24T16:00:13Z
updated_at: 2026-12-22T15:59:01Z
parent: qou-59vq
---

### Progress Update (Round 67 — PR litlfred/qou#8346)
- **PR:** https://github.com/litlfred/qou/pull/8346 (`2c3a7bfb0c79ccd01acb2c398dcf5d428cbb2d13`)
- **Lean 4 Module:** `QOU.Foundations.ProjectorBranchingThreeRowCornerDeletionGenerictyEquivalenceQuotientPairingDiagonalTrace` (`LEAN_EXIT=0`, `0` warnings, `0` `sorry`, `0` `axiom`, `0 CRITICAL, 0 major, 0 advisory` across all 6 directory-mode static vacuity & borrowed-name audits)
- **Numerical Probe & Witness:** `computations/probes/projector_branching_three_row_corner_deletion_genericity_equivalence_quotient_pairing_diagonal_trace_probe.py` & `computations/probes/projector-branching-three-row-corner-deletion-genericity-equivalence-quotient-pairing-diagonal-trace.witness.json` (`COMMIT1 = cb6750d2375a33fa0ecc4e3b1af425657b51686d`, `scriptHash = fc06654c2e67`, `allPassed = True`, `dps = 80`)



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


- 2026-12-22 drum thread: closed with evidence. `SchurElementCriterion` is no longer a Lean declaration on main (8e2a805994a); it survives only in old audit JSON. Both bridges now follow from the same genericity hypothesis (q ≠ 0, not a root of unity). Semisimplicity: `isSemisimpleRing_hecke_generic` (HeckeSemisimpleGeneral.lean:88). Schur elements nonzero: `schurElt_ne_zero` (BraidKnotOctonion/HeckeSchurElements.lean:81), used with gen_of_notRootOfUnity in HeckeSchurOrthogonality.lean. The τ = Σ χ_λ/c_λ identification is in HeckeSchurElements. So the unification this item asked for holds through the shared hypothesis, and no separate class is left to reconcile.
