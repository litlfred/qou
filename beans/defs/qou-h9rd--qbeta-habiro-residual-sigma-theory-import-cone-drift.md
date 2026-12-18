---
# qou-h9rd
$schema: bean/1.0.0
title: 'qbeta-habiro-residual: σ_theory moved 602433.15 → 602242.19 ppb on a fresh run (import-cone drift, unexplained)'
status: todo
type: bug
priority: high
tags:
    - compute-accuracy
created_at: 2026-12-15T12:21:26Z
updated_at: 2026-12-15T12:21:26Z
parent: qou-trd0
---

Found 2026-12-15 (milestone drain round 2) while carrying the computed tolerance of `computations/probes/qbeta_habiro_residual_probe.py` as an mpf (bean qou-hytc).

The producer is FRESH by scriptHash, yet a re-run on main 088284e8f4 moves the assertion `sigma_theory_dominates_sigma_CAL`'s tolerance (σ_theory = |resid_N2| in ppb) from 602433.1526396247 to 602242.185567438977574006270110054899631479745219875680296388, a 0.032 % move. The producer's own source did not change, so this is import-cone drift: some module it imports (q_beta_single_wrap, the q0 anchor or m_e) moved since the witness was written. Nothing else in the witness changed.

The precision PR does not regenerate this witness, because a precision increase must not carry a value move. Next step: bisect the import cone, name the module that moved, then re-run under card R (re-runs list their moved digits), with the before and after in the PR.
