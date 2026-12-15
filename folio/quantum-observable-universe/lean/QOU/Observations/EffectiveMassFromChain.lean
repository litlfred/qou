import QOU.Observations.ReducedMassFromNetwork
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Data.Rat.Defs

/-!
# Effective mass as inverse band curvature on the strand chain

Chain dispersion (corpus: colour ladder items 5-6, dispersion audit): `ω² = g + s`, where `g` is the
conductance to ground (the diagonal `[2]_q` minus the two neighbour edges, so `g = [2]_q - 2`) and
`s = 2 - 2 cos θ` is the symbol of the neighbour Laplacian.

Exact algebra over a commutative ring `R` (§7c): no division, no ordering, no analysis. Inverses are
carried as hypotheses.
* `omega_eq`: `ω = ω₀ + s t` where `t (ω + ω₀) = 1` and `ω₀² = g`;
* `curvature_inverse`: if `c` is the coefficient of `s` at the band bottom with `c (2 ω₀) = 1`
  (i.e. `c = 1/(2ω₀)`), the curvature `2c` satisfies `(2c) ω₀ = 1`, so `m* = ω₀` and `m*² = g`
  (the small-angle step `s = θ²` is a stated Conditional input, not formalised here);
* `g_eq`: with `r ri = 1`, `(r - ri)² = r² + ri² - 2`, the conductance-to-ground identity;
* `reduced_of_chain`: if two chains have masses `ωᵢ`, `μ (i₁ + i₂) = 1`. This is the series law
  in the **masses**, not in the ground conductances `gᵢ = ωᵢ²`.
-/

set_option autoImplicit false

namespace QOU.Observations.EffectiveMassFromChain

variable {R : Type*} [CommRing R]

theorem omega_eq (ω ω₀ g s t : R) (h0 : ω₀ ^ 2 = g) (h : ω ^ 2 = g + s)
    (ht : t * (ω + ω₀) = 1) : ω = ω₀ + s * t := by
  linear_combination (-(ω - ω₀)) * ht + t * h - t * h0

/-- Effective mass = inverse curvature: the curvature `2c` of `ω = ω₀ + c θ²` is inverse to `ω₀`. -/
theorem curvature_inverse (ω₀ c : R) (hc : c * (2 * ω₀) = 1) : (2 * c) * ω₀ = 1 := by
  linear_combination hc

-- `m_star_sq` restated the hypothesis `h0` as a theorem and derived nothing;
-- retired to fsh-guts/retired-lean/vacuous-batch2/ on 2026-12-15 (owner card
-- "Fix all 30 in batches now"). The statement stays a hypothesis: use `h0`.

theorem g_eq (r ri : R) (h : r * ri = 1) : (r - ri) ^ 2 = r ^ 2 + ri ^ 2 - 2 := by
  linear_combination (-2) * h

/-- Masses read off the chains combine in series in the masses themselves. -/
theorem reduced_of_chain (ω₁ ω₂ s i₁ i₂ : R) (hs : s * (ω₁ + ω₂) = 1)
    (h₁ : ω₁ * i₁ = 1) (h₂ : ω₂ * i₂ = 1) :
    QOU.Observations.ReducedMassFromNetwork.mu ω₁ ω₂ s * (i₁ + i₂) = 1 :=
  QOU.Observations.ReducedMassFromNetwork.inv_mu ω₁ ω₂ s i₁ i₂ hs h₁ h₂

/-- Negative: series addition of the ground conductances `gᵢ = ωᵢ²` is a different law.
Witness: ω₁ = ω₂ = 1 gives `μ² = 1/4`, while the conductance series value is `1/2`. -/
theorem mu_sq_ne_series_g :
    (QOU.Observations.ReducedMassFromNetwork.mu (1 : ℚ) 1 (1 / 2)) ^ 2
      ≠ QOU.Observations.ReducedMassFromNetwork.mu ((1 : ℚ) ^ 2) ((1 : ℚ) ^ 2) (1 / 2) := by
  unfold QOU.Observations.ReducedMassFromNetwork.mu
  norm_num

end QOU.Observations.EffectiveMassFromChain
