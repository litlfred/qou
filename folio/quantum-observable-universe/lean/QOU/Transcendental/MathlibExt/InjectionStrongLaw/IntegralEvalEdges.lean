import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Integral.Pi
import MathlibExt.InjectionMeasurable
import MathlibExt.InjectionPairs
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.Defs
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.MapReindexArrayLaw

/-!
# Sums over injections: the strong law

Archimedean step: T3 `integral_eval_edges`

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

open MeasureTheory Filter Topology
open InjectionPairs

namespace InjectionStrongLaw

variable {I : Type*} [Fintype I] [LinearOrder I]
variable (ν : MeasureTheory.Measure ℝ) [IsProbabilityMeasure ν]

/-- The integral of a function of the edges of one injection. -/
theorem integral_eval_edges (g : I ↪ ℕ) {F : (Edge I → ℝ) → ℝ} (hF : Measurable F) :
    ∫ y, F (fun e => y (edgeLabel g e)) ∂(arrayLaw ν) = ∫ z, F z ∂(Measure.pi fun _ : Edge I => ν) := by
  rw [← map_reindex_arrayLaw ν (edgeLabel g) (edgeLabel_injective g),
    integral_map (measurable_eval_edges g).aemeasurable hF.aestronglyMeasurable]

end InjectionStrongLaw
