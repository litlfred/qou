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
import QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate
import QOU.Transcendental.MassTheory.IdealTetObtuseReduction
import QOU.Transcendental.MassTheory.IdealTetEqChimney
import QOU.Transcendental.MassTheory.MostowIdealTetVolume

/-!
# ObtuseTiling

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.ObtuseTiling`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.
-/
namespace QOU.Archimedean.HyperbolicVolume

/-! ### The covering — and why the acute sign relation does NOT survive

In the acute case (`inscribedTriangle_subset_milnorWedges_of_ne`) the covering
is carried entirely by `perp_sign_relation`

    sin(2α)·x + sin(2β)·y + sin(2γ)·z = 0,        x = perp_t, y = perp_{t+2γ},
                                                  z = perp_{t+2γ+2α}

whose three coefficients are positive, so the all-positive and all-negative sign
patterns are impossible and the six survivors are exactly the six sectors.

**With `γ` obtuse that argument fails, and not marginally.**  `sin 2γ < 0`
(`sin_two_mul_neg_of_obtuse`), so the relation reads `a·x + b·y = c·z` with
`a, b, c > 0`, which forbids only `(+,+,−)` and `(−,−,+)`.  Of the six
remaining patterns **four** — `(+,+,+)`, `(+,−,+)`, `(+,−,−)`, `(−,−,−)` —
put the point in neither surviving wedge.  So the sign relation alone cannot
close the obtuse covering: it is not that the proof needs adapting, it is that
the fact it establishes is no longer sufficient.

What replaces it is a *stronger* geometric input, and it makes the sign relation
unnecessary rather than merely insufficient: the triangle lies inside the cone
spanned by the two rays `O→V₁` and `O→V₂`, i.e.

    w ∈ T   ⟹   perp_t(w) < 0   and   perp_{t+2γ}(w) > 0.

That is `γ` obtuse saying the circumcentre has left the triangle across the
`γ`-chord `V₁V₂`.  With both of those in hand a single case split on the sign of
`perp_{t+2γ+2α}` finishes: negative puts the point in `W_α`, positive in `W_β`.

Two consequences worth stating, because they are better than the acute case
rather than worse:

* the covering needs **one** edge functional to be nonzero, not three, so this
  direction's null set is a single line rather than three;
* neither bound needs `perp_sign_relation`, `perp_three_angle_relation`, or any
  disjointness — each is a two-term identity against the two chords meeting at
  the vertex in question. -/

/-! ### The obtuse decomposition -/

/-! ### The Λ-sum on an obtuse triangle

The set-level tiling above becomes the volume identity by additivity.  The one
thing worth watching is that **the subtraction never happens in `ℝ≥0∞`** — it is
carried out in `ℝ` at the very end.  Rather than computing
`Vol(W_α) + Vol(W_β) − Vol(W_sub)`, which would need truncated subtraction and a
finiteness side-condition at every step, the argument reads the partition the
other way round:

    W_α ∪ W_β  =ᵐ  T ⊔ W_sub          (disjointly)

so `Vol(W_α) + Vol(W_β) = Vol(T) + Vol(W_sub)` is a statement about **sums**, and
`Vol(T)` is recovered by cancelling the finite term `Vol(W_sub)`.  That the
union is a.e. the *disjoint* union of the two is exactly what
`wedgeAt_sub_subset_alphaBeta_of_ne` and `notMem_sub_of_mem_inscribedTriangle`
supply: containment one way, strict disjointness the other. -/

/-! ### The RIGHT-ANGLED case — `γ = π/2`, where there is nothing to subtract

The two theorems above and the acute `hypVolume_chimney_inscribedTriangle` left
exactly one slice uncovered, and this file's header used to say it "degenerates
`W_sub` to a half-plane and the `ψ < π/2` wedge machinery fails on both sides".
Half right. The machinery does fail — but not into a half-plane:

    `wedgeAt R θ (π/2) = ∅`.

Lean's `tan (π/2) = 0` (division by `cos (π/2) = 0`, the junk value), so the
wedge's second condition reads `|⟨w,v_θ⟩| < 0` and no point satisfies it. That is
not a defect of the junk value — it is geometrically right: `W_sub`'s chord
bound is `⟨w,u⟩ < R cos(π−γ) = 0` and its opening is a half-turn, so the
half-plane it would sweep is cut away by its own chord.

So at `γ = π/2` **there is nothing to subtract**, which is the analytic shadow of
`Λ(π/2) = 0`: the circumcentre sits exactly ON the hypotenuse `V₁V₂` (the
`γ`-chord is a diameter), the boundary case between inside and outside, and the
two surviving wedges tile the triangle outright.

The one step that does not survive is the `γ`-chord. Above it is extracted from
`w ∉ W_sub` (`gamma_chord_of_notMem_sub`), and with `W_sub = ∅` that hypothesis
is free and carries no information. It is replaced by the SAME two certificates,
used a third time: at `cos γ = 0` each collapses to a single term,

    perp_{t+2γ}·sin β = cos α·(γ-chord slack)      (so `w ∈ W_α` ⟹ slack > 0)
    perp_t·sin α      = −cos β·(γ-chord slack)     (so `w ∈ W_β` ⟹ slack > 0)

and the chord comes out STRICT rather than `≤`. This direction therefore needs
**no** null set at all — unlike the obtuse case, where the `≤` of
`gamma_chord_of_mem_alpha` is what forces `volume_chordLine`. -/

/-! ### The obtuse case of Milnor's identity

The chimney statement above becomes a statement about an **ideal tetrahedron**
through `idealTet_eq_chimney`, which identifies the vertex-defined region (an
intersection of four geodesic half-spaces) with the chimney over the inscribed
triangle.

That theorem used to carry `α, β, γ < π/2`, and this file's own header named it
as the reason the obtuse case stayed open — a *set* equality, which no
continuation argument can supply.  **Those hypotheses were unused.**  They were
spent only inside `Real.sin_pos_of_pos_of_lt_pi` side goals of the form `X < π`,
which `α + β + γ = π` already gives from the positivity of the other two; the
whole chain — `inscribedTriangle_vertex_incidence`, `face1`/`face2`/`face3`,
`idealTet_eq_chimney` — is acuteness-free once they are dropped.

So the gate was inherited, not real, and the obtuse case closes here. -/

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

end QOU.Archimedean.HyperbolicVolume
