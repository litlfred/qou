import QOU.Transcendental.BraidKnotOctonion.MultiTetVolumeConcave.TotalVolMaximizerUnique
import QOU.Transcendental.BraidKnotOctonion.MultiTetVolumeConcave
import Mathlib.Data.Fin.VecNotation
import QOU.Transcendental.BraidKnotOctonion.AngleStructureUniquenessTetVol

/-!
# `MultiTetVolumeConcave`, step 3 of 6: `totalVol_symmetric_maximizer_unique`

Split from `QOU.Transcendental.BraidKnotOctonion.MultiTetVolumeConcave` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 totalVol_symmetric_maximizer_unique
-/


namespace QOU.Knot.MultiTetVolumeConcave

open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open QOU.Knot.AngleStructureUniqueness
set_option linter.unusedVariables false


/-- **Unique symmetric maximiser of the coupled total volume.**  When a symmetry
`ρ` stabilises the coupled polytope and leaves `totalVol` invariant, the (unique)
maximiser is symmetric — the multi-tetrahedron form of
`strictConcave_symmetric_maximizer_unique`.  The representation is a hypothesis:
the concrete m004 / L6a4 symmetry groups are not built here (see the file header,
gap 3); for m004, uniqueness needs no symmetry at all. -/
theorem totalVol_symmetric_maximizer_unique {ι G : Type*} [Fintype ι]
    [Group G] [Fintype G] (ρ : Representation ℝ G (ι → ℝ × ℝ))
    {K : Set (ι → ℝ × ℝ)} (hK : Convex ℝ K)
    (hmem : ∀ x ∈ K, ∀ i, x i ∈ tetSimplex)
    (hstab : ∀ g : G, ∀ y ∈ K, ρ g y ∈ K)
    (hinv : ∀ (g : G) (y : ι → ℝ × ℝ), totalVol (ρ g y) = totalVol y)
    {p : ι → ℝ × ℝ} (hpK : p ∈ K) (hp : ∀ z ∈ K, totalVol z ≤ totalVol p) :
    (∀ g : G, ρ g p = p) ∧
      (∀ q : ι → ℝ × ℝ, q ∈ K → (∀ z ∈ K, totalVol z ≤ totalVol q) → q = p) :=
  strictConcave_symmetric_maximizer_unique ρ (totalVol_strictConcaveOn hK hmem)
    hstab hinv hpK hp


end QOU.Knot.MultiTetVolumeConcave
