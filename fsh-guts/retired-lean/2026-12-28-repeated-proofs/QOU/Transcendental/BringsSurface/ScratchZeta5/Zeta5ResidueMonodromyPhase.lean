import QOU.Transcendental.BringsSurface.ScratchZeta5.GaussSum5Abs
import QOU.Transcendental.BringsSurface.ScratchZeta5
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex

/-!
# `ScratchZeta5`, step 8 of 8: `zeta5_residue_monodromy_phase`

Split from `QOU.Transcendental.BringsSurface.ScratchZeta5` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 zeta5_residue_monodromy_phase
-/


namespace QOU.HyperellipticQuintic.ScratchZeta5


theorem zeta5_residue_monodromy_phase [ctx : Zeta5MonodromyContext] :
  ctx.residue_eval = ctx.Phi * ctx.tr_M_beta ∧
  norm gauss_sum_5 = Real.sqrt 5 ∧
  Complex.arg ctx.residue_eval = ctx.DeltaTheta :=
  ⟨ctx.claim_monodromy_phase.1, gauss_sum_5_abs, ctx.claim_monodromy_phase.2⟩

#print axioms gauss_sum_5_abs
#print axioms zeta5_residue_monodromy_phase


end QOU.HyperellipticQuintic.ScratchZeta5
