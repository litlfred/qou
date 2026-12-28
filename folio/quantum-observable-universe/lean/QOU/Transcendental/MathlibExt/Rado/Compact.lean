/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.GlobalCells
import QOU.Transcendental.MathlibExt.Rado.RSCover

/-!
# Radó's theorem for compact Riemann surfaces

Bean `qou-0nr6`, issue #16026: Radó's theorem in Lean, step S9.

A compact connected Riemann surface has a finite triangulation. Choose a good cover by chart discs
(`exists_goodCover`), cut the surface along the circles into a finite cell structure
(`Segs.exists_cellStructure`), and cone each cell off to triangles
(`CellStructure.triangulation`).

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

open Set

/-- **Radó's theorem, compact case.** Every compact connected Riemann surface has a finite
triangulation. -/
theorem nonempty_finiteTriangulation (X : Type) [TopologicalSpace X] [ChartedSpace ℂ X]
    [IsManifold (modelWithCornersSelf ℂ ℂ) 1 X] [CompactSpace X] [ConnectedSpace X]
    [T2Space X] : Nonempty (FiniteTriangulation X) := by
  obtain ⟨ι, _, d, hcov, hfin, hnot, -⟩ := exists_goodCover (X := X)
  obtain ⟨C⟩ := Segs.exists_cellStructure d hfin hnot hcov
  have hdec : ∀ x y : X, Nonempty (Decidable (x = y)) := fun x y => by
    by_cases h : x = y
    · exact ⟨.isTrue h⟩
    · exact ⟨.isFalse h⟩
  obtain ⟨_⟩ : Nonempty (DecidableEq X) := ⟨fun x y => (hdec x y).some⟩
  exact ⟨C.triangulation⟩

end MathlibExt.Rado
