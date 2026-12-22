import QOU.Transcendental.Calculus.LieDerivativeExtDeriv.DirDerivApply

/-!
# `LieDerivativeExtDeriv`, step 3 of 9: `lie_smooth_apply`

Split from `QOU.Transcendental.Calculus.LieDerivativeExtDeriv` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 lie_smooth_apply
-/

open scoped ContDiff

noncomputable section

namespace QOU.Transcendental.LieDerivativeExtDeriv

open QOU.LieDerivative

variable {𝕜 : Type*} [RCLike 𝕜]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]

variable {n : ℕ}

@[simp] lemma lie_smooth_apply (x : ConstVF E) (f : Smooth 𝕜 E F) (z : E) :
    ((⁅x, f⁆ : Smooth 𝕜 E F) : E → F) z = fderiv 𝕜 (f : E → F) z (x : E) := rfl

end QOU.Transcendental.LieDerivativeExtDeriv

end
