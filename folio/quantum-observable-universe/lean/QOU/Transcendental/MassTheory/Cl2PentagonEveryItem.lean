import QOU.Transcendental.MassTheory.Cl2PentagonUnitCircle
import QOU.Transcendental.MassTheory.ClausenDoubleAngleSeries

/-!
# The five-term relation on the unit circle: every item of the page

One theorem for the page `appendix-formalisation-notes/cl2-pentagon-unit-circle`.

Archimedean step: T1 cl2_pentagon_every_item
-/

set_option autoImplicit false

open Complex
open _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky

open QOU.Archimedean.ClausenDoubleAngleSeries

namespace QOU.Archimedean.Cl2PentagonUnitCircle

/-- **The five-term relation on the unit circle is the duplication formula.** Let `x, y` be different
complex numbers, neither of them `0` or `1`.

1. The five arguments `x, y, y/x, (1 - x⁻¹)/(1 - y⁻¹), (1 - x)/(1 - y)` all have absolute value `1` if
   and only if `|x| = 1` and `y = x⁻¹`. They are then `x, x⁻¹, x⁻², -x⁻¹, -x`, and `x² ≠ 1`.
2. If `c 0, …, c 4` are angles of the five points, the alternating sum of the Clausen values is
   `2 Cl₂(θ) - 2 Cl₂(π - θ) - Cl₂(2θ)` with `θ = c 0`.

The right side is zero for every angle `θ`, by the duplication formula, so the sum is zero. -/
theorem cl2_pentagon_every_item :
    (∀ x y : ℂ, x ≠ 0 → x ≠ 1 → y ≠ 0 → y ≠ 1 → x ≠ y →
      ((‖x‖ = 1 ∧ ‖y‖ = 1 ∧ ‖y / x‖ = 1 ∧ ‖(1 - x⁻¹) / (1 - y⁻¹)‖ = 1 ∧ ‖(1 - x) / (1 - y)‖ = 1) ↔
        ‖x‖ = 1 ∧ y = x⁻¹) ∧
      (‖x‖ = 1 → y = x⁻¹ → y / x = x⁻¹ ^ 2 ∧ (1 - x⁻¹) / (1 - y⁻¹) = -x⁻¹ ∧
        (1 - x) / (1 - y) = -x ∧ x ^ 2 ≠ 1) ∧
      ∀ c : Fin 5 → ℝ, exp (c 0 * I) = x → exp (c 1 * I) = y → exp (c 2 * I) = y / x →
        exp (c 3 * I) = (1 - x⁻¹) / (1 - y⁻¹) → exp (c 4 * I) = (1 - x) / (1 - y) →
        Cl_2 (c 0) - Cl_2 (c 1) + Cl_2 (c 2) - Cl_2 (c 3) + Cl_2 (c 4) =
          2 * Cl_2 (c 0) - 2 * Cl_2 (Real.pi - c 0) - Cl_2 (2 * c 0) ∧
        Cl_2 (c 0) - Cl_2 (c 1) + Cl_2 (c 2) - Cl_2 (c 3) + Cl_2 (c 4) = 0) ∧
    ∀ θ : ℝ, Cl_2 (2 * θ) = 2 * Cl_2 θ - 2 * Cl_2 (Real.pi - θ) := by
  have hang : ∀ z : ℂ, ‖z‖ = 1 → exp (arg z * I) = z := fun z hz => by
    have := norm_mul_exp_arg_mul_I z
    rwa [hz, ofReal_one, one_mul] at this
  have hval : ∀ x : ℂ, x ≠ 0 → x ≠ 1 → x ≠ x⁻¹ → x⁻¹ / x = x⁻¹ ^ 2 ∧
      (1 - x⁻¹) / (1 - x⁻¹⁻¹) = -x⁻¹ ∧ (1 - x) / (1 - x⁻¹) = -x ∧ x ^ 2 ≠ 1 := by
    intro x h0 h1 hne
    have h1x : 1 - x ≠ 0 := sub_ne_zero.mpr h1.symm
    have hi1 : 1 - x⁻¹ ≠ 0 := sub_ne_zero.mpr fun h => h1 (inv_eq_one.mp h.symm)
    refine ⟨by rw [sq, div_eq_mul_inv], ?_, ?_,
      fun h2 => hne (eq_inv_of_mul_eq_one_left (by rw [← sq, h2]))⟩
    · rw [inv_inv, div_eq_iff h1x]
      linear_combination -mul_inv_cancel₀ h0
    · rw [div_eq_iff hi1]
      linear_combination -mul_inv_cancel₀ h0
  refine ⟨fun x y hx hx1 hy hy1 hxy => ⟨⟨?_, ?_⟩, ?_, ?_⟩, Cl_2_double_angle⟩
  · rintro ⟨n0, n1, n2, n3, n4⟩
    refine ⟨n0, ?_⟩
    have h := (closure_iff ![arg x, arg y, arg (y / x), arg ((1 - x⁻¹) / (1 - y⁻¹)),
      arg ((1 - x) / (1 - y))]).1 ⟨x, y, hx, hx1, hy, hy1, hxy, hang _ n0, hang _ n1, hang _ n2,
        hang _ n3, hang _ n4⟩
    have h1 := h.2.1
    rwa [show exp ((![arg x, arg y, arg (y / x), arg ((1 - x⁻¹) / (1 - y⁻¹)),
      arg ((1 - x) / (1 - y))] 1 : ℝ) * I) = y from hang _ n1,
      show exp ((![arg x, arg y, arg (y / x), arg ((1 - x⁻¹) / (1 - y⁻¹)),
      arg ((1 - x) / (1 - y))] 0 : ℝ) * I) = x from hang _ n0] at h1
  · rintro ⟨n0, rfl⟩
    obtain ⟨e2, e3, e4, -⟩ := hval x hx hx1 hxy
    rw [e2, e3, e4]
    simp [n0]
  · rintro - rfl
    exact hval x hx hx1 hxy
  · intro c e0 e1 e2 e3 e4
    have h := pentagonSum_eq (c := c) ⟨x, y, hx, hx1, hy, hy1, hxy, e0, e1, e2, e3, e4⟩
    refine ⟨h, ?_⟩
    rw [h, Cl_2_double_angle]
    ring

end QOU.Archimedean.Cl2PentagonUnitCircle
