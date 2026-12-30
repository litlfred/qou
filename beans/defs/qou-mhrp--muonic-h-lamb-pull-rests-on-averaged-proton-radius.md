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
updated_at: 2026-12-30T00:01:49Z
parent: qou-myts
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

## 2026-12-27 17:55Z — where the +1.1 % sits (diagnostic, throwaway copy of the producer, nothing committed)

Decomposition of r_E^p² (fm²) on the producer's route (R_Bor, m_q = M_p/3, N + Δ effective-mass cloud, KSRF VMD):

| f_π (MeV) | bag core | pion cloud (−r²_n) | KSRF VMD 6(ħc/m_ρ)² | total | r_E^p |
|---|---|---|---|---|---|
| 92.97 (ħ_q M_p) | 0.2723 | 0.0999 | 0.3424 | 0.7145 | 0.84528 |
| 94.50 (GT) | 0.2723 | 0.0979 | 0.3314 | 0.7016 | 0.83758 |
| 92.07 (CAL-3) | 0.2723 | 0.1010 | 0.3491 | 0.7224 | 0.84992 |

CREMA r² = 0.70706 fm². At the calibrated f_π the excess is +0.0153 fm² (2.2 % of r²).

**Literature (now ingested: library/arxiv-nucl-th-9706019v2, Lu–Thomas–Williams 1998; library/arxiv-nucl-th-0501044v2, Matevosyan–Miller–Thomas 2005).**
- The standard cloudy bag gets the proton radius from bag + pion cloud only. Lu–Thomas–Williams name vector mesons as missing physics; they do not add them. Our route adds a full KSRF VMD term on top. That term is 48 % of r² and the largest single term.
- The cloud already contains the ππ P-wave continuum whose resonance is the ρ, so a full 6/m_ρ² term on top risks double counting. That is a known issue in hybrid chiral models, a statement from the literature that I have not yet traced to a page.
- Lu–Thomas–Williams: the centre-of-mass (Peierls–Yoccoz) projection reduces the rms radius. Our bag core is the static one, with no centre-of-mass correction.

**Sizes against the 0.0153 fm² excess.**
- The independent-quark centre-of-mass estimate (bag × 2/3) is −0.091 fm², 6× too large; it would give r_E = 0.795 fm (−5.5 %).
- Physical m_ρ = 775 MeV in place of KSRF 818 MeV makes the VMD term +0.040 fm², the wrong sign.
- Removing VMD gives r_E = 0.61 fm.

**Reading, scope (a).** No single literature correction is the +1.1 %. Each structural choice on the route (VMD on or off, which m_ρ, centre-of-mass projection) moves r² by 0.04 to 0.35 fm², 3 to 23 times the excess. The route's structural uncertainty is therefore several percent in r_E, about 100 times CREMA's 0.05 %. The μH row cannot be scored at the 2.3 μeV level on this route; agreement at the midpoint is a cancellation among those choices. This is not a refutation of any term, only of using the route at μH precision.

**Next honest step (not started).** Derive the ρ/ππ split, so that the VMD term and the cloud do not double count, and the centre-of-mass projection, from the model's own premises. Preregister the result before running.

## 2026-12-27 18:05Z — premises run (preregistered b2b0441e58, result in computations/probes/proton_radius/PREREGISTRATION.md)
- ρ dressing: the cloud uses point pions. Under KSRF ρ universality, the full 6(ħc/m_ρ)² term is the form factor of point charges, not double counting. The term stays.
- Centre of mass (three equal-mass independent quarks, factor 2/3 on the bag core): r_E^p = 0.80111 fm at the calibrated f_π, −4.73 % against CREMA. μH comes out at 202.712 meV, +148σ. All three predictions held.
- So the uncorrected +1.1 % is the absence of the centre-of-mass correction (+0.10 fm²) offset by other terms. The route does not derive r_E^p at the percent level. Supports option 1 on the owner's card. A real derivation needs a bag size fixed independently of the radius and a relativistic projection; neither is available yet.

## 2026-12-27 18:30Z — owner ruled: score the bracket (card tap 18:07Z). Wired in b875c73478 on PR 19854. Row reads [202.3317, 202.3995] meV, ends −16.9σ / +12.6σ. Remaining open item: a derived r_E^p (bag size fixed independently of the radius, relativistic centre-of-mass projection). The bean stays open.
