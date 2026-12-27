import MathlibExt.EulerSeriesSquare
import QOU.Transcendental.MathlibExt.TwoLevelSummation.ThetaKernel
import QOU.Transcendental.MathlibExt.TwoLevelSummation.Expansion

/-!
# The `q`-Borel transform of the square of the `q`-Euler series: `borelCoeff_add_two`

A step of `Phi`.

Archimedean step: T2 borelCoeff_add_two
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology LaplaceKernel

/-- The `n`-th term of the `q`-Borel transform of `ŷ²`. -/
noncomputable def phiTerm (q ξ : ℂ) (n : ℕ) : ℂ :=
  (q ^ n ^ 2)⁻¹ * ξ ^ (2 * n) * ((q ^ n + ξ) / (q ^ n - ξ))

/-- `φ(ξ) = Σ q^(-n²) ξ^(2n) (qⁿ + ξ)/(qⁿ - ξ)`. -/
noncomputable def phi (q ξ : ℂ) : ℂ := ∑' n, phiTerm q ξ n

/-- The coefficients of the `q`-Borel transform of `ŷ²`. -/
noncomputable def borelCoeff (q : ℂ) (m : ℕ) : ℂ :=
  PowerSeries.coeff m (eulerSeries q ^ 2) * (q ^ (m * (m - 1) / 2))⁻¹

theorem borelCoeff_add_two {q : ℂ} (hq : q ≠ 0) (m : ℕ) :
    borelCoeff q (m + 2) = 2 + (q ^ (m + 1))⁻¹ * borelCoeff q m := by
  have e := triangle_step m
  have h := coeff_sq_add_two q m
  rw [show (m + 2) * (m + 1) / 2 = m + (m + 1) + m * (m - 1) / 2 from e] at h
  rw [borelCoeff, borelCoeff, h, e, pow_add, pow_add]
  have h1 := pow_ne_zero m hq
  have h2 := pow_ne_zero (m + 1) hq
  have h3 := pow_ne_zero (m * (m - 1) / 2) hq
  field_simp

end MathlibExt.TwoLevel
