import QOU.Transcendental.MathlibExt.KhesinClosed.Theorem25.KhesinMetric

/-!
# Khesin's Theorem 2.5

Khesin's Theorem 2.5 on closed simply connected `3`-manifolds (`khesin_theorem_2_5`): the linking
numbers of long orbits of a field without divergence, closed by short paths and divided by the
product of the times, converge in the mean to one integrable function, whose integral is the
helicity. There is a system of paths for which almost all pairs of closed orbits have a linking
number. Shortest geodesics of every Riemannian metric give the same limit, if almost all pairs of
the orbits that they close have a linking number.

Source: B. Khesin, *Geometry of higher helicities*, Theorem 2.5. The condition for geodesics is
not in the source; `KhesinCorrected` says why it is needed.

Archimedean step: T3 the mean ergodic theorem
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

universe u

/-- **Khesin's Theorem 2.5** on every closed simply connected `3`-manifold.
Cited result: helicity03mmj#theorem:2.5 (part; missing: manifolds with boundary, and shortest
geodesics without the condition on linking numbers, for which the source's statement is false) -/
theorem khesin_theorem_2_5 : KhesinTheorem25Closed := by
  intro H M _ I _ _ _ _ _ _ _ _ hI
  haveI : TopologicalSpace.MetrizableSpace M := Manifold.metrizableSpace I M
  letI := TopologicalSpace.metrizableSpaceMetric M
  exact khesin_metric hI

end MathlibExt.KhesinClosed
