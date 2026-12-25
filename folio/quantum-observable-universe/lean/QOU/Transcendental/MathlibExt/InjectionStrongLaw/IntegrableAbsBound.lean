import Mathlib.MeasureTheory.Integral.Bochner.Basic
import MathlibExt.InjectionPairs
import MathlibExt.TruncatedEdgeProduct

/-!
# Sums over injections: the strong law

Archimedean step: T3 `integrable_absBound`

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

open MeasureTheory Filter Topology
open InjectionPairs

namespace InjectionStrongLaw

variable {I : Type*} [Fintype I] [LinearOrder I]
variable {f : Edge I → Bool → ℝ → ℝ}
variable {ν : MeasureTheory.Measure ℝ} [IsProbabilityMeasure ν]

omit [Fintype I] [IsProbabilityMeasure ν] in
/-- The common bound is integrable. -/
theorem integrable_absBound (hi : ∀ e b, MeasureTheory.Integrable (f e b) ν) (e : Edge I) : MeasureTheory.Integrable (absBound f e) ν :=
  (hi e true).abs.add (hi e false).abs

end InjectionStrongLaw
