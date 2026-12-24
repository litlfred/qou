import Mathlib.Data.Complex.Basic
import QOU.GaussManin.TateCurveCusp
import Mathlib.Tactic

/-!
# The Legendre nodal fibre is `G_m` (algebra only)

Moved out of `QOU.Transcendental.MassTheory.PhiKohnoNormalisation` by the per-theorem
strangler (names and namespaces unchanged). Everything here is a ring identity over a
commutative ring `K` (or the field identities over `ℂ` relating the `Ring.inverse` form to the
division form): the nodal Legendre fibre `y² = x²(x−1)` has the `G_m` parametrisation
`x(t) = −4t/(1−t)²`, `y(t) = ε t x′(t)` with `ε² = −1`, and is the Tate cusp after
`(x, y) ↦ (u²x, u³(y + x/2))`, `u = 2ε`. No limit, integral, norm or transcendental function
occurs.
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace PhiKohnoNormalisation

section Algebra

variable {K : Type*} [CommRing K]

/-- `x(t) = −4t/(1−t)²`. -/
noncomputable def legendreX (t : K) : K := -4 * t * Ring.inverse ((1 - t) ^ 2)

/-- `x′(t) = −4(1+t)/(1−t)³`. -/
noncomputable def legendreXDeriv (t : K) : K := -4 * (1 + t) * Ring.inverse ((1 - t) ^ 3)

/-- `y(t) = −4ε t(1+t)/(1−t)³`, with `ε² = −1` the branch of `√(x − 1)` at the node. -/
noncomputable def legendreY (ε t : K) : K := -4 * ε * t * (1 + t) * Ring.inverse ((1 - t) ^ 3)

/-- **On the curve:** `y² = x²(x − 1)`, the Legendre fibre `y² = x(x−1)(x−λ)` at `λ = 0`. -/
theorem legendreCusp_on_curve (ε t : K) (hε : ε ^ 2 = -1) (ht : IsUnit (1 - t)) :
    legendreY ε t ^ 2 = legendreX t ^ 2 * (legendreX t - 1) := by
  have h : (1 - t) * Ring.inverse (1 - t) = 1 := Ring.mul_inverse_cancel _ ht
  unfold legendreX legendreY
  simp only [← Ring.inverse_pow]
  linear_combination (16 * t ^ 2 * (1 + t) ^ 2 * Ring.inverse (1 - t) ^ 6) * hε
    - 16 * t ^ 2 * Ring.inverse (1 - t) ^ 4 * ((1 - t) * Ring.inverse (1 - t) + 1) * h

/-- **`dx/y = ε⁻¹ · dt/t`:** `y(t) = ε · t · x′(t)`. A pure ring identity. -/
theorem legendreCusp_dx_over_y (ε t : K) : legendreY ε t = ε * t * legendreXDeriv t := by
  unfold legendreY legendreXDeriv; ring

/-- `x′` is the quotient-rule derivative of `x = N/D`, `N = −4t`, `D = (1−t)²`. -/
theorem legendreXDeriv_quotient_rule (t : K) (ht : IsUnit (1 - t)) :
    legendreXDeriv t = ((-4) * (1 - t) ^ 2 - (-4 * t) * (-2 * (1 - t))) *
      Ring.inverse (((1 - t) ^ 2) ^ 2) := by
  have h : (1 - t) * Ring.inverse (1 - t) = 1 := Ring.mul_inverse_cancel _ ht
  unfold legendreXDeriv
  simp only [← Ring.inverse_pow, ← pow_mul]
  linear_combination (4 * (1 + t) * Ring.inverse (1 - t) ^ 3) * h

open QOU.GaussManin.TateCurveCusp in
/-- **The Weierstrass isomorphism to the Tate cusp, `x`-part:** `x = u²·x_T` with `u = 2ε`. -/
theorem legendreX_eq_tate (ε t : K) (hε : ε ^ 2 = -1) :
    legendreX t = (2 * ε) ^ 2 * cuspX t := by
  unfold legendreX cuspX
  linear_combination (-4 * t * Ring.inverse ((1 - t) ^ 2)) * hε

open QOU.GaussManin.TateCurveCusp in
/-- **`y`-part:** `2y = u³(2y_T + x_T)` with `u = 2ε`. Together with `legendreX_eq_tate`, the
Legendre nodal fibre is the Tate cusp `y² + xy = x³` after `(x, y) ↦ (u²x, u³(y + x/2))`, under
which `dx/(2y)` becomes `u⁻¹ · dx_T/(2y_T + x_T) = u⁻¹ · dt/t`. -/
theorem legendreY_eq_tate (ε t : K) (hε : ε ^ 2 = -1) (ht : IsUnit (1 - t)) :
    2 * legendreY ε t = (2 * ε) ^ 3 * (2 * cuspY t + cuspX t) := by
  have h : (1 - t) * Ring.inverse (1 - t) = 1 := Ring.mul_inverse_cancel _ ht
  unfold legendreY cuspX cuspY
  simp only [← Ring.inverse_pow]
  linear_combination
    (-8 * ε * (2 * t ^ 2 * Ring.inverse (1 - t) ^ 3 + t * Ring.inverse (1 - t) ^ 2)) * hε
    + (-8 * ε * t * Ring.inverse (1 - t) ^ 2) * h

end Algebra

section FieldForm
open Complex

/-- `x(t) = −4t/(1−t)²` over `ℂ`. -/
noncomputable def legendreXC (t : ℂ) : ℂ := -4 * t / (1 - t) ^ 2

/-- `x′(t) = −4(1+t)/(1−t)³` over `ℂ`. -/
noncomputable def legendreXDerivC (t : ℂ) : ℂ := -4 * (1 + t) / (1 - t) ^ 3

/-- `y(t) = −4ε t(1+t)/(1−t)³` over `ℂ`. -/
noncomputable def legendreYC (ε t : ℂ) : ℂ := -4 * ε * t * (1 + t) / (1 - t) ^ 3

/-- Over `ℂ` the algebraic definitions are the analytic ones. -/
theorem legendreXC_eq (t : ℂ) : legendreXC t = legendreX t := by
  simp [legendreXC, legendreX, Ring.inverse_eq_inv', div_eq_mul_inv]

theorem legendreYC_eq (ε t : ℂ) : legendreYC ε t = legendreY ε t := by
  simp [legendreYC, legendreY, Ring.inverse_eq_inv', div_eq_mul_inv]

theorem legendreXDerivC_eq (t : ℂ) : legendreXDerivC t = legendreXDeriv t := by
  simp [legendreXDerivC, legendreXDeriv, Ring.inverse_eq_inv', div_eq_mul_inv]

theorem ne_zero_of_sq_eq_neg_one (ε : ℂ) (hε : ε ^ 2 = -1) : ε ≠ 0 := by
  rintro rfl; norm_num at hε

end FieldForm

end PhiKohnoNormalisation
end QOU.Archimedean
