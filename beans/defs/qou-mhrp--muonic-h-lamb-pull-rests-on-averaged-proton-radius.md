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

## 2026-12-27 17:25Z — sensitivity (estimate, linear in f_π between the two readings; mpmath, not a producer run)

- dr_E/df_π ≈ −0.00503 fm/MeV between the two readings (f_π^GT = g_A⁽⁰⁾M_p/4π = 94.498 MeV).
- The f_π that would reproduce CREMA's r_E = 0.84087 fm is ≈ 93.84 MeV. That is neither model reading, and it is not the measured 92.07 MeV.
- At the measured f_π = 92.07 MeV the same line gives r_E ≈ 0.8498 fm and μH ≈ 202.292 meV (−34σ). So the midpoint's −2.1σ agreement is a coincidence of averaging, not evidence for either reading.
- If half the reading spread is treated as a theory uncertainty (±0.0339 meV), the pull becomes −0.14σ_comb. This is a third way to score the row, alongside the two on the owner's card (decision cmsg_011bkBLBMGfXd4kzKFRJBWKuTKhSmidhAnLZZhXKKZrntB).
- No open bean owns the choice of f_π reading. The corpus carries at least three: ħ_q m_p = 92.966, m_p/[9]_q = 90.536 and GT 94.498 MeV (few-body-tensor-hall-post-comparison.md). Deriving one is a framework question; bean qou-377n (Λ/f_π option B) is the closest.

## 2026-12-27 17:40Z — the f_π that the calibration fixes (diagnostic run, NOT preregistered, nothing committed)

**Corpus.** CAL-3 is the pion decay width 𝔇_π (owner ruling 2026-06-26; skills/local/calibration-and-fitting.md). The width Γ(π→μν) ∝ G_F²|V_ud|² f_π² is exactly how f_π is measured, so the f_π consistent with the calibration is the measured one, about 92.07 MeV (PDG 130.2(1.2)/√2). It is neither ħ_q M_p (92.97) nor GT (94.50). No owner ruling names an f_π reading. No producer derives f_π from CAL-3; the kaon ε′ probe uses Γ(π→μν) only in a ratio.

**Run.** A throwaway copy of `nucleon_cloudy_bag_radii_probe.py` added three f_π values to its own loop (same Borromean R, m_q = M_p/3, ND_eff + KSRF VMD route). The copy was deleted and the witness restored.

| f_π (MeV) | KSRF m_ρ (MeV) | r_E^p (fm) | vs CREMA 0.84087(39) | μH Lamb (meV) | pull vs 202.3706(23) |
|---|---|---|---|---|---|
| 92.97 (ħ_q M_p) | 826.1 | 0.84528 | +11σ | 202.3317 | −16.9σ |
| 94.50 (GT) | 839.7 | 0.83758 | −8σ | 202.3995 | +12.6σ |
| **92.07 (CAL-3)** | 818.1 | **0.84992** | **+23σ (+1.08 %)** | **202.2907** | **−34.7σ** |
| 91.22 / 92.92 (±0.85 band) | — | 0.85440 / 0.84552 | — | — | — |

**Reading, scope (a).** On the calibration's own f_π, the Cloudy Bag radius is 1.08 % above CREMA. So the residual sits in the bag radius route itself (bag radius, pion cloud, KSRF VMD term), not in the choice of f_π. The midpoint's −2.1σ comes from averaging two model readings that both use a too-large f_π. Their errors partly cancel the route's +1.1 %; that is not a derivation. The ±0.85 MeV uncertainty on f_π alone moves r_E by ±0.0044 fm, about ±0.039 meV in μH (17σ_exp). So this route cannot test μH at the CREMA level until r_E^p is derived to about 5e-4.

**Bearing on the card.** This supports option 1 (report the bracket, label the midpoint). The honest headline for the route is r_E^p ≈ 0.850 fm (+1.1 %) at the calibrated f_π.

**Still open.** Which term of the bag route carries the +1.1 %: the VMD term 6(ħc/m_ρ)² is 0.342 fm² of r² ≈ 0.72 fm², and the cloud fraction depends on 1/f_π². A derivation, not a sweep, is needed. Literature first: Théberge–Thomas–Miller cloudy bag charge radii; Lu, Thomas, Williams 1998 (CBM form factors).
