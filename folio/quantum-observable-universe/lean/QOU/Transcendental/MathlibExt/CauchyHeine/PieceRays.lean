import QOU.Transcendental.MathlibExt.CauchyHeine.Defs

/-!
# The pieces on the lower imaginary axis and on the positive axis

One step of the chain in `FurtherSingularities.lean`.

Rewrite the exponents.

Archimedean step: T3 piece_rays
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- The pieces on `−iℝ₊` and `ℝ₊` are Laplace integrals with parameters `−iζ` and `−ζ`. -/
theorem piece_rays {r : ℝ} (L U D : ℂ → ℂ) (ζ : ℂ) :
    (∫ x in dom r 4, wt r L U D 4 x * ((node r 4 x)⁻¹ ^ 2 * exp (ζ * (node r 4 x)⁻¹)) =
      -∫ t in Ioc 0 r, wt r L U D 4 t * (exp (-(-I * ζ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2)) ∧
    ∫ x in dom r 5, wt r L U D 5 x * ((node r 5 x)⁻¹ ^ 2 * exp (ζ * (node r 5 x)⁻¹)) =
      ∫ t in Ioc 0 r, wt r L U D 5 t * (exp (-(-ζ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) := by
  constructor
  · rw [← integral_neg]
    refine integral_congr_ae (Eventually.of_forall fun t => ?_)
    change wt r L U D 4 t * ((-((t : ℂ) * I))⁻¹ ^ 2 * exp (ζ * (-((t : ℂ) * I))⁻¹)) = _
    rw [inv_neg, mul_inv, inv_I, show ζ * -((t : ℂ)⁻¹ * -I) = -(-I * ζ * (t : ℂ)⁻¹) by ring, neg_sq, mul_pow,
      neg_sq, I_sq]
    ring
  · refine integral_congr_ae (Eventually.of_forall fun t => ?_)
    change wt r L U D 5 t * ((t : ℂ)⁻¹ ^ 2 * exp (ζ * (t : ℂ)⁻¹)) = _
    simp only
    rw [neg_mul, neg_neg]; ring

end Complex.CauchyHeine
