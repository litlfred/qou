import QOU.MassTheory.DiagramBlochClassFiveTwo
import QOU.MassTheory.DiagramBlochClassWhitehead

/-!
# Three links from their braid words

`links_from_braid_words` puts together the points and the Bloch classes of `4₁`, `5₂` and the Whitehead link. The regions of
each closed braid are listed in `figureEight`, `fiveTwo` and `whitehead`.
-/

set_option autoImplicit false

open Finset

namespace QOU.Archimedean.DiagramBlochClass

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TriangulationBlochClass MathlibExt.TileIntegral

noncomputable section

variable {F : Type*} [CommRing F] [Nontrivial F] [DecidableEq F]

/-- **Three links from their braid words.** The region equations have a point, and the tiles of the diagram have the class of
the known tetrahedra, up to a small factor. -/
theorem links_from_braid_words :
    (∀ ω : F, ω ^ 2 - ω + 1 = 0 →
      (∀ r, ∏ x, (figureEight x).regNum (figureEightPoint ω) r = ∏ x, (figureEight x).regDen (figureEightPoint ω) r) ∧
      (IsUnit (6 : F) → (2 : ℕ) • (diagramClass figureEight (figureEightPoint ω) + fig8Class ω) = 0)) ∧
    (∀ ε : F, ε ^ 3 + ε ^ 2 - 1 = 0 →
      (∀ r, ∏ x, (fiveTwo x).regNum (fiveTwoPoint ε) r = ∏ x, (fiveTwo x).regDen (fiveTwoPoint ε) r) ∧
      (IsUnit (35 : F) → (6 : ℕ) • (diagramClass fiveTwo (fiveTwoPoint ε) - (3 : ℕ) • cls (ε ^ 3)) = 0)) ∧
    ∀ i : F, i ^ 2 + 1 = 0 →
      (∀ r, ∏ x, (whitehead x).regNum (whiteheadPoint i) r = ∏ x, (whitehead x).regDen (whiteheadPoint i) r) ∧
      (IsUnit (10 : F) → (4 : ℕ) • (diagramClass whitehead (whiteheadPoint i) + (4 : ℕ) • cls i) = 0) := by
  refine ⟨fun ω h => ⟨figureEight_regions h, figureEight_diagramClass h⟩, fun ε h => ⟨fiveTwo_regions h, fun h35 => ?_⟩,
    fun i h => ⟨whitehead_regions h, whitehead_diagramClass h⟩⟩
  have e : 1 - ε ^ 2 = ε ^ 3 := by linear_combination -h
  have := fiveTwo_diagramClass h h35
  first | exact this | rwa [e] at this

end

end QOU.Archimedean.DiagramBlochClass
