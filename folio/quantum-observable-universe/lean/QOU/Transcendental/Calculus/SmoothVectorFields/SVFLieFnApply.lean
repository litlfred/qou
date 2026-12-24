import QOU.Transcendental.Calculus.SmoothVectorFields

/-!
# `SmoothVectorFields`, step 3 of 14: `SVF.lie_fn_apply`

Split from `QOU.Transcendental.Calculus.SmoothVectorFields` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 SVF.lie_fn_apply
-/

open scoped ContDiff
noncomputable section
namespace QOU.Transcendental.SmoothVectorFields
open VectorField QOU.LieDerivative
variable {𝕜 : Type*} [RCLike 𝕜] {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]

@[simp] lemma SVF.lie_fn_apply (X : SVF 𝕜 E) (f : SFun 𝕜 E) (y : E) :
    ((⁅X, f⁆ : SFun 𝕜 E) : E → 𝕜) y = fderiv 𝕜 (f : E → 𝕜) y (X y) := rfl
end QOU.Transcendental.SmoothVectorFields
end
