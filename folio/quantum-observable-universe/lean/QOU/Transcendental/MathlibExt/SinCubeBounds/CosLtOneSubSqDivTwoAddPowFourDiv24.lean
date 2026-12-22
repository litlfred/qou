import QOU.Transcendental.MathlibExt.SinCubeBounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.Calculus.MeanValue

/-!
# `SinCubeBounds`, step 2 of 3: `cos_lt_one_sub_sq_div_two_add_pow_four_div_24`

Split from `QOU.Transcendental.MathlibExt.SinCubeBounds` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cos_lt_one_sub_sq_div_two_add_pow_four_div_24
-/


namespace MathlibExt

open Real


/-- **`cos x < 1 − x²/2 + x⁴/24` for every `x > 0`.**

`g = 1 − x²/2 + x⁴/24 − cos x` has `g(0) = 0` and `g′ = sin x − x + x³/6`, which
is positive by the previous theorem — the two bounds bootstrap. -/
theorem cos_lt_one_sub_sq_div_two_add_pow_four_div_24 {x : ℝ} (hx : 0 < x) :
    Real.cos x < 1 - x ^ 2 / 2 + x ^ 4 / 24 := by
  have hderiv : ∀ y : ℝ, HasDerivAt
      (fun z : ℝ => 1 - z ^ 2 / 2 + z ^ 4 / 24 - Real.cos z)
      (-y + y ^ 3 / 6 + Real.sin y) y := by
    intro y
    have h2 : HasDerivAt (fun z : ℝ => z ^ 2) (2 * y) y := by
      have h := (hasDerivAt_id y).pow 2; norm_num at h; convert h using 1
    have h4 : HasDerivAt (fun z : ℝ => z ^ 4) (4 * y ^ 3) y := by
      have h := (hasDerivAt_id y).pow 4; norm_num at h; convert h using 1
    have h := (((hasDerivAt_const y (1 : ℝ)).sub (h2.div_const 2)).add
      (h4.div_const 24)).sub (Real.hasDerivAt_cos y)
    convert h using 1
    ring
  have hmono : StrictMonoOn
      (fun z : ℝ => 1 - z ^ 2 / 2 + z ^ 4 / 24 - Real.cos z) (Set.Ici 0) := by
    refine strictMonoOn_of_deriv_pos (convex_Ici 0)
      (fun y _ => ((hderiv y).continuousAt).continuousWithinAt) ?_
    intro y hy
    rw [interior_Ici, Set.mem_Ioi] at hy
    rw [(hderiv y).deriv]
    linarith [sub_cube_div_six_lt_sin hy]
  have := hmono (Set.mem_Ici.mpr le_rfl) (Set.mem_Ici.mpr hx.le) hx
  simp only at this
  norm_num at this
  linarith


end MathlibExt
