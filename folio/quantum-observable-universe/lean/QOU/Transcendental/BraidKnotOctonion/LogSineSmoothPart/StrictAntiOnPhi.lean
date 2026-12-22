import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart.HasDerivAtPhi
import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart

/-!
# `LogSineSmoothPart`, step 3 of 10: `strictAntiOn_phi`

Split from `QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 strictAntiOn_phi
-/

namespace QOU.Knot.FigureEightVolume

open Real

/-- **`φ` is strictly antitone on `(0, π)`** — so every cell defect
    `φ(x_j) − φ(u)`, `u ≤ x_j`, is `≤ 0`.  This is the property that
    replaces the Lipschitz bound the bean expected to need. -/
theorem strictAntiOn_phi : StrictAntiOn phi (Set.Ioo 0 π) := by
  refine strictAntiOn_of_deriv_neg (convex_Ioo _ _) ?_ ?_
  · refine ContinuousOn.sub ?_ ?_
    · refine ContinuousOn.log ?_ ?_
      · exact (continuous_const.mul Real.continuous_sin).continuousOn
      · intro x hx
        have hs : 0 < Real.sin x := Real.sin_pos_of_pos_of_lt_pi hx.1 hx.2
        positivity
    · exact Real.continuousOn_log.mono (by
        intro x hx
        exact ne_of_gt hx.1)
  · intro x hx
    rw [interior_Ioo] at hx
    rw [(hasDerivAt_phi hx.1 hx.2).deriv]
    have hs : 0 < Real.sin x := Real.sin_pos_of_pos_of_lt_pi hx.1 hx.2
    have hkey := sin_sub_mul_cos_pos hx.1 hx.2
    have hgoal : (2 * Real.cos x) / (2 * Real.sin x) < x⁻¹ := by
      rw [div_lt_iff₀ (by positivity : (0:ℝ) < 2 * Real.sin x),
        inv_mul_eq_div, lt_div_iff₀ hx.1]
      nlinarith [hkey]
    linarith [hgoal]

end QOU.Knot.FigureEightVolume
