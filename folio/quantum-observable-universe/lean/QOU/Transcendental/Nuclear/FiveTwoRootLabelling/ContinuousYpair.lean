import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.ContinuousPairDisc

/-!
# `FiveTwoRootLabelling`, step 17 of 37: `continuous_Ypair`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T1 continuous_Ypair
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

/-- The colliding pair, as a function of `φ`. -/
noncomputable def Ypair (φ : ℝ) : ℂ × ℂ := otherRoots (pairBeta φ) (pairGamma φ)

/-- **The pair is continuous on the whole arc, collision included.**

`continuous_otherRoots` is continuous *through* the branch collision — at
`β² = 4γ` both of its branches give `(−β/2, −β/2)` — and the coefficients are
continuous because `realRootPath` is. So `envelopeS`'s continuity hypothesis on
`Icc 0 π` is available with no exceptional point; only the *derivative* needs one,
and `envelopeS_total` is built to tolerate exactly that asymmetry. -/
theorem continuous_Ypair : Continuous Ypair := by
  have ht : Continuous realRootPath := continuous_realRootPath
  have hcos : Continuous fun φ : ℝ => 2 * Real.cos φ :=
    continuous_const.mul Real.continuous_cos
  have h1 : Continuous fun φ : ℝ => realRootPath φ - 2 * Real.cos φ := ht.sub hcos
  have h2 : Continuous fun φ : ℝ =>
      realRootPath φ ^ 2 - 2 * Real.cos φ * realRootPath φ + 2 * Real.cos φ + 1 :=
    (((ht.pow 2).sub (hcos.mul ht)).add hcos).add continuous_const
  exact continuous_otherRoots.comp (h1.prodMk h2)

end QOU.QBeta.FiveTwoDeformedSaddle
