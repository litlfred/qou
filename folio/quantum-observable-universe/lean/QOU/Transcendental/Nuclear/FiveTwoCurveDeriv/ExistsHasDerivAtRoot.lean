import QOU.Transcendental.Nuclear.FiveTwoCurveDeriv
import QOU.Nuclear.FiveTwoDeformedSaddle
import QOU.Transcendental.MathlibExt.ImplicitScalar
import Mathlib.Analysis.Calculus.FDeriv.Pow

/-!
# `FiveTwoCurveDeriv`, step 2 of 3: `exists_hasDerivAt_root`

Split from `QOU.Transcendental.Nuclear.FiveTwoCurveDeriv` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exists_hasDerivAt_root
-/


namespace QOU.QBeta.FiveTwoDeformedSaddle

open _root_.MathlibExt


/-- **Off the discriminant locus, a root of the GGM curve is locally a
differentiable function of `x`.**

This is `exists_hasDerivAt_implicit` specialised to the curve. The hypothesis
`curveDy x₀ y₀ ≠ 0` is "`y₀` is a simple root"; it is exactly what fails at the
branch point on the transport arc. -/
theorem exists_hasDerivAt_root {x₀ y₀ : ℂ} (hc : curve x₀ y₀ = 0)
    (hdy : curveDy x₀ y₀ ≠ 0) :
    ∃ g : ℂ → ℂ, g x₀ = y₀ ∧ (∀ᶠ x in nhds x₀, curve x (g x) = 0) ∧
      HasDerivAt g (-(curveDx x₀ y₀) / curveDy x₀ y₀) x₀ := by
  set F' : (ℂ × ℂ) →L[ℂ] ℂ :=
    curveDx x₀ y₀ • ContinuousLinearMap.fst ℂ ℂ ℂ
      + curveDy x₀ y₀ • ContinuousLinearMap.snd ℂ ℂ ℂ with hF'
  have hf : HasStrictFDerivAt (fun q : ℂ × ℂ => curve q.1 q.2) F' (x₀, y₀) :=
    hasStrictFDerivAt_curve x₀ y₀
  have hA : F' (1, 0) = curveDx x₀ y₀ := by simp [hF']
  have hB : F' (0, 1) = curveDy x₀ y₀ := by simp [hF']
  obtain ⟨g, hg0, hgeq, hgd⟩ :=
    exists_hasDerivAt_implicit hf (by simpa using hc) (by rw [hB]; exact hdy)
  exact ⟨g, hg0, hgeq, by rwa [hA, hB] at hgd⟩


end QOU.QBeta.FiveTwoDeformedSaddle
