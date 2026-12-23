/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.PLRegularProjection
import QOU.Core.PL.CrossingNumber

/-!
# Every link type in `ℝ³` has a diagram, and its crossing number is attained

`exists_diagram_eq_crossingNumber_real`: for every link type `K` of polygonal links in `ℝ³`, some
link of type `K` is a diagram (regular projection, finitely many double points) with exactly
`crossingNumber K` double points. The vertices are moved into general position by a
Δ-equivalence (`Shape.exists_genPos`, Lebesgue measure), and general position gives a diagram
(`Shape.GenPos.isDiagram`).

Archimedean step: T3 exists_diagram_eq_crossingNumber_real

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

/-- **The crossing number of every link type in `ℝ³` is attained by a diagram.** -/
theorem exists_diagram_eq_crossingNumber_real
    (K : Quotient (deltaSetoid (𝕜 := ℝ) (E := Fin 3 → ℝ))) :
    ∃ L : PolygonalLink ℝ (Fin 3 → ℝ), ⟦L⟧ = K ∧ L.IsDiagram ∧
      L.doublePoints.ncard = crossingNumber K := by
  refine exists_diagram_eq_crossingNumber ?_
  induction K using Quotient.inductionOn with
  | h L =>
    obtain ⟨W, h, hΔ, hG⟩ := Shape.exists_genPos L.simple_posOf (Finset.univ)
    rw [Finset.coe_univ] at hG
    exact ⟨_, Quotient.sound (s := deltaSetoid) (deltaEquiv_equivalence.symm (L.link_posOf ▸ hΔ :)), hG.isDiagram h⟩

end QOU.MathlibExt.PL
