import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.MedianRay.SummablePowMono

/-!
# `coeff_borel_one`

A step of `MedianRay`.

Archimedean step: T2 coeff_borel_one
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

section

variable {G : ℂ → ℂ} {p lam : ℝ} {b : ℕ → ℂ} {ℓ : ℕ}

theorem coeff_borel_one (K : ℂ) (n : ℕ) : PowerSeries.coeff n (borel 1 (raySeries G p K)) =
    K * (bc p n * moment G p n / n.factorial) := by
  simp only [borel, raySeries, PowerSeries.coeff_mk, Gamma_nat_eq_factorial]; ring

end

end QOU.MassTheory.McSpiritRolenModularResurgence
