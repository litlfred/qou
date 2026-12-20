import QOU.Transcendental.MassTheory.BlochRigidity.Derivative
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Complex.RealDeriv
import QOU.MassTheory.BlochRigidity.ComplexAlgebra
import QOU.Core.BlochRigidityAlgebra

/-!
# `Derivative`, step 2 of 13: `hasFDerivAt_comp_holo`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Derivative` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasFDerivAt_comp_holo
-/

set_option autoImplicit false

open Complex
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity


/-- Chain rule through a holomorphic map, real-valued outer function. -/
theorem hasFDerivAt_comp_holo {φ : ℂ → ℝ} {f : ℂ → ℂ} {f' y : ℂ}
    (hφ : DifferentiableAt ℝ φ (f y)) (hf : HasDerivAt f f' y) :
    HasFDerivAt (fun y => φ (f y))
      ((fderiv ℝ φ (f y)).comp
        ((ContinuousLinearMap.smulRight (1 : ℂ →L[ℂ] ℂ) f').restrictScalars ℝ)) y :=
  hφ.hasFDerivAt.comp y (hf.hasFDerivAt.restrictScalars ℝ)



end QOU.Archimedean.BlochRigidity
