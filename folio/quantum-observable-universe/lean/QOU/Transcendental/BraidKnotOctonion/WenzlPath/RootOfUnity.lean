import BraidKnotOctonion.WenzlPath.AlcovePositivity
import Mathlib.Analysis.Complex.Order
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# The quantum integers at `e^{±2πi/e}` are nonnegative below `e`

Theorem 3.6(b) of Wenzl 1988 is about `q = e^{±2πi/e}`. The proof in `BraidKnotOctonion.WenzlPath` uses four
properties of a square root `u` of `q`: `ū = u⁻¹`, `u^{2x} - 1` is a unit for `0 < |x| < e`, `u^{2e} = 1`, and
`[d] = (u^d - u^{-d})/(u - u⁻¹) ≥ 0` for `0 < d < e`. Here they are proved for `u = e^{±πi/e}`, where
`[d] = sin(πd/e)/sin(π/e)`.

Archimedean step: T3 rootOfUnity_exp
-/

set_option autoImplicit false

namespace QOU.WenzlPath.Alcove

open Complex QOU.SchurWeyl.SemisimpleCriterion
open scoped ComplexOrder

/-- For `e ≥ 3`, `ε = ± 1` and `u = e^{πi ε/e}`: `ū = u⁻¹`, `q = u²` is a primitive `e`-th root of unity in the
sense of `Root`, and `[d] ≥ 0` for `0 < d < e`. -/
theorem rootOfUnity_exp {e : ℕ} (he : 3 ≤ e) (ε : ℤˣ) (u : ℂˣ)
    (hu : (u : ℂ) = exp ((ε : ℤ) * (Real.pi / e : ℝ) * I)) :
    star (u : ℂ) = ((u⁻¹ : ℂˣ) : ℂ) ∧ Root u e ∧ PosRoot u e := by
  have hz : ∀ d : ℤ, ((u ^ d : ℂˣ) : ℂ) = exp ((ε : ℤ) * (d * (Real.pi / e) : ℝ) * I) := fun d => by
    rw [Units.val_zpow_eq_zpow_val, hu, ← exp_int_mul]
    congr 1; push_cast; ring
  have hbr : ∀ d : ℤ, br u d = (ε : ℤ) * (2 * I) * (Real.sin (d * (Real.pi / e)) : ℝ) := fun d => by
    rw [br, hz, hz, ofReal_sin]
    rcases Int.units_eq_one_or ε with rfl | rfl
    · simp only [Units.val_one, Int.cast_one, one_mul, Int.cast_neg, neg_mul, ofReal_neg]
      rw [Complex.sin, neg_mul]
      linear_combination
        (-(cexp (-(↑(↑d * (Real.pi / ↑e) : ℝ) * I)) - cexp (↑(↑d * (Real.pi / ↑e) : ℝ) * I))) * I_sq
    · simp only [Units.val_neg, Units.val_one, Int.cast_neg, Int.cast_one, one_mul, neg_mul, ofReal_neg,
        mul_neg, neg_neg]
      rw [Complex.sin, neg_mul]
      linear_combination
        ((cexp (-(↑(↑d * (Real.pi / ↑e) : ℝ) * I)) - cexp (↑(↑d * (Real.pi / ↑e) : ℝ) * I))) * I_sq
  have he0 : (0 : ℝ) < e := by exact_mod_cast (by omega : 0 < e)
  have hsin : ∀ d : ℕ, 0 < d → d < e → 0 < Real.sin (d * (Real.pi / e)) := fun d h0 h1 => by
    apply Real.sin_pos_of_pos_of_lt_pi
    · have : (0 : ℝ) < d := by exact_mod_cast h0
      positivity
    · rw [← mul_div_assoc, div_lt_iff₀ he0, mul_comm]
      exact mul_lt_mul_of_pos_left (by exact_mod_cast h1) Real.pi_pos
  have hne : ∀ d : ℕ, 0 < d → d < e → br u d ≠ 0 := fun d h0 h1 => by
    rw [hbr]
    refine mul_ne_zero (mul_ne_zero ?_ (by simp)) ?_
    · exact_mod_cast ε.ne_zero
    · exact_mod_cast (hsin d h0 h1).ne'
  refine ⟨?_, ⟨he, fun x hx hb => ?_, ?_⟩, fun d h0 h1 => ?_⟩
  · have h2 := hz (-1)
    rw [zpow_neg_one] at h2
    rw [hu, h2, Complex.star_def, ← exp_conj]
    congr 1
    simp
  · have h1 : br u x ≠ 0 := by
      rcases lt_or_gt_of_ne hx with h2 | h2
      · have := hne x.natAbs (by omega) (by omega)
        rwa [show ((x.natAbs : ℕ) : ℤ) = -x by omega, br_neg, neg_ne_zero] at this
      · have := hne x.natAbs (by omega) (by omega)
        rwa [show ((x.natAbs : ℕ) : ℤ) = x by omega] at this
    rw [br_eq] at h1
    exact isUnit_iff_ne_zero.2 (right_ne_zero_of_mul h1)
  · have h2 : (e : ℂ) ≠ 0 := by exact_mod_cast (by omega : e ≠ 0)
    rw [QOU.BraidKnot.SeminormalGeneral.qpow2, hz, exp_eq_one_iff]
    refine ⟨ε, ?_⟩
    push_cast
    linear_combination (2 * (ε : ℤ) * Real.pi * I : ℂ) * mul_inv_cancel₀ h2
  · have h2 := hne 1 one_pos (by omega)
    have h3 : br u d * Ring.inverse (br u 1)
        = ((Real.sin (d * (Real.pi / e)) / Real.sin ((1 : ℕ) * (Real.pi / e)) : ℝ) : ℂ) := by
      rw [Ring.inverse_eq_inv', ← div_eq_mul_inv, div_eq_iff (by exact_mod_cast h2)]
      have h4 := (hsin 1 one_pos (by omega)).ne'
      have h5 : ((Real.sin ((1 : ℕ) * (Real.pi / e)) : ℝ) : ℂ) ≠ 0 := by exact_mod_cast h4
      rw [show (1 : ℤ) = ((1 : ℕ) : ℤ) from rfl, hbr, hbr, ofReal_div]
      simp only [Int.cast_natCast]
      linear_combination
        -(((ε : ℤ) : ℂ) * (2 * I)) * div_mul_cancel₀ ((Real.sin (d * (Real.pi / e)) : ℝ) : ℂ) h5
    rw [h3]
    exact_mod_cast (div_pos (hsin d h0 h1) (hsin 1 one_pos (by omega))).le

end QOU.WenzlPath.Alcove
