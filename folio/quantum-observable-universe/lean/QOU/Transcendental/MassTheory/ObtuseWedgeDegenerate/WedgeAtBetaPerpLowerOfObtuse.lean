import QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate.WedgeAtAlphaPerpUpperOfObtuse

/-!
# `ObtuseWedgeDegenerate`, step 15 of 18: `wedgeAt_beta_perp_lower_of_obtuse`

Split from `QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseWedgeDegenerate.lean`.

Archimedean step: T3 wedgeAt_beta_perp_lower_of_obtuse
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **`W_β` lies inside `W_sub`'s cone** — here it is the LOWER-edge half that
needs work, the mirror of the `W_α` case.

`W_β = wedgeAt R (t+2γ+2α+β) β` has upper edge at `t+2γ+2α+2β = t+2π`, which is
already `W_sub`'s upper edge, so that half is free.  Its lower edge is at
`t+2γ+2α`, an angle `2α` short of `W_sub`'s lower edge `t+2γ`.  The SAME
three-angle relation supplies the gap, rearranged:

    sin(2β)·perp_{t+2γ} = sin(2α+2β)·perp_{t+2γ+2α} − sin(2α)·perp_{t+2π},

now (positive)·(positive) − (positive)·(negative) > 0. -/
theorem wedgeAt_beta_perp_lower_of_obtuse {R t α β γ : ℝ}
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ : π / 2 < γ) (hsum : α + β + γ = π) :
    ∀ w ∈ wedgeAt R (t + 2 * γ + 2 * α + β) β,
      0 < -(w.1 * Real.sin (t + 2 * γ)) + w.2 * Real.cos (t + 2 * γ) := by
  intro w hw
  obtain ⟨hα, hβ⟩ := acute_of_obtuse_third hα0 hβ0 hγ hsum
  have hπ : 0 < π := Real.pi_pos
  have hs2α : 0 < Real.sin (2 * α) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hs2β : 0 < Real.sin (2 * β) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hs2αβ : 0 < Real.sin (2 * α + 2 * β) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hlo : 0 < -(w.1 * Real.sin (t + 2 * γ + 2 * α))
      + w.2 * Real.cos (t + 2 * γ + 2 * α) := by
    have h := wedgeAt_lower hβ0 hβ w hw
    rwa [show t + 2 * γ + 2 * α + β - β = t + 2 * γ + 2 * α by ring] at h
  have hup : -(w.1 * Real.sin (t + 2 * π)) + w.2 * Real.cos (t + 2 * π) < 0 := by
    have h := wedgeAt_upper hβ0 hβ w hw
    rwa [show t + 2 * γ + 2 * α + β + β = t + 2 * π by linarith] at h
  have hrel := perp_three_angle_relation (t + 2 * γ + 2 * α) (2 * α) (2 * β) w
  rw [show t + 2 * γ + 2 * α - 2 * α = t + 2 * γ by ring,
    show t + 2 * γ + 2 * α + 2 * β = t + 2 * π by linarith] at hrel
  nlinarith [mul_pos hs2αβ hlo, mul_pos hs2α (neg_pos.mpr hup)]

/-! ### The `γ`-chord, extracted from `w ∉ W_sub`

The triangle's third chord cannot be proved for a point of `W_α` or `W_β`
directly: `γ` obtuse puts `R cos γ < 0`, outside every chord helper's range, and
in fact `W_α ⊄ chordHalfplane R (t+γ) γ` — points of `W_α` near the circumcentre
have `⟨w,u_{t+γ}⟩ ≈ 0`, which is not `< R cos γ < 0`.  Those points are exactly
the ones the subtraction removes.

The key observation is that `W_sub`'s chord condition is the **strict
complement** of the triangle's `γ`-chord.  Since `θ_s = t+γ+π` and
`ψ_s = π−γ`, that condition reads `−⟨w,u_{t+γ}⟩ < −R cos γ`, i.e.
`⟨w,u_{t+γ}⟩ > R cos γ`.  So a point already inside `W_sub`'s CONE fails to be
in `W_sub` exactly when the `γ`-chord holds — with `≤` rather than `<`, the
equality case being the chord line itself, which is null. -/

end QOU.Archimedean.HyperbolicVolume
