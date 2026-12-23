import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Integral.Pi
import MathlibExt.InjectionPairs
import MathlibExt.TruncatedEdgeProduct

/-!
# Sums over injections: the strong law

Archimedean step: T3 `integrable_edgeProd`

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

open MeasureTheory Filter Topology
open InjectionPairs

namespace InjectionStrongLaw

variable {I : Type*} [Fintype I] [LinearOrder I]
variable {f : Edge I → Bool → ℝ → ℝ}
variable {ν : MeasureTheory.Measure ℝ} [IsProbabilityMeasure ν]

/-- The edge product is integrable. -/
theorem integrable_edgeProd (hi : ∀ e b, MeasureTheory.Integrable (f e b) ν) (g : I ↪ ℕ) :
    MeasureTheory.Integrable (edgeProd f g) (Measure.pi fun _ : Edge I => ν) :=
  Integrable.fintype_prod (f := fun e => f e (decide (g e.1.1 < g e.1.2))) fun e => hi e _

end InjectionStrongLaw
