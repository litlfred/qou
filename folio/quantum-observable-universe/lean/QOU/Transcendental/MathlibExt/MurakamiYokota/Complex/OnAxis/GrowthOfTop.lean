import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.OnAxis.RateCImagEq

/-!
# The limit on the imaginary axis: `growth_of_top`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `growth_of_top`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo cLiTwoExt)
open BlochWignerLobachevsky (Cl_2_neg)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41)

namespace MathlibExt.MurakamiYokota

/-- Growth of the sum along a filter, from the growth of its largest term. -/
theorem growth_of_top {A J : ℕ → ℝ} {H : ℝ} (hH : 0 < H) {l : Filter ℕ} (hl : l ≤ atTop)
    (hb : ∀ᶠ N in l, A N - N ≤ J N ∧ J N ≤ N * (1 + A N)) (hA0 : ∀ᶠ N in l, 0 < A N)
    (hA : Tendsto (fun N : ℕ => Real.log (A N) / N) l (𝓝 H)) :
    Tendsto (fun N : ℕ => Real.log (J N) / N) l (𝓝 H) := by
  have hN2 : Tendsto (fun N : ℕ => (Real.log 2 + Real.log N) / N) l (𝓝 0) := by
    have := (tendsto_const_nhds (x := Real.log 2)).div_atTop
      (tendsto_natCast_atTop_atTop (R := ℝ)) |>.add log_div_tendsto_zero
    rw [add_zero] at this
    exact (this.congr fun N => (add_div _ _ _).symm).mono_left hl
  have h1 := hA.sub hN2
  have h2 := hA.add hN2
  rw [sub_zero] at h1
  rw [add_zero] at h2
  have hbig : ∀ᶠ N : ℕ in l, 2 * (N : ℝ) ≤ A N := by
    filter_upwards [h1.eventually (lt_mem_nhds hH), hA0, hl (eventually_gt_atTop 0)] with N a b c
    have hN : (0 : ℝ) < N := by exact_mod_cast c
    rw [← sub_div] at a
    have a' := (div_pos_iff_of_pos_right hN).1 a
    rw [← Real.log_mul two_ne_zero hN.ne'] at a'
    exact ((Real.log_lt_log_iff (by positivity) b).1 (by linarith)).le
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' h1 h2 ?_ ?_
  · filter_upwards [hbig, hA0, hb, hl (eventually_gt_atTop 0)] with N a b c d
    have hN : (1 : ℝ) ≤ N := by exact_mod_cast d
    have h3 : A N / 2 ≤ J N := by linarith [c.1]
    have h4 := Real.log_le_log (by positivity) h3
    rw [Real.log_div b.ne' two_ne_zero] at h4
    rw [← sub_div]
    refine div_le_div_of_nonneg_right ?_ (by linarith)
    linarith [Real.log_nonneg hN]
  · filter_upwards [hbig, hA0, hb, hl (eventually_gt_atTop 0)] with N a b c d
    have hN : (1 : ℝ) ≤ N := by exact_mod_cast d
    have h3 : J N ≤ 2 * N * A N := c.2.trans (by nlinarith)
    have h4 := Real.log_le_log (by linarith [c.1]) h3
    rw [Real.log_mul (by positivity) b.ne', Real.log_mul two_ne_zero (by positivity)] at h4
    rw [← add_div]
    exact div_le_div_of_nonneg_right (by linarith) (by linarith)

end MathlibExt.MurakamiYokota
