import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Integral.Pi
import MathlibExt.InjectionPairs
import MathlibExt.TruncatedEdgeProduct
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.IntegrableAbsBound
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.IntegrableTruncBound

/-!
# Sums over injections: the strong law

Archimedean step: T3 `integrable_truncError`

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

open MeasureTheory Filter Topology
open InjectionPairs

namespace InjectionStrongLaw

variable {I : Type*} [Fintype I] [LinearOrder I]
variable {f : Edge I → Bool → ℝ → ℝ}
variable {ν : MeasureTheory.Measure ℝ} [IsProbabilityMeasure ν]

/-- The truncation error is integrable. -/
theorem integrable_truncError (hf : ∀ e b, Measurable (f e b)) (hi : ∀ e b, MeasureTheory.Integrable (f e b) ν) (K : ℕ) :
    MeasureTheory.Integrable (truncError f K) (Measure.pi fun _ : Edge I => ν) :=
  (Integrable.fintype_prod fun e => integrable_absBound hi e).sub
    (Integrable.fintype_prod fun e => integrable_truncBound hf hi K e)

end InjectionStrongLaw
