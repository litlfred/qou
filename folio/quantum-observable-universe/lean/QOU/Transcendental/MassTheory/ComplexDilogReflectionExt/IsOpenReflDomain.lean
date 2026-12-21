import QOU.Transcendental.MassTheory.ComplexDilogReflectionExt
import QOU.Transcendental.QCalculus.ComplexDilogBridge
import QOU.Transcendental.QCalculus.ComplexDilogarithmUnique
import QOU.Transcendental.QCalculus.ComplexDilogarithmUnique.EqOnOfAnalyticOnNhdOfEventuallyEq
import QOU.Transcendental.QCalculus.ComplexRogersDilog.BranchIm

/-!
# `ComplexDilogReflectionExt`, step 2 of 5: `isOpen_reflDomain`

Split from `QOU.Transcendental.MassTheory.ComplexDilogReflectionExt` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 isOpen_reflDomain
-/

set_option autoImplicit false

namespace QOU.Archimedean

open _root_.ConstantOffOnePoint _root_.DilogReflection
open Complex QOU.MathlibExt Set

theorem isOpen_reflDomain : IsOpen reflDomain := by
  rw [reflDomain_eq]
  exact isOpen_slitPlane.inter
    (isOpen_slitPlane.preimage (continuous_const.sub continuous_id))


end QOU.Archimedean
