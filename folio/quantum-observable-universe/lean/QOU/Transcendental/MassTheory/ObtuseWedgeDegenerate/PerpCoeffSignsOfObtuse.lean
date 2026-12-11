import QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate.AcuteOfObtuseThird

/-!
# `ObtuseWedgeDegenerate`, step 7 of 18: `perp_coeff_signs_of_obtuse`

Split from `QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseWedgeDegenerate.lean`.

Archimedean step: T3 perp_coeff_signs_of_obtuse
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **The obtuse sign pattern of `perp_sign_relation`'s coefficients: `+ + −`.**

The relation itself is unchanged (it needs only `α + β + γ = π`); when `γ` is
obtuse exactly one of its three coefficients is negative.  This is the precise
point at which the acute covering argument stops applying, and the precise
origin of the minus sign in Milnor's subdivision. -/
theorem perp_coeff_signs_of_obtuse {α β γ : ℝ} (hα0 : 0 < α) (hβ0 : 0 < β)
    (hγ : π / 2 < γ) (hsum : α + β + γ = π) :
    0 < Real.sin (2 * α) ∧ 0 < Real.sin (2 * β) ∧ Real.sin (2 * γ) < 0 := by
  obtain ⟨hα, hβ⟩ := acute_of_obtuse_third hα0 hβ0 hγ hsum
  refine ⟨?_, ?_, sin_two_mul_neg_of_obtuse hγ (by linarith)⟩
  · exact Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  · exact Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)

/-! ### The two surviving wedges are disjoint, by the ACUTE lemma unchanged

The point of the whole `π−γ` reformulation is that the obtuse configuration is
built from acute pieces, so the existing acute machinery applies with no new
geometry.  This is the first cash-out: `disjoint_wedgeAt_adjacent` demands
`0 < ψᵢ < π/2` of both wedges, and `acute_of_obtuse_third` supplies exactly
that for `α` and `β`.  The adjacency side condition
`θ₁ + ψ₁ = θ₂ − ψ₂` holds on the nose:

    (t + 2γ + α) + α  =  t + 2γ + 2α  =  (t + 2γ + 2α + β) − β
-/

end QOU.Archimedean.HyperbolicVolume
