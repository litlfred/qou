import QOU.Transcendental.Calculus.LieDerivativeExtDeriv.LieSmoothApply

/-!
# `LieDerivativeExtDeriv`, step 4 of 9: `toCE_apply`

Split from `QOU.Transcendental.Calculus.LieDerivativeExtDeriv` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 toCE_apply
-/

open scoped ContDiff

noncomputable section

namespace QOU.Transcendental.LieDerivativeExtDeriv

open QOU.LieDerivative

variable {𝕜 : Type*} [RCLike 𝕜]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]

variable {n : ℕ}

@[simp] lemma toCE_apply (φ : E → E [⋀^Fin n]→L[𝕜] F) (hφ : ContDiff 𝕜 ∞ φ)
    (v : Fin n → ConstVF E) (y : E) :
    ((toCE φ hφ v : Smooth 𝕜 E F) : E → F) y = φ y v := rfl

end QOU.Transcendental.LieDerivativeExtDeriv

end
