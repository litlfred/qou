import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.LeadingTerm.IntegralLimit

/-!
# The leading term: `leadC_ne_zero`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `leadC_ne_zero`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41)

namespace MathlibExt.MurakamiYokota

theorem leadC_ne_zero {u : ℂ} {δ : ℝ} (hd : SmallData u δ) : leadC u ≠ 0 := by
  have hξ := xiC_ne_zero (hd.small.trans (by norm_num : (1 / 10 : ℝ) ≤ 1))
  have h1 : expoDD u (saddle u) / xiC u ≠ 0 := fun h => by
    have := hd.second_pos
    rw [h] at this; simp at this
  unfold leadC
  refine mul_ne_zero (div_ne_zero I_ne_zero hξ) (mul_ne_zero
    (div_ne_zero (exp_ne_zero _) (one_sub_exp_neg_ne hd.pos)) ?_)
  rw [Complex.cpow_def_of_ne_zero (div_ne_zero (by simp [Real.pi_ne_zero]) h1)]
  exact exp_ne_zero _

end MathlibExt.MurakamiYokota
