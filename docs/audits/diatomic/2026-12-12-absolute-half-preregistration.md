# Absolute half of the R-C split: preregistration (2026-12-12, issue 13844)

Written and committed before the probe `computations/probes/diatomic_absolute_half_probe.py` is run. Scope (a), Conditional only. Reading R-C: the physical unit step is U = |Q| · (ħ/m_e c) = 4.208 fm (|Q| = (q−1)²/q).

**Unit correction (2026-12-12, owner ruling, length thread PR 13879).** The unit as written here is wrong by α⁻². The step rule r_e/a0 = (|Q|/α)·profile gives U = |Q|·a0/α = |Q|·ħc/E_h = |Q|·ƛ_C/α² = 79,020 fm = 0.79 Å (the Hartree length, not the Compton length). T2 and T3 below were scored first at 4.208 fm; the rescored values are in the findings. The predictions P2 and P3 were not edited.

## Tests (all in-sample; held-out molecules wait for the catalogue thread, the blind-27 set is not used)

- **T1, alpha input.** The absolute r_e rows use a0·α = ħ/(m_e c) as a unit conversion. Replace CODATA α by the corpus-derived α (`_alpha_em_inv_derived(q0)`) and rescore the one-sided profile C on the 13 molecules (15% cut). Prediction P1: 13/13 unchanged, because the two α differ far below 15%. Purpose: show whether R-C absolute rows stand on the derived α or only on the measured one. This does not derive α; a0 = λ̄_e/α is an identity, so α enters only as the unit conversion.
- **T2, cross-sector.** Do nuclear rms charge radii R (Angeli–Marinova 2013: ⁴He 1.6755, ¹²C 2.4702, ¹⁶O 2.6991, ⁴⁰Ca 3.4776, ²⁰⁸Pb 5.5012 fm; comparison only) sit within 15% of U · C(p) for some shell index p = 1..8, where C(p) is the one-sided profile? Prediction P2: no hits for ⁴He, ¹²C, ¹⁶O, ⁴⁰Ca (all below U, while C(p) ≥ 1); at most one hit (²⁰⁸Pb). A hit count above 1 would be reported with the chance rate, not as support.
- **T3, unit link.** Report U/λ̄_π = |Q| · m_π/m_e and ask whether it is q^k within 1% for an integer k. Prediction P3: no.

## What would count
P1 holds and P2, P3 fail: R-C is an atomic/molecular unit, absolute rows are conditional on measured α, and the nuclear sector keeps its own CAL-3 length (λ̄_π, c = q²). Any hit is a lead only, never evidence, since nothing here was held out.
