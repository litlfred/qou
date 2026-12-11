import QOU.Transcendental.MassTheory.ObtuseTiling.IdealTetVolumeOfVerticesObtuse

/-
  The obtuse tiling — assembling the a.e. decomposition (bean `qou-w3eg`, H4-5).

  The ingredients are proved in `ObtuseWedgeDegenerate.lean`; this file is the
  assembly.  It reaches, for `π/2 < γ`:

      inscribedTriangle R t α β γ
        =ᵐ (wedgeAt R (t+2γ+α) α ∪ wedgeAt R (t+2γ+2α+β) β)
             \ wedgeAt R (t+γ+π) (π−γ)            (`obtuseWedges_ae_eq_…`)

      Vol(chimney (inscribedTriangle R t α β γ) R) = Λ(α) + Λ(β) + Λ(γ)
                                    (`hypVolume_chimney_inscribedTriangle_obtuse`)

  the second being the obtuse counterpart of `hypVolume_chimney_inscribedTriangle`
  (which assumes all three angles acute); the identity itself on an ideal
  tetrahedron (`idealTetVolume_of_vertices_obtuse`); and the RIGHT-ANGLED case
  `γ = π/2` (`…_right`), which completes the coverage.

  **THE IDENTITY IS UNCONDITIONAL** —
  `idealTetVolume_of_vertices_unconditional`, at the end of the file: no
  acuteness, no distinguished angle, no case hypothesis.  Just `0 < α, β, γ` and
  `α + β + γ = π`.

  Getting there needed one step beyond the three cases, and it is worth naming
  because an earlier revision of this header asserted the conclusion without it.
  The three cases are stated with `γ` as the distinguished angle, so a triple
  whose non-acute angle is `α` or `β` satisfies none of them **as written**.
  "Every admissible triple is covered" was therefore a claim about a relabelling
  that had not been taken.

  It is now taken, and it is exact rather than approximate: with `α+β+γ = π` a
  cyclic relabel of the angles plus the matching shift of the base angle names
  the *same three circle points* (the third lands on `t + 2π`), so it is the same
  region — `idealTetrahedron_cyclic`, which in turn is just
  `verticalHalfSpaceThrough_swap`: that half-space is a product of two signed
  areas sharing an edge, and swapping the edge's endpoints negates both.

  This header said otherwise, and was wrong in two independent ways.  It read:
  *"Between them the two cover every triangle except the right-angled one, where
  `γ = π/2` degenerates `W_sub` to a half-plane and the `ψ < π/2` wedge machinery
  fails on both sides."*

  * `W_sub` does **not** degenerate to a half-plane — it degenerates to the EMPTY
    SET (`wedgeAt_pi_div_two_eq_empty`).  Its chord bound `⟨w,u⟩ < R cos(π−γ) = 0`
    cuts away exactly the half-plane its half-turn opening would sweep.
  * Because there is then nothing to subtract, the right-angled case is not the
    hard leftover it was billed as — it is the EASIEST of the three.  It needs no
    subtraction and, unlike the obtuse case, no `γ`-chord null set either: the two
    certificates give that chord strictly.

  Both errors are the same one twice: reasoning about a degeneration from its
  description instead of evaluating it.

  **This header said the opposite twice, and the retraction is the useful part.**
  It read: *"SCOPE — this does not close the obtuse case … `idealTet_eq_chimney`
  still carries `α, β, γ < π/2` and is a set equality — analytic continuation
  cannot supply it, and neither can anything here."*  The premise was checked and
  is false: that theorem's three acuteness hypotheses were **unused**, spent only
  on `X < π` side goals the angle sum already gives.  Dropping them costs three
  edits and closes the case.  The lesson is not about this file — a hypothesis
  inherited down a chain is not evidence that the chain needs it, and I asserted
  the gate twice without reading the proof that was supposed to enforce it.

  **Both** directions of the tiling are a.e. rather than strict, over two
  different null sets:

  * `T \ RHS` is controlled by the wedge EDGE LINES, exactly as in the acute
    `milnorWedges_ae_eq_inscribedTriangle` — lines through the origin, killed by
    `volume_perpLine`.
  * `RHS \ T` is controlled by the `γ`-CHORD LINE.  That is an *affine* line,
    not one through the origin, and `volume_perpLine` does not reach it — hence
    `volume_chordLine` below.  The reason is `gamma_chord_of_mem_alpha`, which
    concludes `≤` and cannot conclude `<`: a point on that chord line is in
    neither side.

  Archimedean (ℝ): `Real.pi`, ordering — §7c.

  -- Ref: [milnor1982] https://doi.org/10.1090/S0273-0979-1982-14958-8
  -- Ref: [leitner2026] bean qou-w3eg (H4-5 obtuse)
-/

/-!

The earlier steps of this file are a chain of modules under `ObtuseTiling/`, one
archimedean step each (issue #12834).

Archimedean step: T3 idealTetVolume_of_vertices_unconditional
-/

namespace QOU.Archimedean.HyperbolicVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open Real Set MeasureTheory

/-! ### MILNOR'S THEOREM, unconditional — and the gap in "covers the whole simplex"

The three cases above are stated with `γ` as the distinguished angle. A triple
whose non-acute angle is `α` or `β` satisfies none of them as written, so
"every admissible triple is covered" was, strictly, a claim about a relabelling
step that had not been taken. This section takes it.

The relabelling is exact rather than approximate, because the three vertices are
literally the same points. With `α + β + γ = π`,

    Region(α,β,γ) at `t`   has vertices  t, t+2γ, t+2γ+2α
    Region(β,γ,α) at `t+2γ`     "        t+2γ, t+2γ+2α, t+2γ+2α+2β = t+2π

and `t + 2π` is `t` on the circle. So a cyclic relabel of the angles, together
with the matching shift of the base angle, names the *same* ideal tetrahedron —
provided `idealTetrahedron` does not care about the order of its three vertices,
which is `idealTetrahedron_cyclic` below. `Λ(α)+Λ(β)+Λ(γ)` is symmetric outright.

The whole thing rests on one observation: `verticalHalfSpaceThrough b c i` is a
product of two signed areas sharing the edge `b c`, so swapping `b` and `c`
negates both and changes nothing. -/

/-- **The oriented half-space does not care which end of its edge is first.**
Both factors of `sarea b c i * sarea b c (p 0, p 1)` flip under the swap. -/
theorem verticalHalfSpaceThrough_swap (b c i : ℝ × ℝ) :
    verticalHalfSpaceThrough c b i = verticalHalfSpaceThrough b c i := by
  ext p
  simp only [verticalHalfSpaceThrough, Set.mem_setOf_eq, sarea_swap b c i,
    sarea_swap b c (p 0, p 1), neg_mul_neg]

/-- **The ideal tetrahedron is invariant under cycling its vertices.**  Its three
vertical faces are the same three half-spaces, listed in a different order, once
`verticalHalfSpaceThrough_swap` is used to align the two that appear with their
edge reversed. -/
theorem idealTetrahedron_cyclic (P₁ P₂ P₃ : ℝ × ℝ) :
    idealTetrahedron P₂ P₃ P₁ = idealTetrahedron P₁ P₂ P₃ := by
  simp only [idealTetrahedron, verticalHalfSpaceThrough_swap P₁ P₃ P₂,
    verticalHalfSpaceThrough_swap P₁ P₂ P₃]
  ext p
  simp only [Set.mem_inter_iff]
  tauto

/-- `circlePoint` is `2π`-periodic — the step that turns the third relabelled
vertex `t + 2γ + 2α + 2β` back into the first. -/
theorem circlePoint_add_two_pi (R a : ℝ) :
    circlePoint R (a + 2 * π) = circlePoint R a := by
  simp [circlePoint, Real.cos_add_two_pi, Real.sin_add_two_pi]

/-- **The non-acute case in one statement** — obtuse and right-angled together,
`π/2 ≤ γ`. -/
theorem idealTetVolume_of_vertices_nonacute {t α β γ : ℝ}
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ : π / 2 ≤ γ) (hsum : α + β + γ = π) :
    hypVolume (idealTetrahedron (circlePoint 1 t) (circlePoint 1 (t + 2 * γ))
        (circlePoint 1 (t + 2 * γ + 2 * α)))
      = ENNReal.ofReal (Lob α + Lob β + Lob γ) := by
  rcases eq_or_lt_of_le hγ with h | h
  · exact idealTetVolume_of_vertices_right hα0 hβ0 h.symm hsum
  · exact idealTetVolume_of_vertices_obtuse hα0 hβ0 h hsum

/-- **MILNOR'S IDENTITY, UNCONDITIONAL.**

    Vol(idealTetrahedron P₁ P₂ P₃) = Λ(α) + Λ(β) + Λ(γ)

for EVERY positive triple summing to `π` — no acuteness, no distinguished angle,
no case hypothesis at all.  The region is the independently-defined one (four
geodesic half-spaces from the four ideal vertices).

The proof is a four-way split.  All three acute is
`MostowIdealTetVolume.idealTetVolume_of_vertices` (File A4).  `γ` non-acute is
`idealTetVolume_of_vertices_nonacute`.  The other two are that same theorem after
a cyclic relabel, which `idealTetrahedron_cyclic` and `circlePoint_add_two_pi`
show is the identity on the region.  `at_most_one_obtuse` is not needed: the
split is by cases rather than by exclusion, and a triple with two non-acute
angles simply lands in a branch whose hypotheses `linarith` refutes.

Closed modulo the single cited totally-geodesic / normalized-position
identification (File A1's `geodesicPlaneThrough`), which the acute theorem
already rested on; the non-acute cases add nothing to it. -/
theorem idealTetVolume_of_vertices_unconditional {t α β γ : ℝ}
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ0 : 0 < γ) (hsum : α + β + γ = π) :
    hypVolume (idealTetrahedron (circlePoint 1 t) (circlePoint 1 (t + 2 * γ))
        (circlePoint 1 (t + 2 * γ + 2 * α)))
      = ENNReal.ofReal (Lob α + Lob β + Lob γ) := by
  rcases le_or_gt (π / 2) γ with hγ | hγ
  · exact idealTetVolume_of_vertices_nonacute hα0 hβ0 hγ hsum
  rcases le_or_gt (π / 2) α with hα | hα
  · -- relabel `(α,β,γ) ↦ (β,γ,α)` and shift the base angle to `t + 2γ`
    have hregion : idealTetrahedron (circlePoint 1 (t + 2 * γ))
          (circlePoint 1 (t + 2 * γ + 2 * α))
          (circlePoint 1 (t + 2 * γ + 2 * α + 2 * β))
        = idealTetrahedron (circlePoint 1 t) (circlePoint 1 (t + 2 * γ))
            (circlePoint 1 (t + 2 * γ + 2 * α)) := by
      rw [show t + 2 * γ + 2 * α + 2 * β = t + 2 * π by linarith,
        circlePoint_add_two_pi]
      exact idealTetrahedron_cyclic _ _ _
    have := idealTetVolume_of_vertices_nonacute (t := t + 2 * γ) (α := β)
      (β := γ) (γ := α) hβ0 hγ0 hα (by linarith)
    rw [hregion] at this
    rw [this]; ring_nf
  rcases le_or_gt (π / 2) β with hβ | hβ
  · -- relabel twice: `(α,β,γ) ↦ (γ,α,β)`, base angle `t + 2γ + 2α`
    have hregion : idealTetrahedron (circlePoint 1 (t + 2 * γ + 2 * α))
          (circlePoint 1 (t + 2 * γ + 2 * α + 2 * β))
          (circlePoint 1 (t + 2 * γ + 2 * α + 2 * β + 2 * γ))
        = idealTetrahedron (circlePoint 1 t) (circlePoint 1 (t + 2 * γ))
            (circlePoint 1 (t + 2 * γ + 2 * α)) := by
      rw [show t + 2 * γ + 2 * α + 2 * β = t + 2 * π by linarith,
        show t + 2 * π + 2 * γ = (t + 2 * γ) + 2 * π by ring,
        circlePoint_add_two_pi, circlePoint_add_two_pi]
      rw [idealTetrahedron_cyclic, idealTetrahedron_cyclic]
    have := idealTetVolume_of_vertices_nonacute (t := t + 2 * γ + 2 * α) (α := γ)
      (β := α) (γ := β) hγ0 hα0 hβ (by linarith)
    rw [hregion] at this
    rw [this]; ring_nf
  · -- all three acute
    exact MostowIdealTetVolume.idealTetVolume_of_vertices hα0 hβ0 hγ0 hα hβ hγ hsum

end QOU.Archimedean.HyperbolicVolume
