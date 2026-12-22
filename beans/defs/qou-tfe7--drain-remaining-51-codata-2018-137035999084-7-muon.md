---
# qou-tfe7
$schema: bean/1.0.0
title: Drain Remaining 51 CODATA-2018 137.035999084, 7 Muon 137.035944, and 17 pyhecke Float64 Constants Across Compute Scripts
status: completed
type: task
priority: normal
tags:
    - compute-accuracy
created_at: 2026-11-19T07:31:23Z
updated_at: 2026-12-22T14:39:11Z
parent: qou-3l2l
---

Granular sub-issue of qou-3l2l (G5). Drain remaining 51 CODATA-2018 137.035999084 literals, 7 muon-anchor 137.035944 literals, and 17 pyhecke float64 constants across computations/ scripts to enforce 50-dps canonical substrate precision.

## 2026-12-15 — reconciled (milestone drain round 2, qou-sfms, batch decay-mass-errors)
Checked against origin/main: not completed and not superseded. Where this bean's last progress came from a batch PR closed unmerged (2026-11-20 triage, #8531, or the 2026-11-29 reset), its Lean files and probes are not on main (checked by path). Stays todo. Grouped under drain theme T2-anchors-literals (theme cards in /mnt/project-files/milestone-drain-2026-12-15/batch-decay-mass-errors-cards/).

## Round-3 note 2026-12-15

Exact-arithmetic or witness-hygiene drain: non-math, but multi-file. Grouped on round-3 card R3-C (witness and exact-arithmetic drains), which asks how much agent time to spend (round-3 sweep, thread "Drain figure and chore backlogs").

## R3-C re-measure 2026-12-15
Re-measured on main (*.py under computations, tools, scripts): CODATA-2018 137.035999084 in 26 files (was 51), muon 137.035944 in 5 files (was 7). Not closed.



## 2026-12-19 (thread Drain witness hygiene beans, PR #15771)
Muon 137.035944 literals now only in comments. 137.035999084 (CODATA 2018 Cs recoil) is a declared deliberate choice in experimental_constants.py:280; changing it is an owner call.


## 2026-12-19 tokenised re-measure (thread Drain witness hygiene beans)
Code-level (non-comment) 137.035999084 sites: 15 files. Classified: 1 definition (substrate/experimental_constants.py:280, declared CODATA 2018 Cs recoil, + its generated qou-mass mirror); 7 input-label strings in witness payloads (alpha_em_* producers, alpha_em_4pi_derived_form_probe, crystal_alpha_shift_pole_orders expected with tolerance 1.0); 4 deliberate multi-vintage comparisons (error_attribution_probe, substrate_consistency_window probe, codata_truncation_audit, derived_alpha_em_usage_audit); 2 tooling/tests (drain-literals script, witness-schema test). No mechanical drain is left: every remaining site either is the declared choice or records/compares it. What remains is the owner question whether ALPHA_EM_INV moves from the 2018 Cs-recoil value to CODATA 2022 (137.035999177); default if nobody decides: nothing changes.

_2026-12-22T11:54:57Z_ — Claimed by claude/project-thread-y44opg (drain round 4, lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg).

## 2026-12-22 — re-measure (lane D2-10v9-part1, new queue; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
**No mechanical drain left; only the owner's edition question remains.** Tokenised scan of every tracked `*.py` on main (NUMBER and STRING tokens, comments excluded):
- `137.035999084`: one definition (`computations/substrate/experimental_constants.py:280`, `ALPHA_EM_INV = _mpm.mpf("137.035999084")  # noqa: P31 - CODATA 2018, Cs recoil`, and its generated mirror `qou-mass/.../experimental_constants.py:279`); 4 witness input labels (`alpha/alpha_em_categorical_reidentification.py:179`, `alpha/alpha_em_habiro_torus_knot_jones.py:167`, `alpha/alpha_em_yekutieli_h2_extraction.py:203`, `probes/alpha_em_4pi_derived_form_probe.py:202`, each `"CODATA_alpha_inv": "137.035999084"`); 1 deliberate sanity gate (`crystal_alpha_shift_pole_orders.py:132`, tolerance 1.0, marked P31); 4 deliberate vintage comparisons/audits; 2 tooling/test sites. The rest are docstrings.
- Muon `137.035944`: only in docstrings (`meson_em_sinh_closed_form.py:198`, `audits/mk_mpi_alpha_em_weight_family_reach_probe.py:370`).
- pyhecke: no code-level float constant left in `tools/pyhecke/` or `computations/*pyhecke*.py`; every decimal with 5+ digits there is in a docstring.
**Open owner question:** move `ALPHA_EM_INV` from the CODATA-2018 Cs-recoil value to CODATA 2022 (137.035999177), or keep it. If nobody decides, nothing changes. Released to `todo`.
Checked against qou `main` at `2a1c31ee84`.

_2026-12-22T13:44:07Z_ — Claimed by claude/project-thread-y44opg (drain round 4, lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg).

## 2026-12-22 — owner chose CODATA 2022 (https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
Owner card 12:40Z "Move to CODATA 2022". PR #17291 (issue #17290) moves ALPHA_EM_INV and re-runs its 63 producers. Close when it merges.

## 2026-12-22 — merged (https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
PR #17291 merged: ALPHA_EM_INV is CODATA 2022 on main. **Completed.**
Checked against qou `main` at `694c1af3fe`.
