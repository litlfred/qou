import QOU.Transcendental.Observations.MomentDeterminacy.IntegralPosSub

/-!
# MomentDeterminacy: `finite_pos`

One archimedean statement of `QOU.Transcendental.Observations.MomentDeterminacy`.

Archimedean step: T3 finite_pos
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.MomentDeterminacy

open MeasureTheory ProbabilityTheory Set Filter Topology Complex

variable {m : Measure ℝ} {g : ℝ → ℝ} {δ : ℝ}

theorem finite_pos (hδ : 0 < δ) (hm : AEStronglyMeasurable g m)
    (hg : Integrable (fun x => Real.exp (δ * |x|) * g x) m) : IsFiniteMeasure (pos m g) := by
  have h := integrable_pos hm (φ := fun _ => 1) measurable_const
    (by simpa using integrable_exp hm hg (t := 0) (by simpa using hδ.le))
  rw [integrable_const_iff] at h
  exact h.resolve_left one_ne_zero

end QOU.Transcendental.Observations.MomentDeterminacy
