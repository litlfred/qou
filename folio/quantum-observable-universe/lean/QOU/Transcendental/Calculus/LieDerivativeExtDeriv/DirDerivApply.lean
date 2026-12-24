import QOU.Transcendental.Calculus.LieDerivativeExtDeriv

/-!
# `LieDerivativeExtDeriv`, step 2 of 9: `dirDeriv_apply`

Split from `QOU.Transcendental.Calculus.LieDerivativeExtDeriv` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dirDeriv_apply
-/

open scoped ContDiff

noncomputable section

namespace QOU.Transcendental.LieDerivativeExtDeriv

open QOU.LieDerivative

variable {𝕜 : Type*} [RCLike 𝕜]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]

variable {n : ℕ}

@[simp] lemma dirDeriv_apply (x : E) (f : Smooth 𝕜 E F) (y : E) :
    (dirDeriv x f : E → F) y = fderiv 𝕜 (f : E → F) y x := rfl

end QOU.Transcendental.LieDerivativeExtDeriv

end
