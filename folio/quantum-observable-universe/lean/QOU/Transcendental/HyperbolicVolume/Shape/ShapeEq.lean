import QOU.Transcendental.HyperbolicVolume.Shape.ArgRealMulExp

set_option autoImplicit false

/-!
# The shape of an ideal tetrahedron: `shape_eq`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Shape`.

Archimedean step: T3 `shape_eq`
-/

open Complex QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume

section
variable {o : ℂ} {R ψ1 ψ2 ψ3 : ℝ}

theorem shape_eq (hR : 0 < R) (h12 : ψ1 < ψ2) (h23 : ψ2 < ψ3) (h31 : ψ3 < ψ1 + 2 * π) :
    shape (o + R * exp ((ψ1 : ℂ) * I)) (o + R * exp ((ψ2 : ℂ) * I)) (o + R * exp ((ψ3 : ℂ) * I))
      = ((Real.sin ((ψ3 - ψ1) / 2) / Real.sin ((ψ2 - ψ1) / 2) : ℝ) : ℂ)
          * exp ((((ψ3 - ψ2) / 2 : ℝ) : ℂ) * I) := by
  have s21 : 0 < Real.sin ((ψ2 - ψ1) / 2) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hR' : (R : ℂ) ≠ 0 := by exact_mod_cast hR.ne'
  unfold shape
  rw [show o + R * exp ((ψ3 : ℂ) * I) - (o + R * exp ((ψ1 : ℂ) * I)) =
      R * (exp ((ψ3 : ℂ) * I) - exp ((ψ1 : ℂ) * I)) by ring,
    show o + R * exp ((ψ2 : ℂ) * I) - (o + R * exp ((ψ1 : ℂ) * I)) =
      R * (exp ((ψ2 : ℂ) * I) - exp ((ψ1 : ℂ) * I)) by ring,
    mul_div_mul_left _ _ hR', exp_sub_exp, exp_sub_exp]
  have hs : ((2 * Real.sin ((ψ2 - ψ1) / 2) : ℝ) : ℂ) ≠ 0 := by
    exact_mod_cast (by positivity : (2 * Real.sin ((ψ2 - ψ1) / 2)) ≠ 0)
  rw [mul_div_mul_comm, exp_div_exp]
  congr 1
  · push_cast; field_simp
  · congr 3; ring

end
end QOU.HyperbolicVolume
