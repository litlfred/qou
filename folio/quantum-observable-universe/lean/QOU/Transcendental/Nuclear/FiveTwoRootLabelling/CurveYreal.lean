import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.ImMulYpairFstNeg

/-!
# `FiveTwoRootLabelling`, step 35 of 37: `curve_Yreal`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T1 curve_Yreal
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

/-! ### 5c. The branches solve the CURVE, not merely `unitCubic`

Everything downstream — `vSide_of_root`, `hasDerivAt_envelopeS` — is stated for
`curve x y = 0`. On `|x| = 1` that is `x · unitCubic (Re x) y`
(`curve_eq_unitCubic`), so each conversion is one rewrite. It still has to be
made: a labelling that solves the real cubic but not the curve would satisfy
every statement in §1–5b and none downstream, and would typecheck the whole way. -/

/-- **`Y₁` is a root of the curve.** -/
theorem curve_Yreal {x : ℂ} (hx : x.re ^ 2 + x.im ^ 2 = 1) {φ : ℝ}
    (hre : x.re = Real.cos φ) : curve x (Yreal φ) = 0 := by
  unfold curve
  rw [curve_eq_unitCubic hx (Yreal φ), hre]
  unfold Yreal
  rw [(Ypair_vieta φ).2.2, mul_zero]

end QOU.QBeta.FiveTwoDeformedSaddle
