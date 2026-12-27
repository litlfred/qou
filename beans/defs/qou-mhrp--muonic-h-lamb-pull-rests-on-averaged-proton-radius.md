---
# qou-mhrp
$schema: bean/1.0.0
title: "GAP: muonic-H Lamb pull rests on an averaged proton radius (midpoint of two f_pi readings)"
status: in-progress
type: task
priority: high
tags:
    - lamb-shift
    - compute-accuracy
    - proton-radius
created_at: 2026-12-27T17:20:00Z
updated_at: 2026-12-27T17:20:00Z
---

Claimed by thread "Close the Lamb shift and Balmer accuracy gap" (PR 19854 branch claude/project-thread-6y4fbw).

## What is open

The muonic-hydrogen Lamb row (ACCURACY.md, "Bound-state QED: muonic/electronic H Lamb shifts") scores 202.3657 meV against CREMA 202.3706(23) meV, a −2.1σ pull. It is the largest pull among the atomic/QED rows. The QED side is the cited Antognini et al. 2013 parametrisation: 206.0336 + 0.0332 (two-photon exchange) − 5.2275 r_E². So the whole residual sits on the proton charge radius r_E^p.

The r_E^p used is `rE_p_mid`. It is the arithmetic midpoint of two Cloudy Bag readings that differ only in the pion decay constant (`nucleon_cloudy_bag_radii_probe.py`, lines 689–690, 858–859; `bound_state_qed_positronium_lamb_bridge_probe.py`, line 135):

| reading | f_π | r_E^p (fm) | vs CREMA 0.84087(39) fm | μH Lamb (meV) | pull |
|---|---|---|---|---|---|
| ħ_q M_p | 92.97 MeV | 0.84528 | +11σ | 202.3317 | −16.9σ |
| Goldberger–Treiman g_A⁽⁰⁾M_p/4π | ~94.5 MeV | 0.83758 | −8σ | 202.3995 | +12.6σ |
| midpoint (average of the two) | — | 0.84143 | +1.4σ | 202.3657 | −2.1σ |

The midpoint is not derived; it is an average of two readings. The witness reports `selected: none`, but the scored value is a selection. Neither f_π reading reproduces the measured f_π = 92.07 MeV (+1.0 % and +2.6 %).

The same `rE_p_mid` enters the finite-size term (+0.138 MHz) of the new "H Lamb shift, all orders" row (PR 19854). There the spread between the readings moves the result by about ±1.3 kHz (±0.14σ), which is negligible.

## Done when

- The owner has chosen how the μH row is scored: the bracket with per-reading pulls, or the midpoint with a label.
- A derivation picks the f_π reading (or a combination), with its Lean statement; or this bean records that no derivation exists.
