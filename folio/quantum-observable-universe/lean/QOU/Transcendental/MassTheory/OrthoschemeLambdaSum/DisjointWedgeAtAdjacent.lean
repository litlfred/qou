import QOU.Transcendental.MassTheory.OrthoschemeLambdaSum.WedgeAtLower

/-!
# `OrthoschemeLambdaSum`, step 4 of 7: `disjoint_wedgeAt_adjacent`

Split from `QOU.Transcendental.MassTheory.OrthoschemeLambdaSum` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeLambdaSum.lean`.

Archimedean step: T3 disjoint_wedgeAt_adjacent
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- **Two wedges sharing an edge direction are disjoint.**

`W₁`'s upper edge and `W₂`'s lower edge are the same line through the origin;
`W₁` is strictly on one side of it and `W₂` strictly on the other.  No angular
arithmetic: the hypothesis `θ₁ + ψ₁ = θ₂ - ψ₂` is an equation between reals. -/
theorem disjoint_wedgeAt_adjacent {R θ₁ ψ₁ θ₂ ψ₂ : ℝ}
    (hψ₁0 : 0 < ψ₁) (hψ₁ : ψ₁ < π / 2) (hψ₂0 : 0 < ψ₂) (hψ₂ : ψ₂ < π / 2)
    (hadj : θ₁ + ψ₁ = θ₂ - ψ₂) :
    Disjoint (wedgeAt R θ₁ ψ₁) (wedgeAt R θ₂ ψ₂) := by
  rw [Set.disjoint_left]
  intro w hw₁ hw₂
  have h₁ := wedgeAt_upper hψ₁0 hψ₁ w hw₁
  have h₂ := wedgeAt_lower hψ₂0 hψ₂ w hw₂
  rw [← hadj] at h₂
  linarith

end QOU.Archimedean.HyperbolicVolume
