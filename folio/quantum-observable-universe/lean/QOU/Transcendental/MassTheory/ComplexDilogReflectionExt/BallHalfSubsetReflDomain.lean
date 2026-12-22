import QOU.Transcendental.MassTheory.ComplexDilogReflectionExt.IsOpenReflDomain
import QOU.Transcendental.QCalculus.ComplexDilogBridge
import QOU.Transcendental.QCalculus.ComplexDilogarithmUnique
import QOU.Transcendental.QCalculus.ComplexDilogarithmUnique.EqOnOfAnalyticOnNhdOfEventuallyEq
import QOU.Transcendental.QCalculus.ComplexRogersDilog.BranchIm

/-!
# `ComplexDilogReflectionExt`, step 3 of 5: `ball_half_subset_reflDomain`

Split from `QOU.Transcendental.MassTheory.ComplexDilogReflectionExt` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ball_half_subset_reflDomain
-/

set_option autoImplicit false

namespace QOU.Archimedean

open _root_.ConstantOffOnePoint _root_.DilogReflection
open Complex QOU.MathlibExt Set

theorem ball_half_subset_reflDomain :
    Metric.ball (1 / 2 : ℂ) (1 / 2) ⊆ reflDomain := by
  intro z hz
  rw [reflDomain_eq]
  exact ⟨mem_slitPlane_of_mem_ball_half hz,
    mem_slitPlane_of_mem_ball_half (one_sub_mem_ball_half hz)⟩


end QOU.Archimedean
