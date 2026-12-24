import QOU.Transcendental.MassTheory.OrthoschemeTiling.HypVolumeChimneyInscribedTriangle

/-
  H4-5c-ii(b): THE TILING — the three wedges ARE the inscribed triangle.

      H4-5b       Vol(chimney (wedge R ψ) R)      =  Λ(ψ)
      H4-5c-i     Vol(chimney (wedgeAt R θ ψ) R)  =  Λ(ψ)          any axis
      H4-5c-ii(a) Vol(chimney (milnorWedges …) R) =  Λ(α)+Λ(β)+Λ(γ)
      HERE        milnorWedges  =ᵐ  inscribedTriangle

  This is the last open step of the H4 tier.  `hypVolume_chimney_milnorWedges`
  gave Milnor's value on Milnor's *pieces*; what was missing is that those
  pieces assemble into the triangle.  With this, the Λ-sum is a statement about
  a triangle inscribed in a circle.

  THREE INGREDIENTS, AND NONE OF THEM IS A CONVEXITY ARGUMENT.

  1. THE WEDGE IS EXACTLY THREE HALF-PLANES.  For `0 < ψ < π/2`,

         wedgeAt R θ ψ = {w·u_θ < R cos ψ} ∩ {w·v_{θ−ψ} > 0} ∩ {w·v_{θ+ψ} < 0}

     with `u_φ = (cos φ, sin φ)`, `v_φ = (−sin φ, cos φ)`.  The two edge
     conditions ARE `|w·v_θ| < (w·u_θ)·tan ψ`, on dividing by `cos ψ > 0`.
     H4-5c-ii(a) proved one direction of this (`wedgeAt_upper`,
     `wedgeAt_lower`, for the disjointness); the tiling needs the converse,
     `mem_wedgeAt_of_halfplanes`, which is what turns a membership test into
     three linear inequalities.

  2. `⊆` IS ONE LINEAR IDENTITY.  For a wedge at `(θ, ψ)` tested against the
     chord half-plane of its neighbour at `(θ+ψ+ψ', ψ')`:

         cos ψ · F  =  sin(ψ+ψ') · G₂  +  cos ψ' · G₃

     where `F = R cos ψ' − w·u_{θ+ψ+ψ'}` is the goal, `G₂ = −(w·v_{θ+ψ})` is
     the slack against the SHARED edge, and `G₃ = R cos ψ − w·u_θ` is the
     wedge's slack against its OWN chord.  Both coefficients are positive
     because `0 < ψ+ψ' < π`.  No convex hull, no barycentric coordinates: the
     containment of a triangle in a half-plane is a two-term positive
     combination.

  3. `⊇` IS A SIGN RELATION.  With `x = w·v_t`, `y = w·v_{t+2γ}`,
     `z = w·v_{t+2γ+2α}`,

         sin(2α)·x + sin(2β)·y + sin(2γ)·z = 0                (`perp_sign_relation`)

     and all three coefficients are positive, so `x, y, z` cannot be
     all-positive or all-negative.  The six surviving sign patterns each land
     in one sector, and `T ⊆ H_i` then gives `T ∩ S_i ⊆ W_i` for free.  So the
     covering needs no geometry beyond this one relation — in particular no
     `arctan`, no branch choice, and no arithmetic mod `2π` except in the two
     places where a wedge wraps past the first vertex.

  WHERE ACUTENESS ENTERS — a third time, and in the same way.  `0 < ψ+ψ' < π`
  in (2) and `2α, 2β, 2γ ∈ (0, π)` in (3) are the same inequality that
  H4-5c-ii(a) needed for the disjointness.  Acuteness continues to be *earned*
  from the separation argument rather than imported.

  SCOPE — the honest question here is the triangle's DEFINITION, not the
  tiling.  `inscribedTriangle` is *defined* as the intersection of the three
  chord half-planes.  That is what makes the tiling provable, and it is also
  where one could quietly assume the geometry.  The anchor against that is
  `inscribedTriangle_vertex_incidence`: each of the three points on the circle
  lies on exactly two of the three chord lines and strictly inside the third
  half-plane — the incidence pattern that pins the half-plane triple to THE
  triangle with those vertices.  A full
  `interior (convexHull ℝ {P₁, P₂, P₃})` identification is NOT attempted and
  is NOT claimed.

  And, unchanged from H4-5c-ii(a): this says nothing about ideal tetrahedra.
  That a chimney over the inscribed triangle IS the ideal tetrahedron of the
  corresponding dihedral angles is Milnor's geometric identification, and
  Mathlib has no ideal tetrahedra.

  Archimedean (ℝ): `sin`, `cos`, `tan`, Lebesgue measure, ordering — §7c.

  -- Ref: [milnor1982] Appendix (the circumcentre subdivision)
  -- Ref: [thurston1978] Ch. 7
  -- Ref: [leitner2026] beans qou-w3eg (H4-5), qou-5gai (H4)
-/

/-!

The earlier steps of this file are a chain of modules under `OrthoschemeTiling/`, one
archimedean step each (issue #12834).

Archimedean step: T3 inscribedTriangle_vertex_incidence
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-! ### 9. The anchor: the definition really is the triangle with those vertices

`inscribedTriangle` is DEFINED as an intersection of three half-planes.  This
is what keeps that from quietly assuming the geometry: the three points of the
circle at angles `t`, `t+2γ`, `t+2γ+2α` sit on the boundary in the pattern that
characterises a triangle's vertices — each on exactly two of the three chord
lines, and strictly inside the third half-plane.

That, plus convexity of a half-plane intersection, is what "the triangle with
those vertices" means.  A full `interior (convexHull ℝ {P₁, P₂, P₃})`
identification is not attempted here. -/

/-- **Vertex incidence.**  Each of the three circle points lies ON two chord
lines and STRICTLY INSIDE the third half-plane.

This is what pins `inscribedTriangle` to the triangle whose vertices are the
three named points of the circle.  Strictness in the third slot is where
`0 < R` is spent: the gap is `2R·sin·sin`.

**No acuteness.**  This statement held for every positive triple summing to `π`
all along; the three `< π/2` hypotheses it used to carry were inherited from its
neighbours and were consumed by nothing (dropped 2026-09-08, bean `qou-w3eg`).
Each is spent only inside a `Real.sin_pos_of_pos_of_lt_pi` whose side goal is
`X < π`, and `α + β + γ = π` with the other two positive already gives that.
The gap `cos ψ' − cos(2ψ+ψ') = 2 sin(ψ+ψ') sin ψ` is positive whenever both
sines are, which on the simplex is everywhere.

That matters downstream rather than here: this lemma is the only place the
`idealTet_eq_chimney` chain touched acuteness, so its removal carries the
vertex-defined-region identity to obtuse triangles as well. -/
theorem inscribedTriangle_vertex_incidence {R t α β γ : ℝ} (hR : 0 < R)
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ0 : 0 < γ) (hsum : α + β + γ = π) :
    -- P₁, at angle `t`: on chord lines 1 and 3, strictly inside half-plane 2
    ((circlePoint R t).1 * Real.cos (t + γ) + (circlePoint R t).2 * Real.sin (t + γ)
        = R * Real.cos γ
      ∧ (circlePoint R t).1 * Real.cos (t + 2 * γ + 2 * α + β)
          + (circlePoint R t).2 * Real.sin (t + 2 * γ + 2 * α + β) = R * Real.cos β
      ∧ circlePoint R t ∈ chordHalfplane R (t + 2 * γ + α) α)
    -- P₂, at angle `t+2γ`: on chord lines 1 and 2, strictly inside half-plane 3
    ∧ ((circlePoint R (t + 2 * γ)).1 * Real.cos (t + γ)
          + (circlePoint R (t + 2 * γ)).2 * Real.sin (t + γ) = R * Real.cos γ
      ∧ (circlePoint R (t + 2 * γ)).1 * Real.cos (t + 2 * γ + α)
          + (circlePoint R (t + 2 * γ)).2 * Real.sin (t + 2 * γ + α) = R * Real.cos α
      ∧ circlePoint R (t + 2 * γ) ∈ chordHalfplane R (t + 2 * γ + 2 * α + β) β)
    -- P₃, at angle `t+2γ+2α`: on chord lines 2 and 3, strictly inside half-plane 1
    ∧ ((circlePoint R (t + 2 * γ + 2 * α)).1 * Real.cos (t + 2 * γ + α)
          + (circlePoint R (t + 2 * γ + 2 * α)).2 * Real.sin (t + 2 * γ + α)
            = R * Real.cos α
      ∧ (circlePoint R (t + 2 * γ + 2 * α)).1 * Real.cos (t + 2 * γ + 2 * α + β)
          + (circlePoint R (t + 2 * γ + 2 * α)).2 * Real.sin (t + 2 * γ + 2 * α + β)
            = R * Real.cos β
      ∧ circlePoint R (t + 2 * γ + 2 * α) ∈ chordHalfplane R (t + γ) γ) := by
  have hπ : 0 < π := Real.pi_pos
  have sα : 0 < Real.sin α := Real.sin_pos_of_pos_of_lt_pi hα0 (by linarith)
  have sβ : 0 < Real.sin β := Real.sin_pos_of_pos_of_lt_pi hβ0 (by linarith)
  have sγ : 0 < Real.sin γ := Real.sin_pos_of_pos_of_lt_pi hγ0 (by linarith)
  -- the strict slot, three times: `cos ψ' − cos(2ψ+ψ') = 2 sin(ψ+ψ') sin ψ`
  have strict : ∀ x y : ℝ, 0 < Real.sin (y + x) → 0 < Real.sin y →
      R * Real.cos (2 * y + x) < R * Real.cos x := by
    intro x y hsyx hsy
    nlinarith [cos_sub_cos_two_mul_add x y, mul_pos hsyx hsy]
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩
  · rw [circlePoint_dot, show t - (t + γ) = -γ by ring, Real.cos_neg]
  · rw [circlePoint_dot, show t - (t + 2 * γ + 2 * α + β) = β - 2 * π by linarith,
      Real.cos_sub_two_pi]
  · simp only [chordHalfplane, Set.mem_setOf_eq]
    rw [circlePoint_dot, show t - (t + 2 * γ + α) = -(2 * γ + α) by ring, Real.cos_neg]
    exact strict α γ (by rw [show γ + α = π - β by linarith, Real.sin_pi_sub]; exact sβ) sγ
  · rw [circlePoint_dot, show t + 2 * γ - (t + γ) = γ by ring]
  · rw [circlePoint_dot, show t + 2 * γ - (t + 2 * γ + α) = -α by ring, Real.cos_neg]
  · simp only [chordHalfplane, Set.mem_setOf_eq]
    rw [circlePoint_dot,
      show t + 2 * γ - (t + 2 * γ + 2 * α + β) = -(2 * α + β) by ring, Real.cos_neg]
    exact strict β α (by rw [show α + β = π - γ by linarith, Real.sin_pi_sub]; exact sγ) sα
  · rw [circlePoint_dot, show t + 2 * γ + 2 * α - (t + 2 * γ + α) = α by ring]
  · rw [circlePoint_dot, show t + 2 * γ + 2 * α - (t + 2 * γ + 2 * α + β) = -β by ring,
      Real.cos_neg]
  · simp only [chordHalfplane, Set.mem_setOf_eq]
    rw [circlePoint_dot, show t + 2 * γ + 2 * α - (t + γ) = 2 * α + γ by ring]
    exact strict γ α (by rw [show α + γ = π - β by linarith, Real.sin_pi_sub]; exact sβ) sα

end QOU.Archimedean.HyperbolicVolume
