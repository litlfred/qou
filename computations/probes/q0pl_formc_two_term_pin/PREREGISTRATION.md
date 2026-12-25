# q0pl: Form C α at the two-term proton pin (preregistered comparison)

Bean qou-q0pl. Written and committed 2026-12-22 before any run of the probe in this directory.
Owner rulings 2026-12-22: Form C is the canonical α form (2026-12-15), and the proton pin uses the two-term trace (card tap 17:27:52Z).

## What is computed
- The pins come from `alpha_em_two_term_q0_pull_probe.py`: `q1` (one-term proton, the substrate pin) and `q2` (two-term proton, PR #8554). They are solved from CODATA m_p/m_e (CAL-2) by that file's `solve`.
- Form C α⁻¹ at each pin comes from `per_observable_100x_status._alpha_em_inv_form_c_at` (the canonical cubic: 1/α = T + αH(1 − (h² − Δ_B3/8π)α)).
- The residual of each value against CODATA 2022 1/α, in ppb.
- The logarithmic slope d ln(1/α_C)/d ln q at q2.

## Prediction, fixed now
- F1: the residual at q2 minus the residual at q1 equals slope × ln(q2/q1) × 10⁹ to within 0.05 ppb. This is the same linear account that held for Form B, to 5e-6 ppb.
- F2: at q2 the residual is large and positive (+60 to +90 ppb), because Form C and Form B share T and H and differ only at order α². So Form C inherits Form B's pull of about +76 ppb.

## Use
This is a labelled comparison. Measured values are used only on the comparison side, and no number is wired into production or used to choose a form or a pin (owner ruling 2026-11-21).
