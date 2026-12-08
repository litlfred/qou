---
# qou-juz3
$schema: bean/1.0.0
title: 'Infra: Markov trace uniqueness + Wenzl embedding'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-04T01:39:43Z
updated_at: 2026-12-07T08:30:00Z
parent: qou-rtxm
---

Blocks: prop_rigid_monoidal_structural_gap_invariance (1), markov_trace_recursive_reducer (1), delta_q_decoration (1). Need Jones Markov-trace uniqueness [jones1985] + Wenzl block decomposition [wenzl1988].

## 2026-11-16 — Markov Trace Uniqueness & Wenzl Block Weights (`QOU.Foundations.ConventionDFrobeniusMarkovTower`, PR #8166)
- Formalized `markovCosetEval`, `markov_trace_unique_on_coset_tower`, and `wenzl_two_block_weights_unique` in `folio/quantum-observable-universe/lean/QOU/Foundations/ConventionDFrobeniusMarkovTower.lean` (pure Lean 4 core, generic `CommRingOps R` per §7c, `0` `sorry`, `0` warnings, `0` vacuity audit hits; wired into `QOU.lean`).
- Commit: `246ab0f17af473b433e680ddc0223712e5c0d13c` | PR: `https://github.com/litlfred/qou/pull/8166`
- Kept at `status: in-progress` per merge-manager protocol.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-07 — Wenzl-weight audit (thread "Write the Markov trace as weighted characters", branch claude/project-thread-b83pp0)
The Markov trace as a Wenzl-weighted character sum is proved on main at every z: `SeminormalRep.ocneanuMarkovTraceEveryZ` (tr = wtraceW (ocneanuWeight q z)), uniqueness `eq_ocneanuWtrace_of_markov`, Wenzl lattice `ocneanuWeight_wenzlZ`, gl_d case `JimboGL.jimboTrace_eq_wenzl`. New on the branch (sorry-free, standard axioms, preregistered in docs/audits/2026-12-07-markov-row-weight-prereg.md): `RowColumnWeight.ocneanuWeight_row` [k]!·w_(k) = Π_{j<k}(1+zq[j]_{q²}), `ocneanuWeight_col` (z ↦ h−z), `wenzlWeight_row` (level d), and `CableSymmetriser.tr_symL_eq_rowWeight` tr(SymL 0 k) = [k+1]!·w_(k+1) on H_∞ at every z.
Both halves are proved: uniqueness `HeckeCoset.markovTrace_unique` (level-free, every z) and the Wenzl block decomposition above. The three blocks this bean listed as blocked: `prop_rigid_monoidal_structural_gap_invariance` and `markov_trace_recursive_reducer` no longer exist in the corpus; `delta_q_decoration` does not cite this bean's missing input. Completed.
