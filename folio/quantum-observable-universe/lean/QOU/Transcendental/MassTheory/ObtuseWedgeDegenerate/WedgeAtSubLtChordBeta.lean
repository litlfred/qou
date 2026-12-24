import QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate.WedgeAtLtChordShiftPrime

/-!
# `ObtuseWedgeDegenerate`, step 12 of 18: `wedgeAt_sub_lt_chord_beta`

Split from `QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseWedgeDegenerate.lean`.

Archimedean step: T3 wedgeAt_sub_lt_chord_beta
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **The `W_β` companion of `wedgeAt_sub_lt_chord_alpha`.**
`t + 2γ + 2α + β = (t+γ+π) + α` because `γ = π − α − β`, so this is the mirror
shift at `δ = α`, with bound `R cos((α+β) − α) = R cos β` — exactly `W_β`'s
chord.  Together the two corollaries say `W_sub` lies under BOTH surviving
wedges' chords. -/
theorem wedgeAt_sub_lt_chord_beta {R t α β γ : ℝ}
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ : π / 2 < γ) (hsum : α + β + γ = π) :
    ∀ w ∈ wedgeAt R (t + γ + π) (π - γ),
      w.1 * Real.cos (t + 2 * γ + 2 * α + β)
        + w.2 * Real.sin (t + 2 * γ + 2 * α + β) < R * Real.cos β := by
  intro w hw
  have hdir : t + 2 * γ + 2 * α + β = (t + γ + π) + α := by linarith
  have h := wedgeAt_lt_chord_shift' (R := R) (θ := t + γ + π) (ψ := π - γ) (δ := α)
    (by linarith) (by linarith) hα0.le (by linarith) w hw
  rw [hdir]
  have hbound : π - γ - α = β := by linarith
  rwa [hbound] at h

/-! ### Coapical cone containment, via a general three-angle `perp` relation

The `RHS ⊆ T` direction needs the `γ`-chord, which cannot be proved directly
(`γ` obtuse puts `R cos γ < 0`, outside every chord helper's range) and must be
extracted from `w ∉ W_sub` instead.  That in turn needs `W_α`'s cone to sit
inside `W_sub`'s, i.e. `perp_t(w) < 0` for `w ∈ W_α` — while `wedgeAt_upper`
supplies only `perp_{t+2γ+2α}(w) < 0`, an angle `2β` away.

`perp_sign_relation` is the special case of the identity below at the triangle's
own three angles.  Stated generally, it closes the gap: any THREE perp
functionals on the plane satisfy one linear relation, and here two of the three
coefficients are positive with known signs on their functionals. -/

end QOU.Archimedean.HyperbolicVolume
