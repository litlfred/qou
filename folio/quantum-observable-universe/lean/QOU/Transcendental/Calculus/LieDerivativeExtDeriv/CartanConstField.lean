import QOU.Transcendental.Calculus.LieDerivativeExtDeriv.ToCECurryLeft

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `LieDerivativeExtDeriv`, step 9 of 9: `cartan_constField`

Split from `QOU.Transcendental.Calculus.LieDerivativeExtDeriv` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cartan_constField
-/

open scoped ContDiff

noncomputable section

namespace QOU.Transcendental.LieDerivativeExtDeriv

open QOU.LieDerivative

variable {𝕜 : Type*} [RCLike 𝕜]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]

variable {n : ℕ}

/-- **Cartan's magic formula for constant vector fields on a normed space**, stated with
Mathlib's analytic `extDeriv` and `ContinuousAlternatingMap.curryLeft`:
`D_x ω = d (ι_x ω) + ι_x (d ω)`. It is the algebraic `cartan_formula` transported along
`ceDAlt_toCE`. -/
theorem cartan_constField (x : E) (φ : E → E [⋀^Fin (n + 1)]→L[𝕜] F) (hφ : ContDiff 𝕜 ∞ φ)
    (v : Fin (n + 1) → E) (y : E) :
    fderiv 𝕜 φ y x v =
      extDeriv (fun z => (φ z).curryLeft x) y v + extDeriv φ y (Fin.cons x v) := by
  rw [← ceDAlt_toCE _ (contDiff_curryLeft hφ x) v y]
  erw [← ceDAlt_toCE φ hφ (Fin.cons x v) y]
  rw [← lieDerivAlt_toCE x φ hφ v y, toCE_curryLeft, ceDAlt_apply, ceDAlt_apply,
    lieDerivAlt_apply]
  exact (congrArg (fun g : Smooth 𝕜 E F => (g : E → F) y)
    (cartan_formula (ConstVF.of x) (toCE φ hφ) v)).symm

end QOU.Transcendental.LieDerivativeExtDeriv

end
