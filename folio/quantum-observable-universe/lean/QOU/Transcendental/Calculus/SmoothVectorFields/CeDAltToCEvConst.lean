import QOU.Transcendental.Calculus.SmoothVectorFields.ContDiffExtDeriv

/-!
# `SmoothVectorFields`, step 9 of 14: `ceDAlt_toCEv_const`

Split from `QOU.Transcendental.Calculus.SmoothVectorFields` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 ceDAlt_toCEv_const
-/

open scoped ContDiff
noncomputable section
namespace QOU.Transcendental.SmoothVectorFields
open VectorField QOU.LieDerivative
variable {𝕜 : Type*} [RCLike 𝕜] {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {n : ℕ}

/-- On constant fields the Koszul differential is `extDeriv`. -/
lemma ceDAlt_toCEv_const (φ : E → E [⋀^Fin n]→L[𝕜] 𝕜) (hφ : ContDiff 𝕜 ∞ φ)
    (c : Fin (n + 1) → E) (y : E) :
    ceDAlt (toCEv φ hφ) (fun i => SVF.const (c i)) y = extDeriv φ y c := by
  rw [ceDAlt_apply, ceD_eq, bracketPart_eq_zero _ _ fun i j => SVF.lie_const _ _, add_zero,
    extDeriv_apply ((hφ.differentiable (by simp)) y)]
  rw [show firstSum (toCEv φ hφ) (fun i => SVF.const (c i)) y =
    SFun.evalHom y (firstSum (toCEv φ hφ) (fun i => SVF.const (c i))) from rfl]
  simp only [firstSum, map_sum, map_zsmul]
  rfl
end QOU.Transcendental.SmoothVectorFields
end
