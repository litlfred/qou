import QOU.Transcendental.MassTheory.ComplexDilogReflectionExt.BallHalfSubsetReflDomain
import QOU.Transcendental.QCalculus.ComplexDilogBridge
import QOU.Transcendental.QCalculus.ComplexDilogarithmUnique
import QOU.Transcendental.QCalculus.ComplexDilogarithmUnique.EqOnOfAnalyticOnNhdOfEventuallyEq
import QOU.Transcendental.QCalculus.ComplexRogersDilog.BranchIm

/-!
# `ComplexDilogReflectionExt`, step 4 of 5: `analyticOnNhd_reflCombo`

Split from `QOU.Transcendental.MassTheory.ComplexDilogReflectionExt` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 analyticOnNhd_reflCombo
-/

set_option autoImplicit false

namespace QOU.Archimedean

open _root_.ConstantOffOnePoint _root_.DilogReflection
open Complex QOU.MathlibExt Set

/-- Left-hand side plus the `log` product: analytic on `reflDomain`. -/
theorem analyticOnNhd_reflCombo :
    AnalyticOnNhd ℂ
      (fun z => cLiTwoExt z + cLiTwoExt (1 - z) + Complex.log z * Complex.log (1 - z))
      reflDomain := fun z hz =>
  ((analyticOnNhd_cLiTwoExt z (mem_notCut_of_mem_reflDomain hz)).add
      ((analyticOnNhd_cLiTwoExt (1 - z) (one_sub_mem_notCut_of_mem_reflDomain hz)).comp
        (analyticAt_const.sub analyticAt_id))).add
    ((analyticAt_clog (mem_slitPlane_of_mem_reflDomain hz)).mul
      (AnalyticAt.clog (analyticAt_const.sub analyticAt_id)
        (one_sub_mem_slitPlane_of_mem_reflDomain hz)))


end QOU.Archimedean
