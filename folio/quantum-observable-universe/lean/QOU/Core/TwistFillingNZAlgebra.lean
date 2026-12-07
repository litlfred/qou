import Mathlib.Analysis.Complex.Basic

/-!
# Algebra of the twist-filling Neumann–Zagier bound

Moved out of `QOU.Transcendental.TwistFillingNZ` by the per-theorem strangler (names and
namespace unchanged). Every statement here is exact: membership of `1 - z` and `z` in the slit
plane when `0 < Im z`, the norm of a real multiple of `y` for a parameter in `[0,1]`, and the
norm of `k + i` for an integer `k` (`‖k + i‖² = k² + 1`, hence `28 ≤ ‖k + i‖` once `800 ≤ k² + 1`).
No limit, no exponential, no `π`.
-/

set_option autoImplicit false

namespace QOU.Transcendental.TwistFillingNZ

open Complex

theorem one_sub_mem_slitPlane {z : ℂ} (hz : 0 < z.im) : 1 - z ∈ slitPlane := by
  rw [mem_slitPlane_iff]; right; simp; linarith

theorem mem_slitPlane_of_im_pos {z : ℂ} (hz : 0 < z.im) : z ∈ slitPlane := by
  rw [mem_slitPlane_iff]; right; exact ne_of_gt hz

theorem norm_ofReal_mul_le {t : ℝ} (ht : t ∈ Set.Icc (0 : ℝ) 1) (y : ℂ) :
    ‖(t : ℂ) * y‖ ≤ ‖y‖ := by
  rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg ht.1]
  nlinarith [norm_nonneg y, ht.2]

theorem normSq_k_add_I (k : ℤ) : ‖(k : ℂ) + I‖ ^ 2 = (k : ℝ) ^ 2 + 1 := by
  rw [← Complex.normSq_eq_norm_sq, Complex.normSq_apply]; simp; ring

theorem norm_k_add_I_ge {k : ℤ} (hk : (800 : ℝ) ≤ (k : ℝ) ^ 2 + 1) : 28 ≤ ‖(k : ℂ) + I‖ := by
  have h := normSq_k_add_I k
  nlinarith [norm_nonneg ((k : ℂ) + I)]


end QOU.Transcendental.TwistFillingNZ
