import QOU.Transcendental.MassTheory.IdealTetFacesFromInscribedTriangle.InfedgeOrientationP1A

/-
# File 4 — the ∞-edge dihedral angles of the chimney ARE the triangle vertex
# angles `(α, β, γ)`.

The chimney `chimney (inscribedTriangle 1 t α β γ) 1` (`IdealTetrahedronRegion`)
is bounded by three vertical planes — over the three chord lines of the inscribed
triangle — and the unit hemisphere.  Granting the cited totally-geodesic
classification (File 2), it is an ideal tetrahedron with four ideal vertices: the
far point `∞` and the three circle points `P₁, P₂, P₃` where consecutive chords
meet.

The three **∞-edges** are the vertical geodesic rays above `P₁, P₂, P₃`.  Along
each, two vertical faces meet; this file computes the dihedral angle of each and
finds it equals the inscribed-triangle vertex angle there:

    ∞-edge above P₁ (chords 1,3):  dihedral = α
    ∞-edge above P₂ (chords 1,2):  dihedral = β
    ∞-edge above P₃ (chords 2,3):  dihedral = γ

The outward base normal of the chord half-plane `chordHalfplane R θ ψ`
(`{w : w·(cos θ, sin θ) < R cos ψ}`, `OrthoschemeTiling`) is `chordNormal θ =
(cos θ, sin θ)`.  So the chimney's three vertical faces carry base normals
`chordNormal (t+γ)`, `chordNormal (t+2γ+α)`, `chordNormal (t+2γ+2α+β)`.

For each ∞-edge the interior edge-perpendicular in-face vectors are the
`edgePerp` rotations of the two adjacent normals with the orientation signs that
point INTO the wedge — certified by `infedge_orientation_*` (the dot with the
neighbour's normal is negative, i.e. into the neighbour's half-space).  The
dihedral value then follows from `dihedralAngle_edgePerp`: the dot product of the
two unit vectors is `cos` of the vertex angle, because `α + β + γ = π` turns the
central-angle differences (`γ+2α+β`, `γ+α`, `α+β`) into `π+α`, `π−β`, `π−γ`.

This is genuinely non-vacuous: the value depends on the actual angular positions
of the chord normals and on `α+β+γ = π`; a wrong triangle gives wrong angles.

Archimedean (ℝ): `sin`, `cos`, `arccos`, ordering — §7c.

-- Ref: [milnor1982] Appendix (the normalized ideal tetrahedron and its angles)
-- Ref: [thurston1978] Ch. 7
-- Ref: [leitner2026] beans qou-473l (T2 File 4), qou-idvt (T2)
-/

/-!

The earlier steps of this file are a chain of modules under `IdealTetFacesFromInscribedTriangle/`, one
archimedean step each (issue #12834).

Archimedean step: T3 infedge_orientation_P1_C
-/

namespace QOU.Archimedean
open Real RealInnerProductSpace

/-- P₁ face over chord 3 (`s = −1`) points into the wedge: negative dot with the
chord-1 normal. -/
theorem infedge_orientation_P1_C {t α β γ : ℝ} (hα0 : 0 < α) (hα : α < π / 2)
    (hsum : α + β + γ = π) :
    ⟪edgePerp (chordNormal (t + 2 * γ + 2 * α + β)) (-1), embN (chordNormal (t + γ))⟫ < 0 := by
  have hπ : 0 < π := Real.pi_pos
  rw [inner_edgePerp_normal]
  simp only [chordNormal_fst, chordNormal_snd]
  have hval : Real.cos (t + 2 * γ + 2 * α + β) * Real.sin (t + γ)
      - Real.sin (t + 2 * γ + 2 * α + β) * Real.cos (t + γ) = Real.sin α := by
    have h1 : Real.cos (t + 2 * γ + 2 * α + β) * Real.sin (t + γ)
        - Real.sin (t + 2 * γ + 2 * α + β) * Real.cos (t + γ)
        = -Real.sin ((t + 2 * γ + 2 * α + β) - (t + γ)) := by rw [Real.sin_sub]; ring
    rw [h1, show (t + 2 * γ + 2 * α + β) - (t + γ) = π + α by linarith,
      Real.sin_add, Real.cos_pi, Real.sin_pi]; ring
  have hsα : 0 < Real.sin α := Real.sin_pos_of_pos_of_lt_pi hα0 (by linarith)
  nlinarith [hval, hsα]

end QOU.Archimedean
