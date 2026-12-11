import QOU.Transcendental.Nuclear.FiveTwoRootStructure
import QOU.Transcendental.MathlibExt.ImplicitScalar
import QOU.Nuclear.FiveTwoRealRoot
import QOU.Core.FiveTwoRootVieta
import QOU.Nuclear.FiveTwoPairConj
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# `FiveTwoRootLabelling`, step 1 of 37: `hasDerivAt_unitCubic`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T3 hasDerivAt_unitCubic
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

open Set Filter Topology _root_.MathlibExt

/-! ### 1. The `t`-derivative of the unit cubic

`realRoot`, its selector lemmas and the algebraic proof of `strictMono_unitCubic` are in
`QOU.Nuclear.FiveTwoRealRoot`; the Vieta algebra of §5a' is in `QOU.Core.FiveTwoRootVieta`. -/

/-- `d/dt unitCubic c t = 3t² − 4ct + (2c+1)`. -/
theorem hasDerivAt_unitCubic (c t : ℝ) :
    HasDerivAt (unitCubic c) (3 * t ^ 2 - 4 * c * t + 2 * c + 1) t := by
  have h1 : HasDerivAt (fun t : ℝ => t ^ 3) (3 * t ^ 2) t := by
    simpa using hasDerivAt_pow 3 t
  have h2 : HasDerivAt (fun t : ℝ => 2 * c * t ^ 2) (2 * c * (2 * t)) t := by
    simpa using (hasDerivAt_pow 2 t).const_mul (2 * c)
  have h3 : HasDerivAt (fun t : ℝ => (2 * c + 1) * t) (2 * c + 1) t := by
    simpa using (hasDerivAt_id t).const_mul (2 * c + 1)
  have h := ((h1.sub h2).add h3).sub_const 1
  unfold unitCubic
  convert h using 1
  ring

end QOU.QBeta.FiveTwoDeformedSaddle
