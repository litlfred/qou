import QOU.Transcendental.Calculus.LieDerivativeExtDeriv.ContDiffCurryLeft

/-!
# `LieDerivativeExtDeriv`, step 8 of 9: `toCE_curryLeft`

Split from `QOU.Transcendental.Calculus.LieDerivativeExtDeriv` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 toCE_curryLeft
-/

open scoped ContDiff

noncomputable section

namespace QOU.Transcendental.LieDerivativeExtDeriv

open QOU.LieDerivative

variable {𝕜 : Type*} [RCLike 𝕜]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]

variable {n : ℕ}

lemma toCE_curryLeft (φ : E → E [⋀^Fin (n + 1)]→L[𝕜] F) (hφ : ContDiff 𝕜 ∞ φ) (x : E) :
    toCE (fun z => (φ z).curryLeft x) (contDiff_curryLeft hφ x) =
      (toCE φ hφ).curryLeft (ConstVF.of x) := by
  ext; rfl

end QOU.Transcendental.LieDerivativeExtDeriv

end
