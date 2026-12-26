import Mathlib.Probability.Moments.ComplexMGF
import Mathlib.Analysis.Calculus.IteratedDeriv.Defs
import Mathlib.MeasureTheory.Function.StronglyMeasurable.AEStronglyMeasurable

/-!
# MomentDeterminacy: `integrable_exp`

One archimedean statement of `QOU.Transcendental.Observations.MomentDeterminacy`.

Archimedean step: T3 integrable_exp
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.MomentDeterminacy

open MeasureTheory ProbabilityTheory Set Filter Topology Complex

variable {m : Measure ℝ} {g : ℝ → ℝ} {δ : ℝ}

/-- The measure with density the positive part of `g`. -/
noncomputable def pos (m : Measure ℝ) (g : ℝ → ℝ) : Measure ℝ :=
  m.withDensity fun x => ((g x).toNNReal : ENNReal)

theorem integrable_exp (hm : AEStronglyMeasurable g m)
    (hg : Integrable (fun x => Real.exp (δ * |x|) * g x) m) {t : ℝ} (ht : |t| ≤ δ) :
    Integrable (fun x => Real.exp (t * x) * g x) m := by
  refine hg.mono ((by fun_prop : Measurable fun x : ℝ => Real.exp (t * x)).aestronglyMeasurable.mul
    hm) (Eventually.of_forall fun x => ?_)
  rw [norm_mul, norm_mul, Real.norm_of_nonneg (Real.exp_pos _).le,
    Real.norm_of_nonneg (Real.exp_pos _).le]
  refine mul_le_mul_of_nonneg_right (Real.exp_le_exp.2 ?_) (norm_nonneg _)
  calc t * x ≤ |t * x| := le_abs_self _
    _ = |t| * |x| := abs_mul _ _
    _ ≤ δ * |x| := by gcongr

end QOU.Transcendental.Observations.MomentDeterminacy
