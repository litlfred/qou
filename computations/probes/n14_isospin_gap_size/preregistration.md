# Preregistration: where the factor ~122 in the ¹⁴N T=1 − T=0 gap comes from

**Date:** 2026-12-04 · **Bean:** to be opened (child of gap A) · Follows PR #11188 (`qou-1n5o`), #11199, #11212.
Committed before the probe. ¹⁴N 2.313 MeV, AME deuteron 2.2246 MeV are **comparison only**, never inputs.

## Literature (read first)

- Two-hole ¹⁴N: the T=1 − T=0 gap is the difference of the p-shell two-body matrix elements in the
  ³S₁/T=0 and ¹S₀/T=1 channels (Talmi; Cohen & Kurath 1965; Holt et al. arXiv 0710.0310; arXiv 0711.3173).
  So, in any two-body model, the gap scale is the **pair-interaction scale times the T-splitting fraction**.
- Symmetry energy in N≃Z nuclei (Vogel, arXiv nucl-th/9805015; Macchiavelli et al.; Satuła–Wyss): the
  T(T+1)/A term and the odd-odd T=0/T=1 near-degeneracy both come from the same two-body T-dependence of
  the effective interaction (isovector pairing vs T=0 pn force). It is not a separate mechanism one can add.
- Coulomb: within one nucleus (T_z = 0) T=1 and T=0 differ only through the isotensor/isovector Coulomb
  part, tens of keV in the p shell (isospin-mixing literature). It cannot supply MeV.

## Probe and predictions

Reuse the PR #11188 / edge-isospin construction (6 strands, F = V(0)³V(3)³, bond V(2)³ on σ₂,
convention-D quantum trace, channel weights w_T = −log r_T). mpmath 60 dps.

- **D1 (decomposition, exact).** gap = E₀ · s₀ · (w₁ − w₀), s₀ = 1 (two-hole L=0 contact element).
  Write w₁ − w₀ = w̄ · ρ with w̄ = (w₁ + w₀)/2, ρ = (w₁ − w₀)/w̄. Predict ρ = O(1) (≈ 0.79) and w̄ ≈ 5.7e-3,
  i.e. the shortfall sits in the **overall bond scale w̄**, not in the T-splitting fraction ρ.
- **D2 (order in h).** Evaluate w₀, w₁, w₁ − w₀ at q = 1 + ε, ε = 10⁻²…10⁻⁵, and read the leading power
  of h = q − q⁻¹ from successive log-ratios. Prediction: w₀, w₁ and w₁ − w₀ all start at the **same order**
  (h³ expected), so there is no lower-order isospin term that the shell model misses, and ρ → a finite
  nonzero constant as h → 0.
- **D3 (same scale gap as the deuteron).** The bare-V³ deuteron bond ℓ_bond (corpus witness) gives
  E₀·ℓ_bond ≈ 6.4e-3 MeV against AME 2.2246 MeV (comparison). Prediction: the ¹⁴N shortfall factor (122) and
  the deuteron shortfall factor (~350) are both O(10²), i.e. one scale gap of the bare bond, recorded in the
  gg-t3 pipeline (#10019) as "honest O(10²–10³) scale gap".
- **D4 (Coulomb, a_sym, Wigner cannot close it).** No derived Coulomb term splits T at T_z = 0 at MeV size
  (literature). The model's asymmetry shortfall (beans qou-o16c) is a factor ~2, not ~10². A Wigner
  a·T(T+1)/A term in this model is the same w₁ − w₀ (it is the A-body sum of the pair T-splitting), so it
  inherits the same w̄.

No fitted parameter. If ρ turns out to be O(h) or smaller, D1/D2 are refuted and the source is the
T-splitting itself; that outcome will be reported as such.
