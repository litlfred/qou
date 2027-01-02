import MathlibExt.FiveTermUnitCircle
import QOU.Transcendental.MassTheory.Cl2PentagonFromBlochWigner

/-!
# Five angles that close a pentagon

The five arguments `x, y, y/x, (1 - x⁻¹)/(1 - y⁻¹), (1 - x)/(1 - y)` of the five-term relation lie
on the unit circle together only if `y = x⁻¹`. Then they are `x, x⁻¹, x⁻², -x⁻¹, -x`.

Archimedean step: T1 closure_iff

## References
- [zagier1986] the five-term relation of the dilogarithm
- [leitner2026] prop:cl2-pentagon-unit-circle
-/

set_option autoImplicit false

open Complex

namespace QOU.Archimedean.Cl2PentagonUnitCircle

/-- **Five angles close a pentagon iff they come from one point of the circle.** -/
-- Ref: [leitner2026] prop:cl2-pentagon-unit-circle
theorem closure_iff (c : Fin 5 → ℝ) :
    SubstantiveFillers.cl2PentagonClosure c ↔
      exp (c 0 * I) ^ 2 ≠ 1 ∧ exp (c 1 * I) = (exp (c 0 * I))⁻¹ ∧
        exp (c 2 * I) = (exp (c 0 * I))⁻¹ ^ 2 ∧ exp (c 3 * I) = -(exp (c 0 * I))⁻¹ ∧
        exp (c 4 * I) = -exp (c 0 * I) := by
  have hx0 : exp (c 0 * I) ≠ 0 := exp_ne_zero _
  constructor
  · rintro ⟨x, y, hx, hx1, hy, hy1, hxy, e0, e1, e2, e3, e4⟩
    rw [e0, e1, e2, e3, e4]
    have nx : ‖x‖ = 1 := e0 ▸ norm_exp_ofReal_mul_I _
    have ny : ‖y‖ = 1 := e1 ▸ norm_exp_ofReal_mul_I _
    have h1x : 1 - x ≠ 0 := sub_ne_zero.mpr hx1.symm
    have h1y : 1 - y ≠ 0 := sub_ne_zero.mpr hy1.symm
    have hn : ‖1 - x‖ = ‖1 - y‖ := by
      have h := norm_exp_ofReal_mul_I (c 4)
      rwa [e4, norm_div, div_eq_one_iff_eq (norm_ne_zero_iff.mpr h1y)] at h
    have key : ∀ z : ℂ, ‖z‖ = 1 → (1 - z) * (1 - z⁻¹) = ((‖1 - z‖ ^ 2 : ℝ) : ℂ) := fun z hz => by
      rw [inv_eq_conj hz, ← normSq_eq_norm_sq, normSq_eq_conj_mul_self, map_sub, map_one, mul_comm]
    have h := (FiveTermUnitCircle.chord_eq_iff (Units.mk0 x hx) (Units.mk0 y hy)).mp (by
      simpa only [Units.val_mk0, Units.val_inv_eq_inv_val] using
        (key x nx).trans (by rw [hn, key y ny]))
    have hy' : y = x⁻¹ := by
      rcases mul_eq_zero.mp h with h | h
      · exact absurd (sub_eq_zero.mp h) hxy
      · exact eq_inv_of_mul_eq_one_right (sub_eq_zero.mp h)
    subst hy'
    refine ⟨fun h2 => hxy (eq_inv_of_mul_eq_one_left (by rw [← sq, h2])), rfl, ?_, ?_, ?_⟩
    · rw [sq, div_eq_mul_inv]
    · rw [inv_inv, div_eq_iff h1x]
      linear_combination -mul_inv_cancel₀ hx
    · rw [div_eq_iff h1y]
      linear_combination -mul_inv_cancel₀ hx
  · rintro ⟨h2, e1, e2, e3, e4⟩
    set x := exp (c 0 * I)
    have hx1 : x ≠ 1 := fun h => h2 (by rw [h, one_pow])
    have h1x : 1 - x ≠ 0 := sub_ne_zero.mpr hx1.symm
    have hi1 : x⁻¹ ≠ 1 := fun h => hx1 (inv_eq_one.mp h)
    refine ⟨x, x⁻¹, hx0, hx1, inv_ne_zero hx0, hi1,
      fun h => h2 (by rw [sq]; nth_rewrite 2 [h]; exact mul_inv_cancel₀ hx0), rfl, e1, ?_, ?_, ?_⟩
    · rw [e2, sq, div_eq_mul_inv]
    · rw [e3, inv_inv, eq_div_iff h1x]
      linear_combination mul_inv_cancel₀ hx0
    · rw [e4, eq_div_iff (sub_ne_zero.mpr hi1.symm)]
      linear_combination mul_inv_cancel₀ hx0

end QOU.Archimedean.Cl2PentagonUnitCircle
