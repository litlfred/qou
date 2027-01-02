import QOU.Transcendental.QCalculus.FiveTwoResurgence.CritDefs
import QOU.Transcendental.MathlibExt.StateHeight.NormPowLineThree
import QOU.Transcendental.MathlibExt.PowerStateExtension.IsPowerEq

/-!
# The third state integral near zero

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 third_small
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open Complex.StateHeight in
/-- **The state integral of `5₂` at `ζ = −1/b`** for `b = √t`: `t` times its absolute value tends to `0`. -/
theorem third_small {G : ℂ → ℂ → ℂ} (hG : IsPower 2 1 G) : ∀ b : ℝ, 0 < b → b ≤ 1 / 2 → b ^ 2 * ‖st G (-1) b‖ ≤ 16 * √b := by
  intro b hb hb1
  have bc : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  have bre : 0 < (b : ℂ).re := by simpa using hb
  have bn : ‖(b : ℂ)‖ < 1 := by rw [norm_real, Real.norm_of_nonneg hb.le]; linarith
  have bi : 0 < b⁻¹ := inv_pos.2 hb
  have hh : ‖half b‖ = 1 := by
    have e : (-(Real.pi * I * (((b : ℂ) ^ 2 + (b : ℂ)⁻¹ ^ 2 + 3) / 4)) : ℂ) =
        ((-(Real.pi * ((b ^ 2 + b⁻¹ ^ 2 + 3) / 4)) : ℝ) : ℂ) * I := by push_cast; ring
    rw [half, e, norm_exp_ofReal_mul_I]
  have Q : ((b : ℂ) + (b : ℂ)⁻¹).re = b + b⁻¹ := by rw [← ofReal_inv, add_re, ofReal_re, ofReal_re]
  have s : InStrip 2 1 (23 * b / 48) b (-(b : ℂ)⁻¹) := by
    constructor <;> rw [Q, neg_re, ← ofReal_inv, ofReal_re] <;> push_cast <;> linarith
  have k := norm_powLine_three hb hb1
  rw [← isPower_eq hG bre bn (by positivity) s] at k
  rw [st, Int.cast_neg, Int.cast_one, neg_one_mul, norm_mul, hh, one_mul]
  have q : b * √b⁻¹ = √b := by
    rw [Real.sqrt_inv, ← div_eq_mul_inv, Real.div_sqrt]
  calc _ ≤ b ^ 2 * (16 * (b⁻¹ * √b⁻¹)) := by gcongr
    _ = 16 * (b * √b⁻¹) := by field_simp
    _ = _ := by rw [q]

end QOU.QCalculus.FiveTwoResurgence
