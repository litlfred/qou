import QOU.Transcendental.MassTheory.HyperbolicMetric.DHSelf
import Mathlib.MeasureTheory.Integral.Lebesgue.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Function.JacobianOneDim
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.FDeriv.Measurable
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.MeanValue

/-!
# `HyperbolicMetric`, step 5 of 35: `reflect_lintegral_Icc`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetric` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 reflect_lintegral_Icc
-/

set_option autoImplicit false

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

/-- **Reflection change of variables on `[0,1]`** — `∫⁻_{[0,1]} u = ∫⁻_{[0,1]}
u(1−·)`, from Mathlib's antitone one-dimensional Jacobian formula applied to the
reflection `t ↦ 1 − t` (whose derivative is `−1`, `|−1| = 1`, and which maps
`[0,1]` onto itself).  Holds for ANY `u`, no measurability required. -/
theorem reflect_lintegral_Icc (u : ℝ → ℝ≥0∞) :
    ∫⁻ t in Set.Icc (0 : ℝ) 1, u t = ∫⁻ t in Set.Icc (0 : ℝ) 1, u (1 - t) := by
  have himg : (fun t : ℝ => 1 - t) '' Set.Icc 0 1 = Set.Icc (0 : ℝ) 1 := by
    ext y; simp only [Set.mem_image, Set.mem_Icc]
    refine ⟨?_, ?_⟩
    · rintro ⟨x, ⟨hx0, hx1⟩, rfl⟩; constructor <;> linarith
    · rintro ⟨hy0, hy1⟩; exact ⟨1 - y, ⟨by linarith, by linarith⟩, by ring⟩
  have hf' : ∀ x ∈ Set.Icc (0 : ℝ) 1,
      HasDerivWithinAt (fun t => 1 - t) (-1) (Set.Icc 0 1) x :=
    fun x _ => ((hasDerivAt_id x).const_sub 1).hasDerivWithinAt
  have hanti : AntitoneOn (fun t : ℝ => 1 - t) (Set.Icc 0 1) := by
    intro a _ b _ hab; simp only; linarith
  have key := lintegral_image_eq_lintegral_deriv_mul_of_antitoneOn measurableSet_Icc hf' hanti u
  rw [himg] at key
  simpa only [neg_neg, ENNReal.ofReal_one, one_mul] using key


end QOU.Archimedean.HyperbolicMetric
