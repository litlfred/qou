import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.SectionDefs
import Mathlib.Analysis.Complex.HasPrimitives
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.MeanValue

/-!
# `LiWangRegulatorPeriods`, step 31 of 51: `punctured_preconnected`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T2 punctured_preconnected
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex Metric

/-- A punctured disc is connected. -/
theorem punctured_preconnected (c : ℂ) (r : ℝ) : IsPreconnected (Metric.ball c r \ {c}) := by
  rcases le_or_gt r 0 with h | hr
  · rw [ball_eq_empty.2 h, Set.empty_diff]; exact isPreconnected_empty
  have h : ball c r \ {c} = (fun z => c + exp z) '' {z | z.re < Real.log r} := by
    ext w; constructor
    · rintro ⟨h1, h2⟩
      have h3 : w - c ≠ 0 := sub_ne_zero.2 h2
      refine ⟨log (w - c), ?_, by simp only; rw [exp_log h3]; ring⟩
      change (log (w - c)).re < _
      rw [log_re]; exact Real.log_lt_log (norm_pos_iff.2 h3) (by simpa [dist_eq_norm] using h1)
    · rintro ⟨z, hz, rfl⟩
      refine ⟨?_, by simp⟩
      rw [mem_ball, dist_eq_norm, add_sub_cancel_left, norm_exp, ← Real.lt_log_iff_exp_lt hr]; exact hz
  rw [h]
  exact (convex_halfSpace_re_lt _).isPreconnected.image _ (continuous_const.add continuous_exp).continuousOn

end QOU.MassTheory.LiWangRegulatorPeriods
