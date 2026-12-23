import Mathlib.MeasureTheory.Integral.Bochner.Basic
import MathlibExt.InjectionMeasurable
import MathlibExt.InjectionPairs
import MathlibExt.TruncatedEdgeProduct
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.IntegrableAbsBound

/-!
# Sums over injections: the strong law

Archimedean step: T3 `integrable_truncBound`

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

open MeasureTheory Filter Topology
open InjectionPairs

namespace InjectionStrongLaw

variable {I : Type*} [Fintype I] [LinearOrder I]
variable {f : Edge I → Bool → ℝ → ℝ}
variable {ν : MeasureTheory.Measure ℝ} [IsProbabilityMeasure ν]

omit [Fintype I] [IsProbabilityMeasure ν] in
/-- The truncated bound is integrable. -/
theorem integrable_truncBound (hf : ∀ e b, Measurable (f e b)) (hi : ∀ e b, MeasureTheory.Integrable (f e b) ν) (K : ℕ)
    (e : Edge I) : MeasureTheory.Integrable (truncBound f K e) ν :=
  (integrable_absBound hi e).mono (measurable_truncBound hf K e).aestronglyMeasurable
    (Eventually.of_forall fun x => by
      rw [Real.norm_eq_abs, Real.norm_eq_abs, abs_of_nonneg (truncBound_nonneg _ _ _),
        abs_of_nonneg (absBound_nonneg _ _)]
      exact truncBound_le _ _ _)

end InjectionStrongLaw
