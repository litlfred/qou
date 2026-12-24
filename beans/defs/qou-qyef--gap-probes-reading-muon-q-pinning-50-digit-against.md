---
# qou-qyef
$schema: bean/1.0.0
title: 'GAP: probes reading muon q-pinning-50-digit against proton-pinned inputs — straddle sweep + SDP-witness pin provenance'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-09-04T10:34:15Z
updated_at: 2026-12-19T03:55:25Z
parent: qou-2002
---

Found while resolving qou-2364 (PR #6596, 2026-09-04). Two related provenance/straddle defects, both wider than the one probe that was fixed.

## The straddle pattern
qbeta_markov_trace_norm_probe.py read q_0 from computations/q-pinning-50-digit.witness.json (q0Anchor: MUON, value 1.109978595642739...) to build A(q) and evaluate a constraint, while its upstream input (qbeta-decay-sdp-knot-operator.witness.json) supplied S + L2 coords computed at the PROTON pin (1.1099785827513808...). Evaluating proton-pinned coords against A(q_muon) inflated the L2 residual to 3.48e-9 (the mu-p tension ~1.15e-8 scaled by dS/dlnq ~ -21), which read as a 50000x 'regression'. Fixed there by switching the probe to Q_50_DIGIT_STR (proton, owner default 2026-08-07).

## The sweep (not yet done)
Other probes that read q-pinning-50-digit.witness.json (muon) to build q-dependent objects while consuming proton-pinned witness inputs would carry the SAME straddle silently — passing or failing at the mu-p tension scale (~1e-8) rather than the true residual. Candidate finder:
  grep -rln 'q-pinning-50-digit' computations/ --include=*.py
Then for each: does it ALSO read a proton-pinned witness (q0Anchor: proton, or containing 1.1099785827)? If so, it straddles. Fix = read Q_50_DIGIT_STR (proton) unless the probe is a deliberate muon/ideal-CAL comparison (owner exception E1/E2, AGENTS.md 2026-08-30).

## The provenance gap that hid it
qbeta-decay-sdp-knot-operator.witness.json records NO q0Anchor / q0Value (both null). That is exactly what let the straddle hide — a reader cannot tell which pin its coords were computed at without grepping the raw value 1.1099785827 out of the blob. Its producer should record q0Anchor/q0Value at save(). Same likely true of other older qbeta witnesses. A witness-provenance audit keyed on 'has q0-dependent data but no q0Anchor field' would surface the class.

Priority: normal. Not blocking anything; it is a correctness-hygiene sweep.


## Progress Update — 2026-11-16 (PR litlfred/qou#8182)

- [x] **Lean 4 Formalization (`0` `sorry`, `0` vacuity audit hits/advisories)**:
  - `folio/quantum-observable-universe/lean/QOU/MassTheory/CrossAnchorStraddleAndSelfCertification.lean` (wired into `QOU.lean`) proves:
    - `stageB_truncation_bias_and_coxeter_trace` (`qou-2t9y`)
    - `detector_union_and_truncation_secant` (`qou-2whe`)
    - `operator_input_straddle_residual_and_amplification` (`qou-qyef`)
    - `env_diff_confound_and_true_pin_swing` (`qou-o922`)
    - `cal2_self_certification_roundtrip_and_discrepancy` (`qou-tekx`)
- [x] **50-dps Verification Probe & Witness (`0` raw `float64` fields)**:
  - `computations/probes/cross_anchor_straddle_and_self_certification_probe.py` -> `computations/probes/cross-anchor-straddle-and-self-certification-probe.witness.json` (`allPassed: true`, 5/5 assertions, `scriptHash: ccf81d198aee`, `scriptCommitSha: aa5f4d7a1cb250599dfceca8aa1274da33800a1a`).
- [x] **PR**: `litlfred/qou#8182` (`e87dd879c9ba7ce8a4dbb4751ce6e8dadbaf371b`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 — Lean check on main 6fcf4f721e (milestone drain, batch D)
`QOU/MassTheory/CrossAnchorStraddleAndSelfCertification.lean` was never merged (its batch PR closed), so it is not on main; the claim above does not hold for main. The straddle sweep stays open.

## Round-3 note 2026-12-15

Exact-arithmetic or witness-hygiene drain: non-math, but multi-file. Grouped on round-3 card R3-C (witness and exact-arithmetic drains), which asks how much agent time to spend (round-3 sweep, thread "Drain figure and chore backlogs").

## R3-C re-measure 2026-12-15
Not re-measured this round (needs its own detector run or a full re-run); stays todo. See /mnt/project-files/milestone-drain-2026-12-15/r3-slice-02-cards/drains-report.md.



## 2026-12-19 (thread Drain witness hygiene beans, PR #15771)
151 .py files mention q-pinning-50-digit; needs a per-file detector sweep, overlaps qou-aj91. Not started.

## 2026-12-19 — sweep done on main c8987eabca (thread Finish mixing and electroweak PRs)
Measured, not inferred:
- `computations/audits/pin_straddle_unguarded_audit.py` stage 2 (measured producer-anchor vs artifact-stamp): 2 mismatches. Neither is live. (a) `atomic_mass_via_rho_k.py` -> muon `atomic-tr-m-mpfr-50dps.witness.json`: FALSE POSITIVE. The muon name occurs only in the skip-guard tuple that keeps it OUT (lines 284-285, 365-366); the module loads the `-proton` twin (line 325). The audit counts a filename in an exclusion list as a load. (b) `qbeta_singularity_type_probe.py` -> `qbeta-decay-sdp-extended-ck.witness.json` (muon stamp, proton-pinned inputs): an already-recorded straddle (`straddleNote`, owner ruling Q-AVTQ-1, bean qou-5wuz). Its c_k are drained to null (qou-p77d).
- Targeted scan (AST, non-docstring string constants naming q-pinning-50-digit, outside audits/): 66 modules. Of these, 16 also name a proton-stamped witness. I read each by hand. All 16 either already take q0 from `Q_50_DIGIT_STR` and keep the pin witness only as an upstream record (hydrogen_step_by_step, derived_masses, aK_via_lp_dual*, low_isotope_sign_flip_diagnostic, m_p_borromean_verification_50dps, qbeta_habiro_residual_probe, deuteron_from_scratch_ledger), or are deliberate two-pin comparisons (owner exception E1: qbeta_habiro_integrality_kill_test, qbeta_argu_phase_branch_selection_probe, qbeta_meridian_holonomy_anchor_swing_probe), or are dual-layer or tooling by design (atomic_tr_m_mpfr_50dps, regenerate_y_lambda_mpfr, qbeta_decay_sdp_extended_ck, q0_repin_sweep, qbeta_per_block_uniform_rule_verify writes only a label string).
- Provenance half: `qbeta-decay-sdp-knot-operator.witness.json` now records q0Anchor=proton with q0Value set. Fixed upstream.
- Leftovers, NOT fixed. Comment-only edits would drift scriptHash for nothing: the `qbeta_habiro_residual_probe.py` module docstring lines 16-17 still say q-pinning is "now proton-pinned"; the body (line ~185) corrects this. The detector false-positive class in (a) is worth a guard in `pin_straddle_unguarded_audit.py`: exclude names that appear only in a membership-test tuple.
Verdict: no live straddle of this pattern remains on main. Completing.
