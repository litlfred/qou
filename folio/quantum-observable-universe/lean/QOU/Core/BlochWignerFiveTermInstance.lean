import Mathlib.Analysis.Complex.Basic
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import Mathlib.Tactic

/-!
# The five-term Bloch–Wigner instance: the algebraic part

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance`**
(per-theorem strangler, `skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old
name and namespace. Field identities for the five arguments `y/x`, `(1−x⁻¹)/(1−y⁻¹)`,
`(1−x)/(1−y)`, the imaginary-part bookkeeping `im_comb`, `im_comb2`, and the real rank of `ℂ`.
-/

open Complex

namespace QOU.Archimedean.FiveTermProof

section Args
variable {x y : ℂ} (hx0 : x ≠ 0) (hx1 : x ≠ 1) (hy0 : y ≠ 0) (hy1 : y ≠ 1) (hxy : x ≠ y)
include hx0 hx1 hy0 hy1 hxy

set_option linter.unusedSectionVars false in
theorem f4_eq : (1 - x⁻¹) / (1 - y⁻¹) = (1 - x) * y / ((1 - y) * x) := by
  have hB : (1 : ℂ) - y ≠ 0 := sub_ne_zero.2 (Ne.symm hy1)
  have hB' : (1 : ℂ) - y⁻¹ ≠ 0 := sub_ne_zero.2 fun h => hy1 (inv_eq_one.mp h.symm)
  rw [div_eq_div_iff hB' (mul_ne_zero hB hx0)]
  have ex := mul_inv_cancel₀ hx0
  have ey := mul_inv_cancel₀ hy0
  linear_combination (y - 1) * ex + (1 - x) * ey

set_option linter.unusedSectionVars false in
theorem one_sub_f4 : 1 - (1 - x) * y / ((1 - y) * x) = (x - y) / ((1 - y) * x) := by
  have hB : (1 : ℂ) - y ≠ 0 := sub_ne_zero.2 (Ne.symm hy1)
  have hD : (1 - y) * x ≠ 0 := mul_ne_zero hB hx0
  rw [eq_div_iff hD, sub_mul, div_mul_cancel₀ _ hD]
  ring

end Args

theorem im_comb {a b c e : ℂ} (h : a + b - c + e = 0) (v : ℂ) :
    (a * v).im - 0 + (b * v).im - (c * v).im + (e * v).im = 0 := by
  have h2 := congrArg (fun K => (K * v).im) h
  simp only [add_mul, sub_mul, Complex.add_im, Complex.sub_im, zero_mul, Complex.zero_im] at h2
  linarith

theorem im_comb2 {a b c e : ℂ} (h : -a + b - c + e = 0) (v : ℂ) :
    0 - (a * v).im + (b * v).im - (c * v).im + (e * v).im = 0 := by
  have h2 := congrArg (fun K => (K * v).im) h
  simp only [add_mul, sub_mul, neg_mul, Complex.add_im, Complex.sub_im, Complex.neg_im, zero_mul,
    Complex.zero_im] at h2
  linarith

section Deriv
variable {x y : ℂ} (hx0 : x ≠ 0) (hx1 : x ≠ 1) (hy0 : y ≠ 0) (hy1 : y ≠ 1) (hxy : x ≠ y)
include hx0 hx1 hy0 hy1 hxy

theorem args_ok :
    (y / x ≠ 0 ∧ y / x ≠ 1) ∧
    ((1 - x⁻¹) / (1 - y⁻¹) ≠ 0 ∧ (1 - x⁻¹) / (1 - y⁻¹) ≠ 1) ∧
    ((1 - x) / (1 - y) ≠ 0 ∧ (1 - x) / (1 - y) ≠ 1) := by
  have hA : (1 : ℂ) - x ≠ 0 := sub_ne_zero.2 (Ne.symm hx1)
  have hB : (1 : ℂ) - y ≠ 0 := sub_ne_zero.2 (Ne.symm hy1)
  have hZ : x - y ≠ 0 := sub_ne_zero.2 hxy
  refine ⟨⟨div_ne_zero hy0 hx0, ?_⟩, ⟨?_, ?_⟩, ⟨div_ne_zero hA hB, ?_⟩⟩
  · intro h; rw [div_eq_one_iff_eq hx0] at h; exact hxy h.symm
  · rw [f4_eq hx0 hx1 hy0 hy1 hxy]; exact div_ne_zero (mul_ne_zero hA hy0) (mul_ne_zero hB hx0)
  · intro h
    have h2 := one_sub_f4 hx0 hx1 hy0 hy1 hxy
    rw [← f4_eq hx0 hx1 hy0 hy1 hxy, h, sub_self] at h2
    exact div_ne_zero hZ (mul_ne_zero hB hx0) h2.symm
  · intro h; rw [div_eq_one_iff_eq hB] at h; exact hxy (by linear_combination -h)

end Deriv

theorem one_lt_rank_complex : 1 < Module.rank ℝ ℂ := by
  rw [Complex.rank_real_complex]; norm_num

end QOU.Archimedean.FiveTermProof
