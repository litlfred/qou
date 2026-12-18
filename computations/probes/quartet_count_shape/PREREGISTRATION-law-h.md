# The corpus Coulomb laws H and L2 on the per-quartet residual (preregistration)

Date 2026-12-18. Carl tapped "Both, crossover first" at 15:41Z and said "derive" at 15:41Z. Committed before the
statistic is computed. Diagnostic only: production's c = q₀² is untouched and nothing is fitted.

## The crossover is already derived in the corpus (no new choice here)
- **Law H** (`computations/probes/one_radius_law/`, bean qou-fcct; Helm 1956, Myers 1973). One density: an FCC core of
  radius c_fcc·λ̄_π·A^{1/3} folded with one A-independent surface profile. The Coulomb radius is the rms-equivalent moment,
  c_H(A)² = c_fcc² + (q₀⁴ − c_fcc²)·(3/A)^{2/3}. σ is fixed by c_H(3) = q₀². No measured value enters. Mirror median
  4.85 % (12-13 audit), against 12.4 % for production's q₀².
- **Law L2** (`coulomb_alpha_one_radius`, PREREGISTRATION-c-of-A.md): c_L2(A) = c_fcc + (q₀² − c_fcc)·A^{−1/3}.
  Mirror median 7.8 %.

Both laws end at q₀² for light nuclei and at c_fcc for heavy ones. E_C ∝ 1/c, so R_x = R_P + Cc·(q₀²/c_x(A) − 1).

## Statistic
Medians of R/n_q per band (21–40, 41–60, 61–100, 101–150, 151–300) under P, H and L2. The spread is S = max/min − 1,
computed over all five bands and over the four bands with A ≥ 41.

## Predictions (before the run)
1. S_H(A ≥ 41) ≤ 0.3: law H leaves the per-quartet residual flat within 30 % above A = 40.
2. S_H < S_L2 < S_P over all five bands: the quadrature moment flattens more than the linear skin, which flattens more than the fixed cell.

## Interpretation
- If 1 holds, law H (already derived, literature-backed and independently better on mirror nuclei) also removes the A-dependence
  of the quartet weight. The quartet weight is then the level R_H/n_q, which is the target for the next derivation.
- Adopting law H in production is an owner decision on the Coulomb cell.
