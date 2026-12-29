import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.PSeries

/-!
# A double series over a quadrant: `hasDerivAt_log_ray`

A step of `Tau`.

Archimedean step: T2 hasDerivAt_log_ray
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.EisensteinHalf

/-- The error of the trapezoid rule for `i / x` on the segment from `b` to `b + i`. -/
noncomputable def tau (b : ℂ) : ℂ := I / (2 * b) + I / (2 * (b + I)) - log (1 + I / b)

/-- The plane without the ray `-i[0, ∞)`. -/
def cutImag : Set ℂ := {b | b.re ≠ 0 ∨ 0 < b.im}

/-- The logarithm of `1 + ix / b` along the ray from `b` upward. -/
theorem hasDerivAt_log_ray {b : ℂ} (h : b ∈ cutImag) {x : ℝ} (hx : 0 ≤ x) :
    b + I * x ∈ cutImag ∧ b ≠ 0 ∧ b + I * x ≠ 0 ∧ 1 + I * x / b ∈ slitPlane ∧
      HasDerivAt (fun x : ℝ => log (1 + I * x / b)) (I / (b + I * x)) x := by
  have hne : ∀ {b : ℂ}, b ∈ cutImag → b ≠ 0 := by rintro b h rfl; simp [cutImag] at h
  have hadd : b + I * x ∈ cutImag := by
    rcases h with h | h
    · left; simpa using h
    · right; simp; linarith
  have hb := hne h
  have hs : 1 + I * x / b ∈ slitPlane := by
    have hn : 0 < normSq b := normSq_pos.2 hb
    have h1 : (1 + I * x / b).im = x * b.re / normSq b := by
      simp [div_im]
    have h2 : (1 + I * x / b).re = 1 + x * b.im / normSq b := by
      simp [div_re]
    rw [mem_slitPlane_iff, h1, h2]
    rcases hx.eq_or_lt with rfl | hx
    · left; simp
    by_cases hr : b.re = 0
    · left
      have : 0 < b.im := h.resolve_left (not_not.2 hr)
      positivity
    · right
      exact div_ne_zero (mul_ne_zero hx.ne' hr) hn.ne'
  have h4 := hne hadd
  refine ⟨hadd, hb, h4, hs, ?_⟩
  have h6 : HasDerivAt (fun x : ℝ => 1 + I * (x : ℂ) / b) (I / b) x := by
    simpa using (((hasDerivAt_id x).ofReal_comp.const_mul I).div_const b).const_add 1
  refine (h6.clog_real hs).congr_deriv ?_
  have : 1 + I * x / b = (b + I * x) / b := by field_simp
  rw [this]; field_simp

end MathlibExt.EisensteinHalf
