import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.Edges.KernelCBound

/-!
# The other edges of the contour: `xiC_facts`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `xiC_facts`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth

namespace MathlibExt.MurakamiYokota

theorem xiC_facts {u : ℂ} (hu : ‖u‖ ≤ 1 / 10) : 6.1 ≤ (xiC u).im ∧ (xiC u).im ≤ 6.4 ∧
    2 * Real.pi - 1 / 10 ≤ (xiC u).im ∧ (xiC u).im ≤ 5 * Real.pi / 2 ∧
    1 ≤ ‖xiC u‖ ∧ ‖xiC u‖ ^ 2 ≤ 41 := by
  have h1 := Real.pi_gt_d2
  have h2 := Real.pi_lt_d2
  obtain ⟨h3, h4⟩ := abs_le.1 ((abs_im_le_norm u).trans hu)
  have h5 := (abs_re_le_norm u).trans hu
  have e := xiC_im u
  have a1 : 6.1 ≤ (xiC u).im := by rw [e]; norm_num at *; linarith
  have a2 : (xiC u).im ≤ 6.4 := by rw [e]; norm_num at *; linarith
  refine ⟨a1, a2, by rw [e]; linarith, by rw [e]; linarith, ?_, ?_⟩
  · refine le_trans ?_ ((le_abs_self _).trans (abs_im_le_norm (xiC u)))
    norm_num at a1; linarith
  · rw [← Complex.normSq_eq_norm_sq, Complex.normSq_apply, xiC_re]
    norm_num at a1 a2
    nlinarith [abs_nonneg u.re, sq_abs u.re]

end MathlibExt.MurakamiYokota
