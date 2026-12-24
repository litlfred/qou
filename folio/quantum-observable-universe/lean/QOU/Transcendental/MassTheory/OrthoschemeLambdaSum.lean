import QOU.Transcendental.MassTheory.OrthoschemeLambdaSum.HypVolumeChimneyUnion₃

/-
  H4-5c-ii (partial): THE Λ-SUM — three disjoint wedges, and Milnor's
  configuration.

      H4-5b    Vol(chimney (wedge R ψ) R)     =  Λ(ψ)
      H4-5c-i  Vol(chimney (wedgeAt R θ ψ) R) =  Λ(ψ)        any axis
      HERE     Vol(chimney (W₁ ∪ W₂ ∪ W₃) R)  =  Λ(α)+Λ(β)+Λ(γ)

  **This is the first statement in the tier with `Λ(α)+Λ(β)+Λ(γ)` on the
  right** — the shape of Milnor's theorem.  It is stated for the explicit
  union of the three wedges of his circumcentre subdivision, at the axes and
  half-angles his construction produces from a triangle with inscribed angles
  `(α, β, γ)`.

  WHAT WAS STILL OPEN HERE, AND IT WAS EXACTLY ONE THING: that this union
  **is** the inscribed triangle.  `milnorWedges` is a union of three
  explicitly-described regions, not a triangle, and nothing in THIS file says
  otherwise.  That step — H4-5c-ii(b) — is now **proved**, in
  `QOU.Archimedean.OrthoschemeTiling`
  (`milnorWedges_ae_eq_inscribedTriangle`, and the Λ-sum restated on the
  triangle as `hypVolume_chimney_inscribedTriangle`).  The scope section at the
  bottom of this file records what that did and did not settle.

  THE DISJOINTNESS IS ALGEBRAIC, NOT ANGULAR — this is the technical point of
  the file, and it is what made the step tractable.  The obvious route is to
  read off each wedge's angular interval and show the intervals are disjoint
  mod `2π`; that drags in `arctan`, branch choices, and modular arithmetic on
  angles.  Instead, `inner_perp_rotL` gives the identity

      ⟨rot_θ v , (−sin(θ+ψ), cos(θ+ψ))⟩  =  −v₁ sin ψ + v₂ cos ψ,

  from which each wedge lies **strictly inside a half-plane through the
  origin** bounded by each of its two edge directions (`wedgeAt_upper`,
  `wedgeAt_lower`).  Two wedges sharing an edge direction are then separated
  by that one line — a linear inequality, no angles, no `arctan`, no `mod 2π`.
  The wrap-around pair is handled by `2π`-periodicity of `sin`/`cos`, which is
  the only place periodicity appears at all.

  WHERE ACUTENESS ENTERS, precisely.  A wedge of half-angle `ψ` fits strictly
  inside a half-plane bounded by its own edge exactly when its full opening
  `2ψ` is less than `π`, i.e. `ψ < π/2`.  For Milnor's configuration the
  half-angles ARE the inscribed angles, so `ψ < π/2` for all three is exactly
  "all three angles acute" — Milnor's stated hypothesis, arrived at from the
  separation argument rather than imported.  This is the honest reason the
  acute case is easier; it is NOT a reason the identity would fail otherwise
  (see the scope note).

  Archimedean (ℝ): `sin`, `cos`, `tan`, Lebesgue measure, ordering — §7c.

  -- Ref: [milnor1982] Appendix (the circumcentre subdivision)
  -- Ref: [thurston1978] Ch. 7
  -- Ref: [leitner2026] beans qou-w3eg (H4-5), qou-5gai (H4)

The earlier steps of this file are a chain of modules under `OrthoschemeLambdaSum/`, one
archimedean step each (issue #12834).

Archimedean step: T3 hypVolume_chimney_milnorWedges
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- The three wedges of Milnor's subdivision, for a triangle inscribed in the
circle of radius `R` with inscribed angles `(α, β, γ)` and first vertex at
angle `t`. -/
def milnorWedges (R t α β γ : ℝ) : Set (ℝ × ℝ) :=
  wedgeAt R (t + γ) γ ∪ wedgeAt R (t + 2 * γ + α) α ∪
    wedgeAt R (t + 2 * γ + 2 * α + β) β

/-- **Milnor's Λ-sum, for the union of the three wedges.**

    Vol(chimney (milnorWedges R t α β γ) R)  =  Λ(α) + Λ(β) + Λ(γ)

The hypotheses are exactly his: the three angles are positive, sum to `π`, and
are acute.  Acuteness is used **only** through `disjoint_wedgeAt_adjacent` /
`disjoint_wedgeAt_wrap` — a wedge fits strictly inside a half-plane bounded by
its own edge exactly when `2ψ < π`.

**This is not yet a statement about a triangle.**  `milnorWedges` is a union of
three explicitly-described regions of the plane.  That it EQUALS the closed
triangle inscribed in the circle, up to null sets, is the one remaining step —
see the scope note below. -/
theorem hypVolume_chimney_milnorWedges {R t α β γ : ℝ} (hR : 0 < R)
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ0 : 0 < γ)
    (hα : α < π / 2) (hβ : β < π / 2) (hγ : γ < π / 2)
    (hsum : α + β + γ = π) :
    hypVolume (chimney (milnorWedges R t α β γ) R)
      = ENNReal.ofReal (Lob α + Lob β + Lob γ) := by
  rw [show Lob α + Lob β + Lob γ = Lob γ + Lob α + Lob β by ring]
  refine hypVolume_chimney_union₃ hR hγ0 hγ hα0 hα hβ0 hβ ?_ ?_ ?_
  · -- wedge γ meets wedge α along the ray to the second vertex
    exact disjoint_wedgeAt_adjacent hγ0 hγ hα0 hα (by ring)
  · -- wedge γ and wedge β close the circle: this is where `α+β+γ = π` is used
    refine disjoint_wedgeAt_wrap hγ0 hγ hβ0 hβ ?_
    rw [← hsum]; ring
  · -- wedge α meets wedge β along the ray to the third vertex
    exact disjoint_wedgeAt_adjacent hα0 hα hβ0 hβ (by ring)

/-! ### 5. Scope — and what closed the remaining step

`hypVolume_chimney_milnorWedges` is Milnor's value on Milnor's pieces.  What it
is **not**, on its own, is a statement about a triangle.  The gap was precise:

    milnorWedges R t α β γ  =ᵐ  (the closed triangle inscribed in the circle
                                 of radius R with inscribed angles α, β, γ
                                 and first vertex at angle t)

and it is now **proved** — `milnorWedges_ae_eq_inscribedTriangle` in
`QOU.Archimedean.OrthoschemeTiling`, which also restates the Λ-sum on the
triangle (`hypVolume_chimney_inscribedTriangle`).  Both inclusions were genuine
work, and neither needed the machinery one might expect:

* `⊆` — each wedge inside the triangle.  NOT a convexity argument: the single
  identity `cos ψ · F = sin(ψ+ψ') · G₂ + cos ψ' · G₃` puts a wedge inside a
  neighbour's chord half-plane as a two-term positive combination
  (`wedgeAt_lt_chord_next` / `_prev`).
* `⊇` — the three wedges cover.  NOT a covering computation: the sign relation
  `sin 2α·x + sin 2β·y + sin 2γ·z = 0` (`perp_sign_relation`) has positive
  coefficients, so the edge functionals are never all-positive or all-negative,
  and the six surviving sign patterns each land in one sector.

The exceptional set taken there is the three edge LINES rather than the three
spine segments — larger than necessary, but null for a cheaper reason (each is
the kernel of a nonzero linear functional) — hence `=ᵐ`.

The pre-Lean set-level evidence that made it worth starting is in
`computations/milnor_subdivision_obtuse_scope_probe.py`; the identities the
proof actually rests on are certified in
`computations/milnor_tiling_certificate_probe.py` (9/9 at 50 dps).

What that step did **not** settle is the triangle's *definition*:
`inscribedTriangle` is defined as an intersection of three chord half-planes,
anchored to the intended triangle by `inscribedTriangle_vertex_incidence` and
not by a `convexHull` identification.

Beyond that, and unchanged: this says nothing about ideal tetrahedra.  That a
chimney over the inscribed triangle IS the ideal tetrahedron of the
corresponding dihedral angles is Milnor's geometric identification, and Mathlib
has no ideal tetrahedra.

**On the obtuse case.**  Acuteness is used here only to separate the wedges.
It is NOT evidence that the identity fails for obtuse triangles — it does not:
`Λ(α)+Λ(β)+Λ(γ)` reproduces the base integral over obtuse and right inscribed
triangles to `~1e-17`
(`computations/milnor_subdivision_obtuse_scope_probe.py`, 15/15).  What fails
for obtuse triangles is this SUBDIVISION: the circumcentre leaves the triangle
and one wedge must be subtracted rather than added.  Scope-(a) — a statement
about a proof route, not about the theorem. -/

end QOU.Archimedean.HyperbolicVolume
