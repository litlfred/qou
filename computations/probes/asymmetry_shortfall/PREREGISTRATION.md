# Preregistration: the asymmetry coefficient shortfall (0.54 of AME) — which derived mechanism closes it

Written before any new residual is computed. Scope (a), diagnostic, nothing wired, no empirical input in any derivation
(AME2020 is the comparison side only). mpmath only. Follows the binding error budget (docs/audits/2026-12-05-binding-error-budget.md),
the contact-base asymmetry measurement (PR for qou-o16c; model supplies 59/38/15/16 % of AME isobar curvature in bands A 16-40/41-90/91-150/151-250),
the Pauli ladder (a_kin = eps_F/3 = 8.025 MeV, derived, PR 11262), the two-coupling class (PRs 12085/12087/12092),
nucleon SU(4) characters (PR 12080), charge-symmetric placement (PRs 12045/12049), deuteron-backward (PR 12097).
Not repeated here: scale-sharing with pairing via dim_q(27) (withdrawn, units), placement T1/T2 levers (PR 12110).

## Literature first (recorded before the probe)
Weizsacker 1935 / Bethe-Bacher 1936 (a_A (N-Z)^2/A); Wigner 1937 and Franzini-Radicati 1963 (SU(4) Casimir, T(T+1) with the cusp);
Jensen-Hansen-Jonson 1984, Danielewicz-Lee 2009 (a_A(A) = a_V/(1+k A^{-1/3}), grows with A); Satula et al. 1997 (Wigner energy).
Context only. Library check: library/INDEX.md grep for symmetry energy, done in the report.

## Setup
Same rows as asymmetry_on_contact_base (radial placement, bond share 1/2, corpus coulomb_energy_mev column with its default cell, shell excluded),
A >= 16, odd A only (no pairing), chains with >= 4 members, curvature c2 from the free-linear fit in T_z (the readable one there).
Quantity: c2*A per chain, median per band. Ladder = -a (N-Z)^2/A = -4 a T_z^2/A, so it adds -4a to c2*A.

## Mechanisms (fixed now; no others scored)
* M1 Pauli ladder added to the base with the derived a_kin = 8.025 MeV (c2*A shift -32.1). No free parameter.
* M2 Ladder with the A-dependence of a mean-field Fermi gas on a finite lattice: a_kin(A) = a_kin * (1 - k A^{-1/3})^{-1} is NOT used
  (k would be fitted). Instead report only the SHAPE test: the post-M1 residual c2*A against A^{-1/3}, as a ratio, no k adopted.
* M3 Cusp replacement: remove the model's own |T_z| (Wigner-like) piece and ask whether the model's c2 and AME's cusp then agree in ratio.
  Straddling odd-A chains (A <= 80), basis [1, T_z, T_z^2, |T_z|]. Reports only the ratio cusp/c2 per chain for AME and for model, and after M1.
* M4 Scale-free SU(4) test: Wigner's single-Casimir form predicts AME cusp/c2 = 1; the corpus two-coupling class (mu/kappa = -0.786, no scale) predicts
  the S = 1/2 odd-A ratio of linear to quadratic T coefficient from spinZero-type algebra: energy (kappa-mu)T^2 + (8kappa-2mu)T at S = 0
  gives ratio 5.36; for S = 1/2 odd A the ratio is the one reported by the probe from T(T+1) and S(S+1) terms (computed exactly, no fit).
  Prediction: neither 1 nor 5.36 matches the AME ratio.
* M5 Placement-independent check: the post-M1 shortfall using the T1 minority-first placement base is not computed (PR 12110 settled that it moves the weighted error <3 points).

## Predictions (before running)
* P1 M1 raises the captured fraction of AME curvature (median over chains) from 0.28 to between 0.45 and 0.75, and does NOT reach 0.9 in any band A >= 91.
* P2 M1 over-captures at A 16-40 (band fraction > 0.9) and under-captures at A >= 91 (< 0.65): the model's own curvature falls with A, so the shape is wrong, not the scale.
* P3 The post-M1 residual c2*A is monotone growing in magnitude with A across the four bands, and correlates with A^{-1/3} (|r| >= 0.8 on the four band medians).
* P4 The straddling-chain cusp of the model is unchanged by M1 (stays >= 4x the AME cusp).
* P5 The AME cusp/c2 ratio per chain lies in [0.5, 2] for at least 70 % of straddling chains, so the single-Casimir shape (ratio 1) is the better of the two named shapes (1 versus 5.36).
* P6 No derived mechanism here closes the shortfall: post-M1 median fraction < 0.8 overall. Success criterion for a mechanism: median fraction in [0.9, 1.1] in every band, with no parameter chosen after seeing AME.

## Reporting
Every prediction is scored held/failed in the audit; failed ones are listed first.
