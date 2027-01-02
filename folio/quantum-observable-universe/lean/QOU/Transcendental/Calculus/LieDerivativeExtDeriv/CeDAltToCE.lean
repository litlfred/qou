import QOU.Transcendental.Calculus.LieDerivativeExtDeriv.ToCEApply

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `LieDerivativeExtDeriv`, step 5 of 9: `ceDAlt_toCE`

Split from `QOU.Transcendental.Calculus.LieDerivativeExtDeriv` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ceDAlt_toCE
-/

open scoped ContDiff

noncomputable section

namespace QOU.Transcendental.LieDerivativeExtDeriv

open QOU.LieDerivative

variable {𝕜 : Type*} [RCLike 𝕜]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]

variable {n : ℕ}

/-- **Bridge to Mathlib's exterior derivative.** On constant vector fields the
Chevalley–Eilenberg differential `ceDAlt` of `QOU.Core.LieDerivativeComplex` is Mathlib's
analytic `extDeriv`. -/
theorem ceDAlt_toCE (φ : E → E [⋀^Fin n]→L[𝕜] F) (hφ : ContDiff 𝕜 ∞ φ)
    (v : Fin (n + 1) → ConstVF E) (y : E) :
    ((ceDAlt (toCE φ hφ) v : Smooth 𝕜 E F) : E → F) y = extDeriv φ y v := by
  rw [ceDAlt_apply, ceD_eq, bracketPart_constVF, add_zero,
    extDeriv_apply ((hφ.differentiable (by simp)) y)]
  simp only [firstSum, Submodule.coe_sum, Finset.sum_apply, Submodule.coe_smul_of_tower,
    Pi.smul_apply, lie_smooth_apply]
  rfl

end QOU.Transcendental.LieDerivativeExtDeriv

end
