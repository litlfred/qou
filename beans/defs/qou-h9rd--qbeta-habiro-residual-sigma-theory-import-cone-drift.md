---
# qou-h9rd
$schema: bean/1.0.0
title: 'qbeta-habiro-residual: σ_theory moved 602433.15 → 602242.19 ppb on a fresh run (import-cone drift, unexplained)'
status: completed
type: bug
priority: high
tags:
    - compute-accuracy
created_at: 2026-12-15T12:21:26Z
updated_at: 2026-12-26T01:06:45Z
parent: qou-trd0
---

Found 2026-12-15 (milestone drain round 2) while carrying the computed tolerance of `computations/probes/qbeta_habiro_residual_probe.py` as an mpf (bean qou-hytc).

The producer is FRESH by scriptHash, yet a re-run on main 088284e8f4 moves the assertion `sigma_theory_dominates_sigma_CAL`'s tolerance (σ_theory = |resid_N2| in ppb) from 602433.1526396247 to 602242.185567438977574006270110054899631479745219875680296388, a 0.032 % move. The producer's own source did not change, so this is import-cone drift: some module it imports (q_beta_single_wrap, the q0 anchor or m_e) moved since the witness was written. Nothing else in the witness changed.

The precision PR does not regenerate this witness, because a precision increase must not carry a value move. Next step: bisect the import cone, name the module that moved, then re-run under card R (re-runs list their moved digits), with the before and after in the PR.

## Resolved 2026-12-19 (thread "Drain witness and exact-arithmetic hygiene beans", PR 15771)

Cause: not unexplained import-cone drift in code. It is a887b738d5 (owner ruling 2026-11-20, "CODATA 2022"): cal-3-q-beta.witness.json moved the CAL-2 proxy Q_beta from 0.78233341(61) (AME-2020) to 0.78233355931(38) (CODATA-2022), +190.852 ppb, with sigma 6.1e-7 -> 3.8e-7 MeV. codata_constants.Q_BETA_MEV reads that witness. Swapping only that witness back reproduces 602433.1526396247 ppb and sigma_exp 779.7 ppb exactly; q-pinning and q-beta-operator-valued-N3 versions do not move it.

Fix (commit 20e31af6c6): witness regenerated; residual_N2 602433.153 -> 602242.186 ppb, N0 1677567.847 -> 1677376.675, N1 675025.406 -> 674834.425, sigma_exp 779.719 -> 485.726, target_100x 7.797 -> 4.857. Producer now carries the ppb fields as mpf (12 raw float64 fields -> 0).

Still stale, not changed (content, owner's call): the producer's hard-coded description and verdict text still say "~1248 ppb", "sigma_CAL ~ 0.29 ppb" and "779.7 ppb sigma_exp floor". The computed residual on the ruled z_D base is 602242 ppb (60 %), so "1248 ppb" describes the retired convention-C base. The verdict needs rewriting from the computed numbers.

2026-12-19 16:41Z: fixed in PR #15771 (merged). Producer fixed and witness regenerated; before/after values are in the PR body.


2026-12-26: verdict-text fix merged in PR #16038 (2026-12-21).
