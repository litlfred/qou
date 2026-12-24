# Preregistration: the energy unit `I₀²` of `conj:linear-spectral-measure` (2026-12-15)

Written before any probe below is run and before any Lean is written. Target: the one open datum
of `conj:linear-spectral-measure` (class `LinearSpectralMeasure`,
`QOU/Nuclear/ProductionBindingHypotheses.lean`). Under the corpus Dirac observation law the class
holds with unit `I₀² = m_e·c` iff `c·(q − 1) = q³` (`linearSpectralMeasure_dirac_unit_iff`), i.e.
`c = q²/ħ_q`, `I₀² = q⁴·E₀`. No measured value (CODATA, AME, m_p) enters any test or argument. The
value `q₀` is not used: every test is an identity in `ℚ(q)`, checked exactly.

## Literature first

* Chamseddine–Connes, *The spectral action principle*, Commun. Math. Phys. 186 (1997) 731: the
  spectral action `Tr f(D/Λ)` carries an external cutoff scale `Λ`; the spectrum's shape does not
  fix it. Connes–Marcolli, *Noncommutative Geometry, Quantum Fields and Motives* (2008), ch. 1 §11:
  `Λ` and the moments `f₀, f₂, f₄` are inputs.
* Gilkey, *Invariance Theory, the Heat Equation and the Atiyah–Singer Index Theorem* (1995);
  Vassilevich, Phys. Rep. 388 (2003) 279: heat-trace coefficients of `D²` scale homogeneously under
  `D ↦ λD`; no intrinsic energy unit.
* Stanley, *Combinatorics and Commutative Algebra*, ch. I: Hilbert series of `k[a,b,c,d]/(ad − bc)`
  is `(1 + x)/(1 − x)³ = Σ (n+1)² xⁿ`; its normalisation is degree 0 ↦ 1.

Expectation from the literature: the overall scale of a spectral sum is a normalisation choice
(which mode, or which total, carries the unit), not a spectral invariant.

## Tests (verdicts predicted now)

| Test | Statement | Predicted |
|---|---|---|
| U1 corpus units | For each corpus unit `m_e·c` (m_e; E₀ = m_e/(q(q−1)); tower E₀/(1−ħ²); U-1 class unit m_e/f; canonical U-1/(1−ħ²); covariant n–p unit m_e[2]²/m_rw/(1−ħ²); E_osc = m_e c_q² = m_e/(q−1)²; m_e c_q² ħ_q; free-electron m_e/τ_e), check `c(q−1) = q³` as a rational-function identity | none satisfies it |
| U2 two-factor products | Products of two of the dimensionless corpus scalars `{q, q⁻¹, ħ_q, 1/ħ_q, c_q², t_P = 1/ħ_q, t_P² = q(q−1)², G_q = c_q²/ħ_q², [2] = q + q⁻¹, f, u, τ_e, 1/(1−ħ²)}` that equal `q²/ħ_q` | some hits (the set is closed enough under products); every hit is recorded as numerology, not a derivation, unless a structural reason names it |
| U3 mode normalisation | Under the Dirac law (mode `k` weight `w_k = ħ_q ρᵏ`, `ρ = q⁻¹`), `c = q²/ħ_q` is exactly `1/w₂`: the production weight is the Dirac sum normalised so that mode `k = 2` (Hilbert degree 1, the generator level of `𝒪(SL₂)`) carries `m_e`. Normalising at `k = 1` (first activated mode, the corpus's own `activated_spectral_q_average` weights `x^{k−1}`) gives `m_e·ℳ₁(q⁻¹)·b₁`, the production weight divided by `q` | identity holds (prove in Lean) |
| U4 resolvent prefactor | In `activated_spectral_q_average` the prefactor is `Δ²/Γ₀`; the class under the Dirac law with `I₀² = m_e` needs `Δ²/Γ₀ = q²/ħ_q`. No corpus result fixes `Δ` or `Γ₀` | not fixed by the corpus |

Outcome classes: **derived** if U1 or a structurally-named U2/U3 object is a corpus theorem forcing
the unit; **refuted** if a corpus theorem forces a unit with `c(q−1) ≠ q³`; otherwise **restate**.
Predicted outcome: **restate** (the prefactor is a normalisation choice the corpus does not make).

Probe: `unit_probe.py` (exact `fractions.Fraction`, rational-function identities checked by clearing
denominators on 40 rational points, beyond every degree involved). Run with `python3 -I`.
