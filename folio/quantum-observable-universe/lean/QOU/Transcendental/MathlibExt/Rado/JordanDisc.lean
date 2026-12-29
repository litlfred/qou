/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.JordanDisc.ModelCurveUnionInside

/-!
# `MathlibExt.Rado.JordanDisc` — a closed Jordan region is a closed square

Bean `qou-0nr6`, step P2 of the Radó plan. For a Jordan curve `C` in the plane, the closed
region `C ∪ inside C` is homeomorphic to the closed unit square. The proof is the
Jordan–Schoenflies theorem of `schoenflies-lean`, in its closed-interior form
(`Schoenflies.square_reduction`), applied to a homeomorphism of `C` onto the boundary of the
square.

No axiom, no `sorry`.

The earlier results, one per module, are in `JordanDisc/`.

Archimedean step: T3 `nonempty_homeomorph_closedSquare`
-/

namespace MathlibExt.Rado

open Set Schoenflies

/-- **A closed Jordan region is a closed square.** -/
theorem nonempty_homeomorph_closedSquare {C : Set Plane} (hC : IsJordanCurve C) :
    Nonempty (↥(C ∪ inside C) ≃ₜ ↥(Plane.closedSquare 0 1)) := by
  obtain ⟨e⟩ := hC.homeomorph_modelCurve
  obtain ⟨f, g, hfg, -⟩ := exists_isHomeoOn_of_homeomorph e
  obtain ⟨F, G, hFG, -⟩ := square_reduction squareExtension hC isJordanCurve_modelCurve hfg
  rw [← modelCurve_union_inside]
  exact ⟨homeomorphOfIsHomeoOn hFG⟩

end MathlibExt.Rado
