import QOU.Transcendental.MassTheory.IdealTetEqChimney.Face3

/-
# File A3 — THE THEOREM: the vertex-defined ideal tetrahedron IS the chimney.

`idealTetrahedron ∞ P₁ P₂ P₃` (File A2) was built purely from its four ideal
vertices, with **no** reference to `chordHalfplane` or `inscribedTriangle`.  This
file DERIVES the chords from the faces and proves the region identity

    idealTetrahedron (circlePoint 1 t) (circlePoint 1 (t+2γ)) (circlePoint 1 (t+2γ+2α))
      = chimney (inscribedTriangle 1 t α β γ) 1

(for an acute admissible triple `α + β + γ = π`).  This is what upgrades the T2
development from `region_eq_chimney := rfl` (an adopted convention) to
`region_eq_chimney` **proved** as a genuine set-equality.

## The derivation (chords FROM the faces — the design rule)

The engine is `sarea_circlePoint_unit` (File A2): the signed area of the chord of
the unit circle between the vertices at angles `u` and `u + 2ψ`, tested against a
point `w`, is `2 sin ψ · (cos ψ − w·n)` with `n = (cos(u+ψ), sin(u+ψ))`.  That is
`2 sin ψ` times exactly the functional `cos ψ − w·n` a `chordHalfplane` compares to
`0`.  Orienting each vertical face by the opposite (interior) vertex — whose sign is
fixed by `inscribedTriangle_vertex_incidence` — turns the vertex-defined half-space
`{0 < sarea ·i · sarea ·w}` into the chord half-plane.  The hemisphere face is the
`∞`-side of the unit hemisphere, which is definitionally the chimney's floor.

Three vertical faces ⟶ the three chord half-planes; the hemisphere face ⟶ the floor;
their conjunction is the chimney.  Sorry-free, no new axiom; the ONLY cited input is
the totally-geodesic classification adopted (as a definition) in File A1.

Archimedean (ℝ): `sin`, `cos`, `Real.sqrt`, ordering — §7c.

  -- Ref: [milnor1982] Appendix ; [thurston1978] Ch. 7 ; [ratcliffe] §4.6–4.7
  -- Ref: [leitner2026] beans qou-idvt (T2), qou-473l (T2 vertex-independence)

The earlier steps of this file are a chain of modules under `IdealTetEqChimney/`, one
archimedean step each (issue #12834).

Archimedean step: T1 idealTet_eq_chimney
-/

namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

open Real
open QOU.Archimedean.HyperbolicVolume

/-- **THE THEOREM.**  The Milnor-normalized ideal tetrahedron with far vertex `∞` and
three finite vertices on the unit circle at angles `t`, `t + 2γ`, `t + 2γ + 2α`
(defined from those vertices in File A2, independently of any chord data) EQUALS the
chimney over the inscribed triangle of angles `(α, β, γ)`.

This replaces `region_eq_chimney := rfl` with a genuine set-equality: the region is
now an independent object, and its coincidence with the chimney is a proved theorem,
not an adopted convention.  Sorry-free; the only cited input is the totally-geodesic
classification adopted as a definition in File A1. -/
theorem idealTet_eq_chimney {t α β γ : ℝ}
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ0 : 0 < γ) (hsum : α + β + γ = π) :
    idealTetrahedron (circlePoint 1 t) (circlePoint 1 (t + 2 * γ))
        (circlePoint 1 (t + 2 * γ + 2 * α))
      = chimney (inscribedTriangle 1 t α β γ) 1 := by
  ext p
  have hf1 := face1 (t := t) hα0 hβ0 hγ0 hsum (p 0, p 1)
  have hf2 := face2 (t := t) hα0 hβ0 hγ0 hsum (p 0, p 1)
  have hf3 := face3 (t := t) hα0 hβ0 hγ0 hsum (p 0, p 1)
  -- membership in the four half-spaces (LHS) and in the chimney (RHS), unfolded
  have hL : p ∈ idealTetrahedron (circlePoint 1 t) (circlePoint 1 (t + 2 * γ))
        (circlePoint 1 (t + 2 * γ + 2 * α)) ↔
      (Real.sqrt ((1 : ℝ) ^ 2 - (p 0) ^ 2 - (p 1) ^ 2) < p 2)
        ∧ (p 0, p 1) ∈ chordHalfplane 1 (t + 2 * γ + α) α
        ∧ (p 0, p 1) ∈ chordHalfplane 1 (t + 2 * γ + 2 * α + β) β
        ∧ (p 0, p 1) ∈ chordHalfplane 1 (t + γ) γ := by
    rw [mem_idealTetrahedron]
    refine and_congr Iff.rfl (and_congr ?_ (and_congr ?_ ?_))
    · exact hf2
    · exact hf3
    · exact hf1
  rw [hL]
  simp only [chimney, inscribedTriangle, Set.mem_setOf_eq, Set.mem_inter_iff]
  constructor
  · rintro ⟨hfl, h2, h3, h1⟩; exact ⟨⟨⟨h1, h2⟩, h3⟩, hfl⟩
  · rintro ⟨⟨⟨h1, h2⟩, h3⟩, hfl⟩; exact ⟨hfl, h2, h3, h1⟩

end QOU.Archimedean
