import QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate.WedgeAtLtChordShift

/-!
# `ObtuseWedgeDegenerate`, step 10 of 18: `wedgeAt_sub_lt_chord_alpha`

Split from `QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseWedgeDegenerate.lean`.

Archimedean step: T3 wedgeAt_sub_lt_chord_alpha
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **The instance the obtuse decomposition needs**, and the reason
`wedgeAt_lt_chord_shift` was written: the subtracted wedge `W_sub` sits under
`W_α`'s chord.

`W_sub = wedgeAt R (t+γ+π) (π−γ)` has half-angle `π−γ = α+β`, and
`t + 2γ + α = (t+γ+π) − β` because `γ = π − α − β`.  So this is the shift
lemma at `δ = β`, whose bound `R cos((α+β) − β) = R cos α` is exactly `W_α`'s
chord.  Both hypotheses come free: `α+β < π/2` because `γ` is obtuse, and
`0 ≤ β ≤ α+β` because `α > 0`. -/
theorem wedgeAt_sub_lt_chord_alpha {R t α β γ : ℝ}
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ : π / 2 < γ) (hsum : α + β + γ = π) :
    ∀ w ∈ wedgeAt R (t + γ + π) (π - γ),
      w.1 * Real.cos (t + 2 * γ + α) + w.2 * Real.sin (t + 2 * γ + α)
        < R * Real.cos α := by
  intro w hw
  have hdir : t + 2 * γ + α = (t + γ + π) - β := by linarith
  have hhalf : π - γ = α + β := by linarith
  have h := wedgeAt_lt_chord_shift (R := R) (θ := t + γ + π) (ψ := π - γ) (δ := β)
    (by linarith) (by linarith) hβ0.le (by linarith) w hw
  rw [hdir]
  have hbound : π - γ - β = α := by linarith
  rwa [hbound] at h

end QOU.Archimedean.HyperbolicVolume
