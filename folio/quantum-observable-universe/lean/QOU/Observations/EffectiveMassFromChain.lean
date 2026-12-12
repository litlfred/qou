import QOU.Observations.ReducedMassFromNetwork
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Effective mass as inverse band curvature on the strand chain

Chain dispersion (corpus: colour ladder items 5-6, dispersion audit): `ω² = g + s`, where `g` is the
conductance to ground (the diagonal `[2]_q` minus the two neighbour edges, so `g = [2]_q - 2`) and
`s = 2 - 2 cos θ` is the symbol of the neighbour Laplacian.

Exact algebra, generic field (§7c, no ordering, no analysis):
* `omega_eq`: `ω = ω₀ + s/(ω+ω₀)` when `ω₀² = g`;
* `curvature_coeff`: the coefficient of `s` at the band bottom is `1/(2ω₀)`;
* `m_star`: with `s = θ²` (the small-angle symbol, a Conditional input: the Taylor step is not formalised
  here), `ω'' = 2 · coefficient = 1/ω₀`, so `m* = (ω'')⁻¹ = ω₀`, and `m*² = g`;
* `g_eq`: with `r² = q`, `g = q + q⁻¹ − 2 = (r − r⁻¹)²`;
* `reduced_of_chain`: if two chains have masses `m_i = ω₀ᵢ`, the reduced mass satisfies
  `1/μ = 1/ω₀₁ + 1/ω₀₂`. This is the series law in the **masses**, not in the ground conductances `gᵢ = mᵢ²`.
-/

set_option autoImplicit false

namespace QOU.Observations.EffectiveMassFromChain

variable {K : Type*} [Field K]

theorem omega_eq (ω ω₀ g s : K) (h0 : ω₀ ^ 2 = g) (h : ω ^ 2 = g + s) (hne : ω + ω₀ ≠ 0) :
    ω = ω₀ + s / (ω + ω₀) := by
  field_simp
  have : s = ω ^ 2 - ω₀ ^ 2 := by rw [h0, h]; ring
  rw [this]; ring

/-- Coefficient of `s` in `ω − ω₀` at the band bottom (`ω = ω₀`): `1/(2ω₀)`. -/
theorem curvature_coeff (ω₀ : K) (_h2 : (2 : K) ≠ 0) (_h : ω₀ ≠ 0) :
    1 / (ω₀ + ω₀) = 1 / (2 * ω₀) := by
  ring_nf

/-- Effective mass = inverse curvature: `ω = ω₀ + θ²/(2ω₀)` gives `m* = ω₀`. -/
theorem m_star (ω₀ : K) (h2 : (2 : K) ≠ 0) (h : ω₀ ≠ 0) :
    (2 * (1 / (2 * ω₀)))⁻¹ = ω₀ := by
  field_simp

theorem m_star_sq (ω₀ g : K) (h2 : (2 : K) ≠ 0) (h : ω₀ ≠ 0) (h0 : ω₀ ^ 2 = g) :
    ((2 * (1 / (2 * ω₀)))⁻¹) ^ 2 = g := by
  rw [m_star ω₀ h2 h, h0]

theorem g_eq (r : K) (hr : r ≠ 0) : (r - r⁻¹) ^ 2 = r ^ 2 + (r ^ 2)⁻¹ - 2 := by
  field_simp
  ring

/-- Masses read off the chains combine in series in the masses themselves. -/
theorem reduced_of_chain (ω₁ ω₂ : K) (h₁ : ω₁ ≠ 0) (h₂ : ω₂ ≠ 0) (h : ω₁ + ω₂ ≠ 0) :
    (QOU.Observations.ReducedMassFromNetwork.mu ω₁ ω₂)⁻¹ = ω₁⁻¹ + ω₂⁻¹ :=
  QOU.Observations.ReducedMassFromNetwork.inv_mu ω₁ ω₂ h₁ h₂ h

/-- Negative: series addition of the ground conductances `gᵢ = ωᵢ²` is a different law,
`1/(g₁₂) = 1/g₁ + 1/g₂`, and in general `μ(ω₁, ω₂)² ≠ g₁₂`. Witness: ω₁ = ω₂ = 1 gives `μ² = 1/4`,
`g₁₂ = 1/2`. -/
theorem mu_sq_ne_series_g :
    (QOU.Observations.ReducedMassFromNetwork.mu (1 : ℚ) 1) ^ 2
      ≠ QOU.Observations.ReducedMassFromNetwork.mu ((1 : ℚ) ^ 2) ((1 : ℚ) ^ 2) := by
  unfold QOU.Observations.ReducedMassFromNetwork.mu
  norm_num

end QOU.Observations.EffectiveMassFromChain
