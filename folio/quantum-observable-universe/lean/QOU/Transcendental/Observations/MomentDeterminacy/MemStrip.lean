import QOU.Transcendental.Observations.MomentDeterminacy.FinitePos

/-!
# MomentDeterminacy: `mem_strip`

One archimedean statement of `QOU.Transcendental.Observations.MomentDeterminacy`.

Archimedean step: T3 mem_strip
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.MomentDeterminacy

open MeasureTheory ProbabilityTheory Set Filter Topology Complex

variable {m : Measure ℝ} {g : ℝ → ℝ} {δ : ℝ}

theorem mem_strip (hm : AEStronglyMeasurable g m)
    (hg : Integrable (fun x => Real.exp (δ * |x|) * g x) m) {t : ℝ} (ht : t ∈ Ioo (-δ) δ) :
    t ∈ interior (integrableExpSet id (pos m g)) := by
  refine mem_interior.2 ⟨Ioo (-δ) δ, fun s hs => ?_, isOpen_Ioo, ht⟩
  exact integrable_pos hm (by fun_prop) (integrable_exp hm hg (abs_le.2 ⟨hs.1.le, hs.2.le⟩))

end QOU.Transcendental.Observations.MomentDeterminacy
