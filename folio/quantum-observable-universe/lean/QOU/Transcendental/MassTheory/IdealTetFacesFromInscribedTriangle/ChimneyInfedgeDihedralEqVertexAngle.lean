import QOU.Transcendental.MassTheory.IdealTetFacesFromInscribedTriangle.ChordNormalUnit

/-!
# `IdealTetFacesFromInscribedTriangle`, step 4 of 6: `chimney_infedge_dihedral_eq_vertexAngle`

Split from `QOU.Transcendental.MassTheory.IdealTetFacesFromInscribedTriangle` so that each module carries one archimedean step
(issue #12834). The file's overview is in `IdealTetFacesFromInscribedTriangle.lean`.

Archimedean step: T3 chimney_infedge_dihedral_eq_vertexAngle
-/

namespace QOU.Archimedean
open Real RealInnerProductSpace

/-- **The three ∞-edge dihedral angles of the chimney over the inscribed triangle
are the triangle's vertex angles `(α, β, γ)`.**

The interior edge-perpendicular in-face vectors are exhibited explicitly (with
their orientation signs), and the dihedral angle along each ∞-edge is computed
directly via `dihedralAngle_edgePerp`.  No geometry is assumed beyond File 1's
conformality — this is a real computation of the three angles. -/
theorem chimney_infedge_dihedral_eq_vertexAngle {t α β γ : ℝ}
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ0 : 0 < γ)
    (hα : α < π / 2) (hβ : β < π / 2) (hγ : γ < π / 2) (hsum : α + β + γ = π) :
    -- ∞-edge above P₁ (chords 1 & 3): dihedral angle = α
    dihedralAngle 1 (edgePerp (chordNormal (t + γ)) 1)
        (edgePerp (chordNormal (t + 2 * γ + 2 * α + β)) (-1)) = α
    -- ∞-edge above P₂ (chords 1 & 2): dihedral angle = β
    ∧ dihedralAngle 1 (edgePerp (chordNormal (t + γ)) (-1))
        (edgePerp (chordNormal (t + 2 * γ + α)) 1) = β
    -- ∞-edge above P₃ (chords 2 & 3): dihedral angle = γ
    ∧ dihedralAngle 1 (edgePerp (chordNormal (t + 2 * γ + α)) (-1))
        (edgePerp (chordNormal (t + 2 * γ + 2 * α + β)) 1) = γ := by
  have hπ : 0 < π := Real.pi_pos
  -- the three central-angle dot products, each forced by α+β+γ = π
  have hcc₁ : Real.cos (t + γ) * Real.cos (t + 2 * γ + 2 * α + β)
      + Real.sin (t + γ) * Real.sin (t + 2 * γ + 2 * α + β) = -Real.cos α := by
    rw [← Real.cos_sub, show (t + γ) - (t + 2 * γ + 2 * α + β) = -(π + α) by linarith,
      Real.cos_neg, Real.cos_add, Real.cos_pi, Real.sin_pi]; ring
  have hcc₂ : Real.cos (t + γ) * Real.cos (t + 2 * γ + α)
      + Real.sin (t + γ) * Real.sin (t + 2 * γ + α) = -Real.cos β := by
    rw [← Real.cos_sub, show (t + γ) - (t + 2 * γ + α) = -(π - β) by linarith,
      Real.cos_neg, Real.cos_sub, Real.cos_pi, Real.sin_pi]; ring
  have hcc₃ : Real.cos (t + 2 * γ + α) * Real.cos (t + 2 * γ + 2 * α + β)
      + Real.sin (t + 2 * γ + α) * Real.sin (t + 2 * γ + 2 * α + β) = -Real.cos γ := by
    rw [← Real.cos_sub, show (t + 2 * γ + α) - (t + 2 * γ + 2 * α + β) = -(π - γ) by linarith,
      Real.cos_neg, Real.cos_sub, Real.cos_pi, Real.sin_pi]; ring
  refine ⟨?_, ?_, ?_⟩
  · -- P₁: dihedral = α
    refine dihedralAngle_edgePerp one_pos (chordNormal_unit _) (chordNormal_unit _)
      (by norm_num) (by norm_num) ?_ (le_of_lt hα0) (by linarith)
    simp only [chordNormal_fst, chordNormal_snd]; linear_combination -hcc₁
  · -- P₂: dihedral = β
    refine dihedralAngle_edgePerp one_pos (chordNormal_unit _) (chordNormal_unit _)
      (by norm_num) (by norm_num) ?_ (le_of_lt hβ0) (by linarith)
    simp only [chordNormal_fst, chordNormal_snd]; linear_combination -hcc₂
  · -- P₃: dihedral = γ
    refine dihedralAngle_edgePerp one_pos (chordNormal_unit _) (chordNormal_unit _)
      (by norm_num) (by norm_num) ?_ (le_of_lt hγ0) (by linarith)
    simp only [chordNormal_fst, chordNormal_snd]; linear_combination -hcc₃

end QOU.Archimedean
