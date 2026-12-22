import QOU.Transcendental.Nuclear.FiveTwoCurveDeriv.ExistsHasDerivAtRoot
import QOU.Nuclear.FiveTwoDeformedSaddle
import QOU.Transcendental.MathlibExt.ImplicitScalar
import Mathlib.Analysis.Calculus.FDeriv.Pow

/-!
# `FiveTwoCurveDeriv`, step 3 of 3: `exists_hasDerivAt_root_nonvacuous`

Split from `QOU.Transcendental.Nuclear.FiveTwoCurveDeriv` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exists_hasDerivAt_root_nonvacuous
-/


namespace QOU.QBeta.FiveTwoDeformedSaddle

open _root_.MathlibExt


/-- **Non-vacuity.** `exists_hasDerivAt_root` is an existence theorem, and one
whose hypotheses nothing satisfies proves nothing. They are satisfiable:
`(x, y) = (0, 0)` lies on the curve, and `curveDy 0 0 = 1 ≠ 0`.

The concrete deformed-saddle instantiation is proved in `FiveTwoRootLabelling`
and `FiveTwoCollisionExact`: along the transport arc `[0, π]`, `curveDy` vanishes
solely at the unique closed-form collision point
`φ₀ = arccos ((3 − (5 + 4√2)√(8√2 − 11)) / 4)` (`16c⁴ − 48c³ + 28c² + 12c − 31 = 0`),
so the implicit function theorem applies everywhere on `[0, π] ∖ {φ₀}`. -/
theorem exists_hasDerivAt_root_nonvacuous :
    ∃ g : ℂ → ℂ, g 0 = 0 ∧ (∀ᶠ x in nhds (0 : ℂ), curve x (g x) = 0) ∧
      HasDerivAt g (-(curveDx 0 0) / curveDy 0 0) 0 :=
  exists_hasDerivAt_root (by simp [curve]) (by norm_num [curveDy])


end QOU.QBeta.FiveTwoDeformedSaddle
