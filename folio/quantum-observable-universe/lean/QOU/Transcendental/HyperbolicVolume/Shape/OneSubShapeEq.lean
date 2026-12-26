import QOU.Transcendental.HyperbolicVolume.Shape.ShapeEq

set_option autoImplicit false

/-!
# The shape of an ideal tetrahedron: `one_sub_shape_eq`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Shape`.

Archimedean step: T3 `one_sub_shape_eq`
-/

open Complex QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume

section
variable {o : ℂ} {R ψ1 ψ2 ψ3 : ℝ}

theorem one_sub_shape_eq (hR : 0 < R) (h12 : ψ1 < ψ2) (h23 : ψ2 < ψ3) (h31 : ψ3 < ψ1 + 2 * π) :
    1 - shape (o + R * exp ((ψ1 : ℂ) * I)) (o + R * exp ((ψ2 : ℂ) * I))
        (o + R * exp ((ψ3 : ℂ) * I))
      = ((Real.sin ((ψ3 - ψ2) / 2) / Real.sin ((ψ2 - ψ1) / 2) : ℝ) : ℂ)
          * exp ((((ψ3 - ψ1) / 2 - π : ℝ) : ℂ) * I) := by
  have s21 : 0 < Real.sin ((ψ2 - ψ1) / 2) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hR' : (R : ℂ) ≠ 0 := by exact_mod_cast hR.ne'
  have hd : exp ((ψ2 : ℂ) * I) - exp ((ψ1 : ℂ) * I) ≠ 0 := by
    rw [exp_sub_exp]
    exact mul_ne_zero (by exact_mod_cast (by positivity : (2 * Real.sin ((ψ2 - ψ1) / 2)) ≠ 0))
      (Complex.exp_ne_zero _)
  unfold shape
  rw [show o + R * exp ((ψ3 : ℂ) * I) - (o + R * exp ((ψ1 : ℂ) * I)) =
      R * (exp ((ψ3 : ℂ) * I) - exp ((ψ1 : ℂ) * I)) by ring,
    show o + R * exp ((ψ2 : ℂ) * I) - (o + R * exp ((ψ1 : ℂ) * I)) =
      R * (exp ((ψ2 : ℂ) * I) - exp ((ψ1 : ℂ) * I)) by ring,
    mul_div_mul_left _ _ hR', one_sub_div hd,
    show exp ((ψ2 : ℂ) * I) - exp ((ψ1 : ℂ) * I) - (exp ((ψ3 : ℂ) * I) - exp ((ψ1 : ℂ) * I)) =
      -(exp ((ψ3 : ℂ) * I) - exp ((ψ2 : ℂ) * I)) by ring,
    exp_sub_exp, exp_sub_exp, ← mul_neg, mul_div_mul_comm]
  have hneg : -exp (((((ψ3 + ψ2) / 2 + π / 2) : ℝ) : ℂ) * I) =
      exp (((((ψ3 + ψ2) / 2 + π / 2 - π) : ℝ) : ℂ) * I) := by
    rw [show ((((ψ3 + ψ2) / 2 + π / 2 - π) : ℝ) : ℂ) * I =
        ((((ψ3 + ψ2) / 2 + π / 2) : ℝ) : ℂ) * I - π * I by push_cast; ring,
      Complex.exp_sub, exp_pi_mul_I]
    ring
  rw [hneg, exp_div_exp]
  congr 1
  · push_cast; field_simp
  · congr 3; ring

end
end QOU.HyperbolicVolume
