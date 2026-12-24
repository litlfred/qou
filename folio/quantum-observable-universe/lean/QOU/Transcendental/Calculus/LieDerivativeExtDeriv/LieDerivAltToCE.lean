import QOU.Transcendental.Calculus.LieDerivativeExtDeriv.CeDAltToCE

/-!
# `LieDerivativeExtDeriv`, step 6 of 9: `lieDerivAlt_toCE`

Split from `QOU.Transcendental.Calculus.LieDerivativeExtDeriv` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 lieDerivAlt_toCE
-/

open scoped ContDiff

noncomputable section

namespace QOU.Transcendental.LieDerivativeExtDeriv

open QOU.LieDerivative

variable {𝕜 : Type*} [RCLike 𝕜]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]

variable {n : ℕ}

/-- **Lie derivative along a constant field** is the directional derivative of the form. -/
theorem lieDerivAlt_toCE (x : E) (φ : E → E [⋀^Fin n]→L[𝕜] F) (hφ : ContDiff 𝕜 ∞ φ)
    (v : Fin n → ConstVF E) (y : E) :
    ((lieDerivAlt (ConstVF.of x) (toCE φ hφ) v : Smooth 𝕜 E F) : E → F) y =
      fderiv 𝕜 φ y x v := by
  have hd := (hφ.differentiable (by simp)) y
  simp only [lieDerivAlt_apply, lieDeriv, constVF_lie, AlternatingMap.map_update_zero,
    Finset.sum_const_zero, sub_zero]
  exact fderiv_continuousAlternatingMap_apply_const_apply hd v x

end QOU.Transcendental.LieDerivativeExtDeriv

end
