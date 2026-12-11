import QOU.Transcendental.MassTheory.IdealTetFacesFromInscribedTriangle.ChimneyInfedgeDihedralEqVertexAngle

/-!
# `IdealTetFacesFromInscribedTriangle`, step 5 of 6: `infedge_orientation_P1_A`

Split from `QOU.Transcendental.MassTheory.IdealTetFacesFromInscribedTriangle` so that each module carries one archimedean step
(issue #12834). The file's overview is in `IdealTetFacesFromInscribedTriangle.lean`.

Archimedean step: T3 infedge_orientation_P1_A
-/

namespace QOU.Archimedean
open Real RealInnerProductSpace

/-! ### Interior-orientation certificates

The orientation signs above are not free choices tuned to the answer: each
`edgePerp` vector points INTO the wedge, certified by a negative dot product with
the neighbouring face's outward normal (i.e. it lies on the neighbour's interior
`< 0` side).  This pins the vectors to the genuine interior edge-perpendicular
in-face vectors, so the computed angle is the true interior dihedral angle. -/

/-- P₁ face over chord 1 (`s = +1`) points into the wedge: negative dot with the
chord-3 normal. -/
theorem infedge_orientation_P1_A {t α β γ : ℝ} (hα0 : 0 < α) (hα : α < π / 2)
    (hsum : α + β + γ = π) :
    ⟪edgePerp (chordNormal (t + γ)) 1, embN (chordNormal (t + 2 * γ + 2 * α + β))⟫ < 0 := by
  have hπ : 0 < π := Real.pi_pos
  rw [inner_edgePerp_normal]
  simp only [chordNormal_fst, chordNormal_snd, one_mul]
  have hval : Real.cos (t + γ) * Real.sin (t + 2 * γ + 2 * α + β)
      - Real.sin (t + γ) * Real.cos (t + 2 * γ + 2 * α + β) = -Real.sin α := by
    have h1 : Real.cos (t + γ) * Real.sin (t + 2 * γ + 2 * α + β)
        - Real.sin (t + γ) * Real.cos (t + 2 * γ + 2 * α + β)
        = Real.sin ((t + 2 * γ + 2 * α + β) - (t + γ)) := by rw [Real.sin_sub]; ring
    rw [h1, show (t + 2 * γ + 2 * α + β) - (t + γ) = π + α by linarith,
      Real.sin_add, Real.cos_pi, Real.sin_pi]; ring
  rw [hval]
  simpa using Real.sin_pos_of_pos_of_lt_pi hα0 (by linarith)

end QOU.Archimedean
