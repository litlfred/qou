import QOU.Transcendental.MassTheory.ObtuseTiling.NotMemSubOfMemInscribedTriangle

/-!
# `ObtuseTiling`, step 3 of 20: `perp_start_certificate`

Split from `QOU.Transcendental.MassTheory.ObtuseTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseTiling.lean`.

Archimedean step: T1 perp_start_certificate
-/

namespace QOU.Archimedean.HyperbolicVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open Real Set MeasureTheory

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

/-- **Certificate for the first edge functional**, against the two chords that
meet at the triangle's first vertex `V₁ = R·u_t`.

Writing `P = R − ⟨w,u_t⟩` and `Q = perp_t(w)`, the shift identity
`⟨w,u_{t+φ}⟩ = ⟨w,u_t⟩ cos φ + Q sin φ` turns the two chord slacks into

    F := R cos γ − ⟨w,u_{t+γ}⟩   = P cos γ − Q sin γ      (the γ-chord, V₁V₂)
    G := R cos β − ⟨w,u_{t−β}⟩   = P cos β + Q sin β      (the β-chord, V₃V₁)

and eliminating `P` gives `Q·sin(β+γ) = G cos γ − F cos β`, which is the
statement below once `sin(β+γ) = sin α` and `t + 2γ + 2α + β = t − β + 2π`.
Note `R` cancels: both sides are `R`-free, and the identity holds for every `w`
and every angle triple summing to `π`, acute or not. -/
theorem perp_start_certificate {R t α β γ : ℝ} (hsum : α + β + γ = π) (w : ℝ × ℝ) :
    (-(w.1 * Real.sin t) + w.2 * Real.cos t) * Real.sin α
      = Real.cos γ * (R * Real.cos β
            - (w.1 * Real.cos (t + 2 * γ + 2 * α + β)
                + w.2 * Real.sin (t + 2 * γ + 2 * α + β)))
        - Real.cos β * (R * Real.cos γ
            - (w.1 * Real.cos (t + γ) + w.2 * Real.sin (t + γ))) := by
  rw [show t + 2 * γ + 2 * α + β = t - β + 2 * π by linarith,
    Real.cos_add_two_pi, Real.sin_add_two_pi,
    show α = π - (β + γ) by linarith, Real.sin_pi_sub]
  simp only [Real.sin_add, Real.cos_add, Real.sin_sub, Real.cos_sub]
  ring

end QOU.Archimedean.HyperbolicVolume
