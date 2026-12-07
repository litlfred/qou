import QOU.Transcendental.MassTheory.OrthoschemeLambdaSum.DisjointWedgeAtAdjacent

/-!
# `OrthoschemeLambdaSum`, step 5 of 7: `disjoint_wedgeAt_wrap`

Split from `QOU.Transcendental.MassTheory.OrthoschemeLambdaSum` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeLambdaSum.lean`.

Archimedean step: T3 disjoint_wedgeAt_wrap
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- The wrap-around case: `W₂`'s upper edge is `W₁`'s lower edge, one turn on.
`2π`-periodicity of `sin`/`cos` is the only place periodicity is used. -/
theorem disjoint_wedgeAt_wrap {R θ₁ ψ₁ θ₂ ψ₂ : ℝ}
    (hψ₁0 : 0 < ψ₁) (hψ₁ : ψ₁ < π / 2) (hψ₂0 : 0 < ψ₂) (hψ₂ : ψ₂ < π / 2)
    (hwrap : θ₂ + ψ₂ = θ₁ - ψ₁ + 2 * π) :
    Disjoint (wedgeAt R θ₁ ψ₁) (wedgeAt R θ₂ ψ₂) := by
  rw [Set.disjoint_left]
  intro w hw₁ hw₂
  have h₁ := wedgeAt_lower hψ₁0 hψ₁ w hw₁
  have h₂ := wedgeAt_upper hψ₂0 hψ₂ w hw₂
  rw [hwrap, Real.sin_add_two_pi, Real.cos_add_two_pi] at h₂
  linarith

/-! ### 3. Three disjoint wedges carry the Λ-sum -/

end QOU.Archimedean.HyperbolicVolume
