import QOU.Transcendental.BringsSurface.Zeta5ResidueMonodromyReal.Zeta5PowFive
import QOU.Transcendental.BringsSurface.Zeta5ResidueMonodromyReal.GaussSum5Abs
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import QOU.BringsSurface.zeta5_residue_monodromy

/-!
# `Zeta5ResidueMonodromyReal`, step 8 of 9: `zeta5_residue_monodromy_phase`

Split from `QOU.Transcendental.BringsSurface.Zeta5ResidueMonodromyReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 zeta5_residue_monodromy_phase
-/

set_option autoImplicit false
namespace QOU.HyperellipticQuintic

-- Ref: [leitner2026] conj:h2s-angle-s3-braid-holonomy
theorem zeta5_residue_monodromy_phase [ctx : Zeta5MonodromyContext] :
    ctx.residue_eval = ctx.Phi * ctx.tr_M_beta ∧
    norm gauss_sum_5 = Real.sqrt 5 ∧
    Complex.arg ctx.residue_eval = ctx.DeltaTheta :=
  ⟨ctx.claim_monodromy_phase.1, gauss_sum_5_abs, ctx.claim_monodromy_phase.2⟩

end QOU.HyperellipticQuintic
