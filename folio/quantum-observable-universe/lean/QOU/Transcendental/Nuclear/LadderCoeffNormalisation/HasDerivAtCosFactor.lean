import QOU.Transcendental.Nuclear.LadderCoeffNormalisation

/-!
# `LadderCoeffNormalisation`, step 2 of 8: `hasDerivAt_cosFactor'`

Split from `QOU.Transcendental.Nuclear.LadderCoeffNormalisation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_cosFactor'
-/

set_option autoImplicit false

namespace QOU.QBeta

open Real

/-- `d/dx sin(A − x/2)/2 = −cos(A − x/2)/4`. The two halvings compose to the
quarter, which is where the eventual `1/8` comes from. -/
theorem hasDerivAt_cosFactor' (A x : ℝ) :
    HasDerivAt (fun t : ℝ => Real.sin (A - t / 2) / 2)
      (-(Real.cos (A - x / 2)) / 4) x := by
  have hin : HasDerivAt (fun t : ℝ => A - t / 2) (-(1 / 2)) x := by
    simpa using ((hasDerivAt_id x).div_const 2).const_sub A
  have h := ((Real.hasDerivAt_sin (A - x / 2)).comp x hin).div_const 2
  convert h using 1
  (try (funext y; first | rfl | (simp only [Function.comp_def, Pi.div_apply, Pi.sub_apply, Pi.add_apply, Pi.mul_apply, Pi.neg_apply, id]; done) | (simp [Function.comp_def]; done) | (simp [Function.comp_def]; ring)))
  ring

end QOU.QBeta
