import QOU.Transcendental.BraidKnotOctonion.KummerRadial.ArgOneSubEq
import QOU.Transcendental.BraidKnotOctonion.KummerRadial
import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf
import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf.KummerUnitCircle
import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines
import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines.LogSinSubLogSin
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity

/-!
# `KummerRadial`, step 12 of 14: `eq_of_hasDerivAt_zero_Ioi`

Split from `QOU.Transcendental.BraidKnotOctonion.KummerRadial` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 eq_of_hasDerivAt_zero_Ioi
-/


namespace QOU.Knot.KummerRadial

open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Knot.IdealTet
variable {φ r : ℝ}


/-- Constancy from a vanishing derivative on `Ioi`. -/
theorem eq_of_hasDerivAt_zero_Ioi {f : ℝ → ℝ} {a : ℝ}
    (hf : ∀ x ∈ Set.Ioi a, HasDerivAt f 0 x) {x y : ℝ}
    (hx : x ∈ Set.Ioi a) (hy : y ∈ Set.Ioi a) : f x = f y := by
  refine (convex_Ioi a).is_const_of_fderivWithin_eq_zero
    (fun z hz => ((hf z hz).differentiableAt).differentiableWithinAt) ?_ hx hy
  intro z hz
  have hF : HasFDerivAt f (ContinuousLinearMap.smulRight (1 : ℝ →L[ℝ] ℝ) (0 : ℝ)) z :=
    hf z hz
  rw [fderivWithin_of_isOpen isOpen_Ioi hz, hF.fderiv]
  ext
  simp


end QOU.Knot.KummerRadial
