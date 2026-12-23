---
# qou-mybv
$schema: bean/1.0.0
title: Drain plan for 159 self-assuming / trivial Lean defects (3 batches)
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-10-04T15:10:24Z
updated_at: 2026-12-23T01:10:00Z
parent: qou-6qbv
---

Extracted 2026-10-04 from the prose of session log `qou-2z9j` (work had no bean).

## Round 90 Lean 4 + 80-dps Witness Formalization (PR #8481)
- Module: `QOU.Foundations.MachineryConjectureCarrierRegistryThreeBatchDefectDrainDoubleCentralizerBalanceLongExactSequencePayoffParallelogramArgumentPrinciple`
- Commit 1 (code + probe): `a9f0f1224d140032ab84905edb79a825b0ec07fe`
- Commit 2 (`.witness.json`): `2e6c78442e063cad6ad9aa9c49b55c365f4be789`
- PR: https://github.com/litlfred/qou/pull/8481



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-15 re-measure on main 088284e8f4 (T3-honesty drain, manager call; thread 'Pinpoint outstanding decay, binding and mass errors')
Not closed: batch PR #8481 closed unmerged. On main, self-assuming candidates are 39 (from 159 when the plan was written).

Corpus-wide on that commit (comments stripped, .lake excluded): 0 `axiom` declarations, 0 `sorry` in folio/quantum-observable-universe (real-sorry-scan: 7, all in the FothLeitner2003/Leitner2005 library folios); lean-self-assuming-audit 39 candidates (6 class-field, 1 conjunction, 32 rewrite-by-own-hypotheses); lean-vacuous-theorem-scan 0; lean-vacuous-existential-audit 0.

## 2026-12-22 19:46Z claimed by thread "Complete the mass theory results, I–P"
(https://claude.ai/code/session_01Qmmkt4y4ks9fy9jda4aR4p) Taking the first batch, mass-theory files first. Re-measuring on main c7b77f9d95.

## 2026-12-22: first batch done, owner card open
Re-measured on main c7b77f9d95: 39 term-mode candidates (`lean-self-assuming-audit.py`) and 25 tactic-mode ones (`lean-self-assuming-tactic-mode-audit.py`). Joined against every block's lean.ref by last name segment: none of the 39 and 5 of the 25 back a paper block.
- `rem:reidemeister-action-table`: proved (`QOU.MassTheory.Backing.BraidMoveTraces.reidemeister_trace_column`).
- `prop:q-beta-cos-resummation`: proved from the posited spectrum (`q_beta_cos_resummation_full`).
- `prop:isovector-chiral-residue`: text now states the assumption the Lean carries.
- `conj:root-of-unity-truncation`, magic-A binding: already conjectures, no change.
Branch claude/project-thread-e5cdx0-assumed-lean, head 15216947770c, no PR until the owner answers the card. The rest are library lemmas no block cites, mostly congruence helpers; they were listed, not each adjudicated.

### Second batch, 2026-12-22: the library lemmas that no block cites

Branch `claude/project-thread-e5cdx0-assumed-lean`, head 112a7c4c95 (on main a9e6d1d5a1). The audits are
candidate lists, so each verdict below comes from reading the statement, its hypotheses and its uses.

- **Proved instead of assumed:** `nuclear_spin_parity` (now assumes only that 2J occurs in the spin-1/2
  tensor product); `graded_hecke_energy_work_bound` (was satisfied by N = 0; now a finite set of at most
  l + 1 grades contains the support, still conditional on `GradedMarkovTraceDescent`);
  `sym_trace_ordering_independent` (new on main; now proved for the real idempotent of H_{n+1}(q), any n,
  in `HeckeTemperleyLieb/SymmetricChannelWrithe.lean`).
- **Superseded stubs, marked; retirement is on the owner card:** `skein_polynomial_transfer_matrix`,
  `em_coupling_projection` (snake-case files in `lean/QOU/MassTheory/`). Their blocks already cite real proofs.
- **Comment claimed more than the statement, corrected:** `wedderburn_weights_q_only`,
  `t_beta_markov_min_norm_value_substrate`, `rank_formula`, `bar_markov_step` (full statement:
  `MarkovTraceSymmetries.mirror_law`), `electron_period_is_base`, `cleared_trace_eq_of_witness`,
  `InSymmetricIdempotent` (true for every x).
- **Conditional on a named class or structure, and says so, no change:** `sw_period_eq_residue_sum`,
  `opening_eq_holonomy_of_conj`, `tannaka_krein_isomorphism`, `qbeta_shadow_anchors_of_class`,
  `mirror3d3d_four_loop_value`, `dominant_ne_trivial_rep`, `archimedean_agreement_of_sameElement`,
  `beta_mul_h_eq_neg_C`, `fullTwist_commutes`, `qbeta_is_trace_mass_difference`,
  `finite_slice_eq_piecewiseAffine`, `factor_diff_eq`, `chiralLightQuarkMassLaws_extraction`,
  `bar_commutes_gen`, `kappa_vanishes_iff_chi`, `phi_d_at_one_dim_irrep`,
  `t_beta_markov_min_frobenius_collapse_substrate`. These remain open inputs, not proofs.
- **True small lemmas or congruences whose hypotheses are in the statement, no change:** the rest.
  They will keep appearing in the audits; that is expected.
- `MassCoefficientShadowPrice.shadow_price_weight_form` goes when PR 17515 merges.

### 2026-12-22, after the owner's tap on the first batch (21:24:53Z, "Merge, retire old files")
First batch: PR #17668 (issue #17667, DR-1846), waits for PR #17515. Second batch: moved to branch
`claude/project-thread-e5cdx0-assumed-lean-2`, head 5302376b96, no PR until the owner answers card
cmsg_01H9cBvdoT3vcjHkS7QAyTqg3W1ZaqBCCLE4wNq7sKASkb.

### 2026-12-22, second tap (22:18:43Z, "Merge, retire old files")
Both batches are now in PR #17668 (DR-1962, DR-1963), stacked on PR #17515 (DR-1961). Close this bean when #17668 merges.

### 2026-12-23: closed
PR #17668 merged 01:03:13Z (merge commit 1cb698e650), PR #17515 before it. Correction to the second batch above:
`graded_hecke_energy_work_bound` was NOT proved there. The hypothesis class `GradedMarkovTraceDescent` has no
instance, so that version was vacuous and was taken out before the merge. The real proof is bean qou-51qt (issue #17835).
