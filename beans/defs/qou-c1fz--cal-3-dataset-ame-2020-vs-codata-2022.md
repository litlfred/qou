---
# qou-c1fz
$schema: bean/1.0.0
title: 'CAL-3 dataset: AME-2020 vs CODATA-2022'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - needs-owner
created_at: 2026-10-04T15:10:19Z
updated_at: 2026-12-23T07:54:02Z
parent: qou-2002
---

Extracted 2026-10-04 from the prose of session log `qou-vyvt` (work had no bean).

## 2026-11-16 — verification assertion & dataset diagnostics wired (PR #8146)

Added `cal3_q_beta_dataset_diagnostics()` and `assert_cal3_q_beta_dataset_consistent()` (plus `__main__` self-test and `M_N_MINUS_P_MEV` exports in `__all__`/`summary()`) in `computations/codata_2022_source.py` (and synced `qou-mass/src/qou_mass/_internal/codata_2022_source.py`):

- **Option 1 (AME-2020, current default):** `Q_BETA_MEV_AME = 0.78233341(61)` MeV (sourced by `build_cal_3_q_beta_witness.py` -> `cal-3-q-beta.witness.json` -> `codata_constants.Q_BETA_MEV`).
- **Option 2 (CODATA-2022 registry):** `Q_BETA_MEV_DERIVED_FROM_CODATA_DIRECT = M_N_MEV_CODATA_DIRECT - M_P_MEV - M_E_MEV = M_N_MINUS_P_MEV - M_E_MEV = 0.78233355931(38)` MeV (internal identity verified to `< 1e-11` MeV).
- **Dataset separation:** `+1.4931e-7` MeV (`+190.85 ppb`), `0.207σ` combined (`sqrt(0.61² + 0.38²) × 1e-6` MeV).
- Kept at `status: in-progress` (`needs-owner`) with default unchanged on AME-2020 pending owner dataset decision (`docs/audits/2026-09-08-qbeta-bar-odd-qq-coefficient-leg.md` §5). PR #8146 (`5c6c5fb610a38f0405e9d280b16b0999a8124c8f`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-20 — still waiting on the owner (accuracy lane triage, https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
No dataset ruling (AME-2020 vs CODATA-2022 for Q_beta) in docs/coordination/owner-rulings.md as of main d50adb012f. Default stays AME-2020. The separation is 0.207σ, so nothing downstream is gated on it. Related hygiene fix for the N=3 probe's naming: PR #16098 (qou-cgbd).

2026-12-22: owner card posted in thread 'Clear stalled milestone items, part 2': CODATA 2022 or AME 2020 for the neutron decay energy (also decides the m_n default of qou-cgbd).

## 2026-12-22 owner ruling, and a correction
Owner tap 21:25Z: CODATA 2022 for the decay energy. The calibration witness cal-3-q-beta already carries it (0.78233355931 MeV, owner ruling 2026-11-20), which this bean and the card did not say. What still uses AME 2020 is the default neutron mass M_N_MEV, kept by the owner's ruling of 2026-12-04. A second card asks whether that ruling is replaced; nothing is changed until it is answered.

## 2026-12-22 second ruling
Owner tap 22:06Z: switch the default neutron mass to CODATA 2022 too, replacing the ruling of 2026-12-04. Work is on branch claude/neutron-mass-codata-2026-12-22 (every reader re-run with both values).

2026-12-22: PR #17731 (issue #17730), draft while the last checks run.

2026-12-22: PR #17731 head 0e39a8f3fc is ready and with the merge steward. After it merges: regenerate delta-lambda-imme-triplet, delta-lambda-imme-quartet and qbeta-interface-w-deciding-test (each runs for more than 25 minutes), then complete this bean and qou-cgbd.

2026-12-23: the last three witnesses that needed long runs are refreshed in PR #18034 (issue #18033). With it every witness that depends on the default neutron mass uses CODATA 2022 (owner tap 2026-12-22 21:25Z). Complete when the PR merges.

2026-12-23: PR #18034 merged. CODATA 2022 is the default neutron mass (owner tap 2026-12-22 21:25Z, #17730) and the last three witnesses follow it. Done.
