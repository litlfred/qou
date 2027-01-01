import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.Edges.KernelCRe

/-!
# The other edges of the contour: `kernelC_bound`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `kernelC_bound`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth

namespace MathlibExt.MurakamiYokota

/-- The kernel on the horizontal edges and on the right edge. -/
theorem kernelC_bound {u : ℂ} (hu : 0 < u.re) (hu1 : ‖u‖ ≤ 1) : ∃ K : ℝ, 0 < K ∧ ∀ N : ℕ, 0 < N →
    ∀ (n : ℕ) (s : ℝ),
      ‖(1 + exp (2 * Real.pi * I * (n * (xiC u / N) + s) / (xiC u / N)))⁻¹‖ ≤ K ∧
      ‖(1 + exp (2 * Real.pi * I * (n * (xiC u / N) + I * s) / (xiC u / N)))⁻¹‖ ≤ K ∧
      ‖(1 + exp (2 * Real.pi * I * (n * (xiC u / N) + I * s) / (xiC u / N)))⁻¹‖ ≤
        K * Real.exp (N * (2 * Real.pi * u.re * s / ‖xiC u‖ ^ 2)) := by
  have hpi := Real.pi_gt_three
  have hξ := xiC_ne_zero hu1
  have hn : 0 < ‖xiC u‖ := norm_pos_iff.2 hξ
  have him : 0 < (xiC u).im := by
    rw [xiC_im]; linarith [(abs_le.1 ((abs_im_le_norm u).trans hu1)).1]
  obtain ⟨r1, r2⟩ := kernelC_re u
  obtain ⟨c, hc, h⟩ := exists_kernel_lower (l := 2 * Real.pi * I / xiC u) (by
    rw [r1]; positivity)
  obtain ⟨c', hc', h'⟩ := exists_kernel_lower (l := -(2 * Real.pi) / xiC u) (by
    rw [r2]; exact neg_ne_zero.2 (by positivity))
  refine ⟨c⁻¹ + c'⁻¹, by positivity, fun N hN n s => ?_⟩
  have hNc : (N : ℂ) ≠ 0 := by exact_mod_cast hN.ne'
  have h0 : xiC u / N ≠ 0 := div_ne_zero hξ hNc
  have i1 : 0 < c⁻¹ := inv_pos.2 hc
  have i2 : 0 < c'⁻¹ := inv_pos.2 hc'
  have e1 : 2 * Real.pi * I * s / (xiC u / N) = 2 * Real.pi * I / xiC u * ((N * s : ℝ) : ℂ) := by
    push_cast; field_simp
  have e2 : 2 * Real.pi * I * (I * s) / (xiC u / N) =
      -(2 * Real.pi) / xiC u * ((N * s : ℝ) : ℂ) := by
    push_cast; field_simp; linear_combination (s : ℂ) * I_sq
  rw [kernelC_shift h0, kernelC_shift h0, e1, e2, norm_inv, norm_inv]
  have k := h' (N * s)
  refine ⟨(inv_anti₀ hc (h _).1).trans (by linarith), (inv_anti₀ hc' k.1).trans (by linarith), ?_⟩
  have h1 := inv_anti₀ (by positivity) k.2
  rw [mul_inv, ← Real.exp_neg, r2] at h1
  refine h1.trans ?_
  rw [show -(-(2 * Real.pi * u.re / ‖xiC u‖ ^ 2) * (N * s)) =
    N * (2 * Real.pi * u.re * s / ‖xiC u‖ ^ 2) by ring]
  gcongr; linarith

end MathlibExt.MurakamiYokota
