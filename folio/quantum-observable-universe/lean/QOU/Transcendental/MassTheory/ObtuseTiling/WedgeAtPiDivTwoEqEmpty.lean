import QOU.Transcendental.MassTheory.ObtuseTiling.HypVolumeChimneyInscribedTriangleObtuse

/-!
# `ObtuseTiling`, step 13 of 20: `wedgeAt_pi_div_two_eq_empty`

Split from `QOU.Transcendental.MassTheory.ObtuseTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseTiling.lean`.

Archimedean step: T1 wedgeAt_pi_div_two_eq_empty
-/

namespace QOU.Archimedean.HyperbolicVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open Real Set MeasureTheory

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

/-- **A half-angle of `π/2` gives the EMPTY wedge**, not a half-plane.

`Real.tan (π/2) = 0` by Lean's division-by-zero convention, so the wedge's
angular condition is `|⟨w,v_θ⟩| < 0`. -/
theorem wedgeAt_pi_div_two_eq_empty (R θ : ℝ) : wedgeAt R θ (π / 2) = ∅ := by
  ext w
  simp only [wedgeAt, Set.mem_setOf_eq, Set.mem_empty_iff_false, iff_false, not_and]
  intro _
  rw [Real.tan_pi_div_two, mul_zero]
  exact not_lt.mpr (abs_nonneg _)

end QOU.Archimedean.HyperbolicVolume
