import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.SmallData.ExistsSmallData

/-!
# The other edges of the contour: `interpC_norm_le`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `interpC_norm_le`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth

namespace MathlibExt.MurakamiYokota

theorem interpC_norm_le {u : ℂ} (hu : 0 < u.re) : ∃ K : ℝ, 0 < K ∧ ∀ N : ℕ, 0 < N → ∀ w : ℂ,
    |w.re| ≤ u.re →
      ‖interpC u (xiC u / N) (w - xiC u / N / 2)‖ ≤ K * Real.exp (N * rateC u w) := by
  obtain ⟨C, hC, h⟩ := interpC_half_eq hu (ρ := u.re / 2) (by linarith)
  refine ⟨Real.exp C * (‖exp (-(u / 2)) / (1 - exp (-u))‖ + 1), by positivity, fun N hN w hw => ?_⟩
  obtain ⟨r, h1, -, h2⟩ := h N hN w (abs_le.1 hw).1 (abs_le.1 hw).2
  have e : expoC u w / (xiC u / N) = ((N : ℝ) : ℂ) * (expoC u w / xiC u) := by
    rw [div_div_eq_mul_div, Complex.ofReal_natCast]; ring
  rw [h2, norm_mul, norm_exp, Complex.add_re, e, Complex.re_ofReal_mul, Real.exp_add]
  have h3 : Real.exp r.re ≤ Real.exp C := Real.exp_le_exp.2 ((re_le_norm r).trans h1)
  have h4 := norm_nonneg (exp (-(u / 2)) / (1 - exp (-u)))
  have h5 := (Real.exp_pos (N * rateC u w)).le
  unfold rateC at h5 ⊢
  calc _ ≤ Real.exp (N * (expoC u w / xiC u).re) * Real.exp C *
        (‖exp (-(u / 2)) / (1 - exp (-u))‖ + 1) := by gcongr; linarith
    _ = _ := by ring

end MathlibExt.MurakamiYokota
