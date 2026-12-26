import QOU.Transcendental.MassTheory.IdealPoincarePolyhedron

/-!
# Placed tetrahedra with matching faces

`FaceConditions`: the part of the hypotheses of Poincaré's polyhedron theorem that concerns single
tetrahedra and single faces. Nothing is asked round the edges or at the cusps. The vertex data, the
face forms and the face step need only this.

Archimedean step: T1 EdgeConditions.faces
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincare.PlacedIdealGluing

open QOU.Core.IdealGluingCombinatorics
open scoped Matrix

variable {n : ℕ} (D : PlacedIdealGluing n)

/-- **Tetrahedra with matching faces**: each tetrahedron has positive angles with sum `π`, and the
face pairings carry the ideal vertices of a face to those of its partner. -/
structure FaceConditions : Prop where
  wellFormed : D.toGluing.WellFormed
  α_pos : ∀ i, 0 < D.α i
  β_pos : ∀ i, 0 < D.β i
  γ_pos : ∀ i, 0 < D.γ i
  angle_sum : ∀ i, D.α i + D.β i + D.γ i = Real.pi
  vertex_spec : ∀ i m, ∃ κ : ℂ, κ ≠ 0 ∧ D.V i m = κ • D.stdVertex i m
  pair_partner : ∀ i k, D.pair (D.partner i k).1 (D.partner i k).2 = (D.pair i k)⁻¹
  pair_vertex : ∀ i k m, m ≠ k → ∃ c : ℂ,
    (D.pair i k).1.mulVec (D.V i m) = c • D.V (D.partner i k).1 (D.perm i k m)

variable {D}

/-- The conditions at the edges include those at the faces. -/
theorem EdgeConditions.faces [NeZero n] (h : D.EdgeConditions) : D.FaceConditions :=
  ⟨h.wellFormed, h.α_pos, h.β_pos, h.γ_pos, h.angle_sum, h.vertex_spec, h.pair_partner,
    h.pair_vertex⟩

end QOU.Archimedean.IdealPoincare.PlacedIdealGluing
