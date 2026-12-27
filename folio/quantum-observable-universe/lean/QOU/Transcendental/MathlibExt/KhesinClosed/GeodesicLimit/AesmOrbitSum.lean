import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicLimit.N1SubLe

/-!
# Shortest geodesics give the same limit: `aesm_orbitSum`

One step towards `geodesic_limit`; see `GeodesicLimit.lean`.

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ProbabilityTheory
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

universe u

/-- The double sum over the orbits is measurable. -/
lemma aesm_orbitSum {Ω : Type*} [MeasurableSpace Ω] {m : Measure Ω} {φ ψ : Ω → Ω} {Λ : Ω → ℝ}
    (hφ : MeasurePreserving φ m m) (hψ : MeasurePreserving ψ m m) (hΛ : AEStronglyMeasurable Λ m)
    (T : ℝ × ℝ) : AEStronglyMeasurable (orbitSum φ ψ Λ T) m := by
  unfold orbitSum
  refine Finset.aestronglyMeasurable_fun_sum _ fun i _ =>
    Finset.aestronglyMeasurable_fun_sum _ fun j _ => ?_
  exact hΛ.comp_measurePreserving ((hψ.iterate j).comp (hφ.iterate i))

end

end MathlibExt.KhesinClosed
