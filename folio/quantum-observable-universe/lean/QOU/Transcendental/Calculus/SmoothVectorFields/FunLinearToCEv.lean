import QOU.Transcendental.Calculus.SmoothVectorFields.ToCEvApply

/-!
# `SmoothVectorFields`, step 7 of 14: `funLinear_toCEv`

Split from `QOU.Transcendental.Calculus.SmoothVectorFields` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 funLinear_toCEv
-/

open scoped ContDiff
noncomputable section
namespace QOU.Transcendental.SmoothVectorFields
open VectorField QOU.LieDerivative
variable {𝕜 : Type*} [RCLike 𝕜] {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {n : ℕ}

/-- Cochains coming from forms are function-linear (tensors). -/
lemma funLinear_toCEv (φ : E → E [⋀^Fin n]→L[𝕜] 𝕜) (hφ : ContDiff 𝕜 ∞ φ) :
    FunLinear (toCEv φ hφ) := fun v i f X => SFun.ext fun y => by
  change φ y _ = f y * φ y _
  rw [eval_update, eval_update, SVF.smul_apply, (φ y).map_update_smul, smul_eq_mul]
end QOU.Transcendental.SmoothVectorFields
end
