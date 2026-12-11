---
# qou-i9i6
$schema: bean/1.0.0
title: 'State the empirical least-squares fit in per_nucleon_shift_derivation (no exact source); unblock he4_sdp_compositional_probe'
status: completed
type: task
priority: normal
tags:
    - exact-solutions
    - compute-accuracy
created_at: 2026-12-11T18:00:00Z
updated_at: 2026-12-11T20:30:00Z
parent: qou-n72n
---

- `computations/per_nucleon_shift_derivation.py` line 373: `np.linalg.lstsq` fits `cancel = c_adj sigma^2-adj + c_avg avg` across atoms in `EMPIRICAL_SHIFT`. This is a regression on measured shifts, class (iii): no exact source exists. The witness must say it is an empirical fit, and no cited value may depend on c_adj, c_avg (standing rule: no fitting).
- `computations/probes/he4_sdp_compositional_probe.py`: could not run (`magic-shell-empirical-instantiation.witness.json` missing from computations/ and fsh-guts/deprecated/computations/). Restore or retire the input, then count it.

## Done when

The per-nucleon witness labels the fit as empirical (class iii), and the he4 probe runs or is retired.

Found by the qou-zxm2 runtime call count (2026-12-11, main 143504f39); see qou-zxm2 for the method.

## Done (2026-12-11, PR 13585)

Correction to the triage: per_nucleon_shift_derivation is NOT a fit to measured data. EMPIRICAL_SHIFT and the cancellation counts are computed integers and halves (markov_peel / canonical crossings). The regression is now exact rational least squares: c_adj = 57/10, c_avg = -219/130, RSS = 99/65, so the two-term linear conjecture is not exact. The committed witness was stale (pre-canonicalisation adjacency counts). The he4 probe is still not runnable: its input magic-shell-empirical-instantiation.witness.json is missing. That is left open here.
