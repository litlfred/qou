---
# qou-68e1
$schema: bean/1.0.0
title: 'B5b: hook-length/content product identities (consolidate WenzlSchurElement.schurElement product form). [track5]'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-24T16:34:38Z
updated_at: 2026-12-22T20:50:00Z
parent: qou-59vq
---

## Progress 2026-11-17 (Round 65 — PR #8331)

- Formalized in `folio/quantum-observable-universe/lean/QOU/Foundations/CumulativeSwapCentralityTabloidTransitionCellProductFactorialCurlTrace.lean` (Lean 4.24.0, `0` `sorry`, `0` `axiom`, `0` warnings, `0` directory-mode static vacuity & borrowed-name advisories).
- 80-dps `mpmath` numerical witness stamped in `computations/probes/cumulative-swap-centrality-tabloid-transition-cell-product-factorial-curl-trace.witness.json` (`scriptHash = 9e4c62bb8c28`, `scriptCommitSha = 4331c3d6858037c7a16d08f2202e77af0fee8a52`, `HEAD = 69f8f329d2048eae2ceddcc8d14985dd544d587f`).
- PR: https://github.com/litlfred/qou/pull/8331 (`ready: 69f8f329d2048eae2ceddcc8d14985dd544d587f`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-07 — Wenzl-weight audit (thread "Write the Markov trace as weighted characters", branch claude/project-thread-b83pp0)
The Markov trace as a Wenzl-weighted character sum is proved on main at every z: `SeminormalRep.ocneanuMarkovTraceEveryZ` (tr = wtraceW (ocneanuWeight q z)), uniqueness `eq_ocneanuWtrace_of_markov`, Wenzl lattice `ocneanuWeight_wenzlZ`, gl_d case `JimboGL.jimboTrace_eq_wenzl`. New on the branch (sorry-free, standard axioms, preregistered in docs/audits/2026-12-07-markov-row-weight-prereg.md): `RowColumnWeight.ocneanuWeight_row` [k]!·w_(k) = Π_{j<k}(1+zq[j]_{q²}), `ocneanuWeight_col` (z ↦ h−z), `wenzlWeight_row` (level d), and `CableSymmetriser.tr_symL_eq_rowWeight` tr(SymL 0 k) = [k+1]!·w_(k+1) on H_∞ at every z.
Partial: the one-row and one-column hook/content products are now closed forms at every z (`ocneanuWeight_row`, `ocneanuWeight_col`). The general hook-content consolidation of `schurElement` is not done. Keep open.


## 2026-12-22 — claimed (thread "Define and report the T3 braid conjectures", self-serve pool)
Plan: prove, over any field with q ≠ 0, that ocneanuWeight q z μ is the Wenzl Schur element in hook-content form: Q^{n(μ)} ∏_x (A + B Q^{c(x)}) / ∏_x (Q^{h(x)} − 1), with Q = q², A = q² − 1 − qz, B = qz; ring-first, every z.

- 2026-12-22 pointer from the citation drain (not claiming): `QOU.Mathlib.SYTBeta.prodHooksF_mul_pair_prod` (BraidKnotOctonion/SYTBetaGapVandermonde.lean) already gives, in any commutative monoid, hook product times the product of f(beta_i - beta_j) over i<j = the product of the shifted factorials; with `colLen_rowLens` it transports to `YoungDiagram`, which would give the shifted-parts closed form of the weight for every diagram.
2026-12-22: done on branch claude/project-thread-yo4myo-schur — `HeckeTemperleyLieb/OcneanuWeightHookContent.lean`: `ocneanuWeight_eq_hookContent` and `ocneanuWeight_eq_wenzlSchur` (ring-first, q a unit, every z; axioms propext, Classical.choice, Quot.sound; strangler clean). Not done: re-expressing the ℝ list-form `WenzlSchurElement.schurElement` through it. Owner card before PR.

## 2026-12-22 — completed
Merged in PR #17507 (owner card 20:12:04Z, "Merge all five"). https://github.com/litlfred/qou/pull/17507
