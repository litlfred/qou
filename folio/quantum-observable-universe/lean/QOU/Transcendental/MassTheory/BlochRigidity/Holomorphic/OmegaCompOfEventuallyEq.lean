import QOU.Transcendental.MassTheory.BlochRigidity.Derivative
import QOU.Transcendental.MassTheory.BlochRigidity.Derivative.GammaNormSqEqMulIm
import QOU.Transcendental.MassTheory.BlochRigidity.Growth
import QOU.Transcendental.MassTheory.BlochRigidity.Vanishing
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# `Holomorphic`, step 1 of 10: `omega_comp_of_eventuallyEq`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Holomorphic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Holomorphic.lean`.

Archimedean step: T3 omega_comp_of_eventuallyEq
-/

open Complex
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)
namespace QOU.Archimedean.BlochRigidity

/-- Differentiating `φ ∘ f = c • φ` (near `z`, `f` holomorphic) gives `ω(f z)·f' = c·ω(z)`. -/
theorem omega_comp_of_eventuallyEq {φ : ℂ → ℝ} {f : ℂ → ℂ} {f' z : ℂ} {c : ℝ}
    (hφf : DifferentiableAt ℝ φ (f z)) (hφz : DifferentiableAt ℝ φ z) (hf : HasDerivAt f f' z)
    (hev : (fun w => φ (f w)) =ᶠ[nhds z] fun w => c * φ w) :
    omega φ (f z) * f' = c * omega φ z := by
  have h1 := hasFDerivAt_comp_holo hφf hf
  have h2 := (hφz.hasFDerivAt.const_mul c).congr_of_eventuallyEq hev
  have h0 := h1.unique h2
  have key : ∀ v : ℂ, ((omega φ (f z) * f' - c * omega φ z) * v).re = 0 := by
    intro v
    have := congrArg (fun L => L v) h0
    simp only [ContinuousLinearMap.comp_apply, ContinuousLinearMap.coe_restrictScalars',
      ContinuousLinearMap.smulRight_apply, ContinuousLinearMap.one_apply, smul_eq_mul,
      ContinuousLinearMap.smul_apply, fderiv_eq_re] at this
    have e : (omega φ (f z) * f' - c * omega φ z) * v
        = omega φ (f z) * (v * f') - (c : ℂ) * (omega φ z * v) := by ring
    rw [e, sub_re, this, re_ofReal_mul, sub_self]
  apply sub_eq_zero.1
  apply Complex.ext
  · simpa using key 1
  · have := key I
    simp at this ⊢
    linarith

variable {φ : ℂ → ℝ}

end QOU.Archimedean.BlochRigidity
