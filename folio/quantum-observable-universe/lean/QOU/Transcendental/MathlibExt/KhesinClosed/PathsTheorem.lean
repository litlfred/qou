import QOU.Transcendental.MathlibExt.KhesinClosed.PathsTheorem.KhesinPathsMetric

/-!
# Khesin's Theorem 2.5 for suitable paths

On a closed simply connected `3`-manifold there is a system of paths of bounded length for which
almost all pairs of long closed orbits have a linking number, and these numbers, divided by the
product of the times, converge in `L¹` to a function with integral `∫ α(ξ)` (`khesin_paths`).

Archimedean step: T3 khesin_paths mean ergodic theorem
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- **Khesin's Theorem 2.5 for suitable paths**, on every closed simply connected `3`-manifold. -/
theorem khesin_paths : OnClosed fun _ M _ I _ _ _ => KhesinPaths I M := by
  intro H M _ I _ _ _ _ _ _ _ _ hI
  haveI : TopologicalSpace.MetrizableSpace M := Manifold.metrizableSpace I M
  letI := TopologicalSpace.metrizableSpaceMetric M
  exact khesinPaths_metric hI

end

end MathlibExt.KhesinClosed
