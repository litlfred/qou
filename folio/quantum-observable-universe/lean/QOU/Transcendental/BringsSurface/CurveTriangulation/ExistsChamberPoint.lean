import QOU.Transcendental.BringsSurface.CurveTriangulation.ChamberPointMem

/-!
# The chambers cover the triangulated surface

Archimedean step: T3 `exists_chamberPoint`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold QOU.Brings.TriangleSides QOU.Brings.ChamberTable
open CentralExtension.Cech.Bring

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- The chambers cover the triangulated surface. -/
theorem exists_chamberPoint (x : bring.Surf) : ∃ i, ∃ t ∈ Tri, chamberPoint i t = x.1 := by
  obtain ⟨h0, h1, F, hF, hs⟩ := x.2
  obtain ⟨f, -, rfl⟩ := Finset.mem_image.1 hF
  obtain ⟨i, a, b, c, ha, hb, hc, hsum, he⟩ := exists_psi h0 h1 (f := f) fun y hy =>
    ((h0 y).eq_or_lt.resolve_right fun k => hy (hs y k)).symm
  refine ⟨i, ![a, 2 * b, 2 * c], ⟨fun k => ?_, ?_⟩, ?_⟩
  · fin_cases k
    · exact ha
    · exact mul_nonneg zero_le_two hb
    · exact mul_nonneg zero_le_two hc
  · rw [Fin.sum_univ_three]; exact hsum
  · rw [← he, chamberPoint]; simp

end QOU.Brings.CurveChambers
