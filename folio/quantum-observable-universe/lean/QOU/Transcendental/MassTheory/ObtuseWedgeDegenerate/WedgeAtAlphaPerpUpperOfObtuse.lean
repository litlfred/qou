import QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate.PerpThreeAngleRelation

/-!
# `ObtuseWedgeDegenerate`, step 14 of 18: `wedgeAt_alpha_perp_upper_of_obtuse`

Split from `QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseWedgeDegenerate.lean`.

Archimedean step: T3 wedgeAt_alpha_perp_upper_of_obtuse
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **`W_α` lies inside `W_sub`'s cone** — the upper-edge half, which is the
part `wedgeAt_upper` cannot reach.

For `w ∈ wedgeAt R (t+2γ+α) α` the wedge's own edges give
`perp_{t+2γ} > 0` (lower) and `perp_{t+2γ+2α} < 0` (upper).  `W_sub`'s upper
edge sits at `t + 2π`, a further `2β` on.  The three-angle relation at
`φ = t+2γ+2α`, `p = 2α`, `q = 2β` reads

    sin(2α)·perp_{t+2π} = sin(2α+2β)·perp_{t+2γ+2α} − sin(2β)·perp_{t+2γ},

whose right side is (positive)·(negative) − (positive)·(positive) < 0.  All
three sines are positive because `α`, `β` and `α+β` are acute — which is exactly
what `γ` obtuse buys. -/
theorem wedgeAt_alpha_perp_upper_of_obtuse {R t α β γ : ℝ}
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ : π / 2 < γ) (hsum : α + β + γ = π) :
    ∀ w ∈ wedgeAt R (t + 2 * γ + α) α,
      -(w.1 * Real.sin (t + 2 * π)) + w.2 * Real.cos (t + 2 * π) < 0 := by
  intro w hw
  obtain ⟨hα, hβ⟩ := acute_of_obtuse_third hα0 hβ0 hγ hsum
  have hπ : 0 < π := Real.pi_pos
  have hs2α : 0 < Real.sin (2 * α) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hs2β : 0 < Real.sin (2 * β) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hs2αβ : 0 < Real.sin (2 * α + 2 * β) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  -- the wedge's own two edges
  have hlo : 0 < -(w.1 * Real.sin (t + 2 * γ)) + w.2 * Real.cos (t + 2 * γ) := by
    have h := wedgeAt_lower hα0 hα w hw
    rwa [show t + 2 * γ + α - α = t + 2 * γ by ring] at h
  have hup : -(w.1 * Real.sin (t + 2 * γ + 2 * α))
      + w.2 * Real.cos (t + 2 * γ + 2 * α) < 0 := by
    have h := wedgeAt_upper hα0 hα w hw
    rwa [show t + 2 * γ + α + α = t + 2 * γ + 2 * α by ring] at h
  -- the relation at φ = t+2γ+2α, p = 2α, q = 2β
  have hrel := perp_three_angle_relation (t + 2 * γ + 2 * α) (2 * α) (2 * β) w
  rw [show t + 2 * γ + 2 * α - 2 * α = t + 2 * γ by ring,
    show t + 2 * γ + 2 * α + 2 * β = t + 2 * π by linarith] at hrel
  nlinarith [mul_pos hs2αβ (neg_pos.mpr hup), mul_pos hs2β hlo]

end QOU.Archimedean.HyperbolicVolume
