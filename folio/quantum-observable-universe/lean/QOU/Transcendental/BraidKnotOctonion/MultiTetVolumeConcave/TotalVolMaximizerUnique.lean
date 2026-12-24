import QOU.Transcendental.BraidKnotOctonion.MultiTetVolumeConcave
import Mathlib.Data.Fin.VecNotation
import QOU.Transcendental.BraidKnotOctonion.AngleStructureUniquenessTetVol

/-!
# `MultiTetVolumeConcave`, step 2 of 6: `totalVol_maximizer_unique`

Split from `QOU.Transcendental.BraidKnotOctonion.MultiTetVolumeConcave` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 totalVol_maximizer_unique
-/


namespace QOU.Knot.MultiTetVolumeConcave

open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open QOU.Knot.AngleStructureUniqueness
set_option linter.unusedVariables false


/-- **The coupled total volume has at most one maximiser.**  The multi-tetrahedron
analytic discharge of `qou-krvm` (ii): on any convex block-in-simplex coupled
polytope, two maximisers of `totalVol` coincide.  This is what pins the LP optimum
and the volume-maximising point to a single common point (the vanishing-offset
explanation), by strict concavity rather than by the symmetry fixing a lone
point. -/
theorem totalVol_maximizer_unique {ι : Type*} [Fintype ι]
    {K : Set (ι → ℝ × ℝ)} (hK : Convex ℝ K)
    (hmem : ∀ x ∈ K, ∀ i, x i ∈ tetSimplex)
    {p q : ι → ℝ × ℝ}
    (hpK : p ∈ K) (hp : ∀ z ∈ K, totalVol z ≤ totalVol p)
    (hqK : q ∈ K) (hq : ∀ z ∈ K, totalVol z ≤ totalVol q) : p = q :=
  strictConcaveOn_maximizer_unique (totalVol_strictConcaveOn hK hmem) hpK hp hqK hq


end QOU.Knot.MultiTetVolumeConcave
