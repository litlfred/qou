import QOU.Transcendental.Calculus.LieDerivativeExtDeriv.LieDerivAltToCE

/-!
# `LieDerivativeExtDeriv`, step 7 of 9: `contDiff_curryLeft`

Split from `QOU.Transcendental.Calculus.LieDerivativeExtDeriv` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 contDiff_curryLeft
-/

open scoped ContDiff

noncomputable section

namespace QOU.Transcendental.LieDerivativeExtDeriv

open QOU.LieDerivative

variable {𝕜 : Type*} [RCLike 𝕜]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]

variable {n : ℕ}

lemma contDiff_curryLeft {φ : E → E [⋀^Fin (n + 1)]→L[𝕜] F} (hφ : ContDiff 𝕜 ∞ φ) (x : E) :
    ContDiff 𝕜 ∞ (fun z => (φ z).curryLeft x) :=
  ((ContinuousAlternatingMap.curryLeftLI (𝕜 := 𝕜) (E := E) (F := F) (n := n)).contDiff.comp
    hφ).clm_apply contDiff_const

end QOU.Transcendental.LieDerivativeExtDeriv

end
