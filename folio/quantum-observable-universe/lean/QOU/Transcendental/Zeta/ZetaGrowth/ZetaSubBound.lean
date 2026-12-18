import QOU.Transcendental.Zeta.ZetaGrowth
import QOU.Transcendental.Zeta.CarlsonReduction
import Mathlib.NumberTheory.LSeries.SumCoeff
import Mathlib.NumberTheory.LSeries.Dirichlet
import Mathlib.MeasureTheory.Function.Floor
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# `ZetaGrowth`, step 2 of 8: `zeta_sub_bound`

Split from `QOU.Transcendental.Zeta.ZetaGrowth` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `ZetaGrowth.lean`, which holds step 1.

Archimedean step: T1 zeta_sub_bound
-/

open Complex Filter Topology MeasureTheory Set
namespace QOU.Transcendental.Zeta.ZetaGrowth
open QOU.Transcendental.Zeta.CarlsonReduction

/-- The bound of `zeta_sub_bound_of_one_lt` extends to the closed half-plane `Re w ≥ 1`, `w ≠ 1`,
by continuity of `ζ` away from its pole. -/
theorem zeta_sub_bound {w : ℂ} (hw : 1 ≤ w.re) (hw1 : w ≠ 1) :
    ‖riemannZeta w - w / (w - 1)‖ ≤ ‖w‖ / w.re := by
  rcases hw.lt_or_eq with h | h
  · exact zeta_sub_bound_of_one_lt h
  have h1 : Continuous (fun ε : ℝ => w + (ε : ℂ)) := continuous_const.add continuous_ofReal
  have hz : ContinuousAt riemannZeta w := (differentiableAt_riemannZeta hw1).continuousAt
  have hf : ContinuousAt (fun ε : ℝ => ‖riemannZeta (w + ε) - (w + ε) / (w + ε - 1)‖) 0 := by
    refine ((hz.comp_of_eq h1.continuousAt (by simp)).sub
      (h1.continuousAt.div (h1.continuousAt.sub continuousAt_const) ?_)).norm
    simpa [sub_eq_zero] using hw1
  have hg : ContinuousAt (fun ε : ℝ => ‖w + ε‖ / (w + (ε : ℂ)).re) 0 :=
    ContinuousAt.div h1.norm.continuousAt (continuous_re.comp h1).continuousAt
      (by simp; linarith)
  have key := le_of_tendsto_of_tendsto (hf.tendsto.mono_left nhdsWithin_le_nhds)
    (hg.tendsto.mono_left nhdsWithin_le_nhds)
    (eventually_nhdsWithin_of_forall (s := Ioi (0 : ℝ)) fun ε (hε : 0 < ε) =>
      zeta_sub_bound_of_one_lt (w := w + ε) (by simp; linarith))
  simpa using key

end QOU.Transcendental.Zeta.ZetaGrowth
