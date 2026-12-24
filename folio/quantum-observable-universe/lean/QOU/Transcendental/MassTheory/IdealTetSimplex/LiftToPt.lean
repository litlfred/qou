import QOU.Transcendental.MassTheory.IdealTetSimplex.ToPt

/-!
# Ideal tetrahedra as simplices: `lift_toPt`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MassTheory.IdealTetSimplex`.

Archimedean step: T3 `lift_toPt`
-/

set_option autoImplicit false

namespace QOU.Core.HermitianCone

open Complex QOU.HyperbolicVolume QOU.Core.PlacedTetSides QOU.Core.CuspLinkTriangle QOU.Core.IdealTetSideForms
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.UnitSphereInversion

theorem lift_toPt {X : ℝ × ℂ × ℝ} (hQ : 0 ≤ Q X) (hc : X.2.2 ≠ 0) : lift (toPt X) = X.2.2⁻¹ • X := by
  have h : nsq (toPt X) = X.2.2⁻¹ * X.1 := by
    have h1 : Real.sqrt (Q X) ^ 2 = Q X := Real.sq_sqrt hQ
    have h2 : X.2.2⁻¹ * X.2.2 = 1 := inv_mul_cancel₀ hc
    show (X.2.1.re / X.2.2) ^ 2 + (X.2.1.im / X.2.2) ^ 2 + (Real.sqrt (Q X) / X.2.2) ^ 2 = _
    have h3 : Q X = X.1 * X.2.2 - (X.2.1.re * X.2.1.re + X.2.1.im * X.2.1.im) := rfl
    simp only [div_eq_mul_inv, mul_pow, h1]
    rw [h3]
    linear_combination (X.2.2⁻¹ * X.1) * h2
  refine Prod.ext h (Prod.ext (Complex.ext ?_ ?_) ?_)
  · show X.2.1.re / X.2.2 = (((X.2.2⁻¹ : ℝ) • X.2.1 : ℂ)).re
    rw [Complex.smul_re, smul_eq_mul, div_eq_inv_mul]
  · show X.2.1.im / X.2.2 = (((X.2.2⁻¹ : ℝ) • X.2.1 : ℂ)).im
    rw [Complex.smul_im, smul_eq_mul, div_eq_inv_mul]
  · exact (inv_mul_cancel₀ hc).symm

end QOU.Core.HermitianCone
