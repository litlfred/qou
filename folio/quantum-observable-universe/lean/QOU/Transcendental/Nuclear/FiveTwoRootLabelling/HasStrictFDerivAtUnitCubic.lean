import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.HasDerivAtUnitCubic

/-!
# `FiveTwoRootLabelling`, step 2 of 37: `hasStrictFDerivAt_unitCubic`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T1 hasStrictFDerivAt_unitCubic
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

/-! ### 2. `unitCubic` as a function of the pair -/

/-- The strict derivative of `(c,t) ↦ unitCubic c t`, with partials
`∂/∂c = −2t² + 2t` and `∂/∂t = 3t² − 4ct + 2c + 1`. -/
theorem hasStrictFDerivAt_unitCubic (c₀ t₀ : ℝ) :
    HasStrictFDerivAt (fun q : ℝ × ℝ => unitCubic q.1 q.2)
      ((-2 * t₀ ^ 2 + 2 * t₀) • ContinuousLinearMap.fst ℝ ℝ ℝ
        + (3 * t₀ ^ 2 - 4 * c₀ * t₀ + 2 * c₀ + 1) • ContinuousLinearMap.snd ℝ ℝ ℝ)
      (c₀, t₀) := by
  have hc : HasStrictFDerivAt (fun q : ℝ × ℝ => q.1)
      (ContinuousLinearMap.fst ℝ ℝ ℝ) (c₀, t₀) := hasStrictFDerivAt_fst
  have ht : HasStrictFDerivAt (fun q : ℝ × ℝ => q.2)
      (ContinuousLinearMap.snd ℝ ℝ ℝ) (c₀, t₀) := hasStrictFDerivAt_snd
  -- `unitCubic c t = ((t³ − (2c)·t²) + (2c+1)·t) − 1`, matching the definition's parse
  have h := (((ht.pow 3).sub ((hc.const_mul (2 : ℝ)).mul (ht.pow 2))).add
      (((hc.const_mul (2 : ℝ)).add_const 1).mul ht)).sub_const 1
  simp only [unitCubic]
  convert h using 1
  refine ContinuousLinearMap.ext fun v => ?_
  simp
  ring

end QOU.QBeta.FiveTwoDeformedSaddle
