import QOU.Transcendental.MassTheory.BlochRigidity.Holomorphic
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity.ContDiffOnOfFiveTerm
import QOU.Transcendental.MassTheory.BlochSuslinComplex
import QOU.Transcendental.MassTheory.BlochSuslinComplex.Figure8FromRigidity

/-!
# `Rigidity`, step 1 of 4: `omega_sub_mul`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Rigidity` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Rigidity.lean`.

Archimedean step: T1 omega_sub_mul
-/

open Complex
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)
namespace QOU.Archimedean.BlochRigidity
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

variable {φ D : ℂ → ℝ}

/-- `ω` is linear in the function, at a point where both are differentiable. -/
theorem omega_sub_mul {w : ℂ} (c : ℝ) (hφ : DifferentiableAt ℝ φ w)
    (hD : DifferentiableAt ℝ D w) :
    omega (fun v => φ v - c * D v) w = omega φ w - c * omega D w := by
  have h : fderiv ℝ (fun v => φ v - c * D v) w = fderiv ℝ φ w - c • fderiv ℝ D w := by
    rw [fderiv_fun_sub hφ (hD.const_mul c), fderiv_const_mul hD c]
  simp only [omega, h, ContinuousLinearMap.sub_apply, ContinuousLinearMap.smul_apply,
    smul_eq_mul]
  push_cast
  ring

end QOU.Archimedean.BlochRigidity
