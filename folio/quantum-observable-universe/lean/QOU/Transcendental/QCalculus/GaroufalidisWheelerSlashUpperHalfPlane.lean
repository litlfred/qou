import QCalculus.GaroufalidisWheelerSlash
import Mathlib.Analysis.Complex.UpperHalfPlane.MoebiusAction

/-!
# QCalculus.GaroufalidisWheelerSlashUpperHalfPlane — `SL(2, ℤ)` keeps the upper half-plane

-- Ref: [garoufalidis-wheeler-modular] §1.3, eq. (3).

The automorphy factor `cτ + d` and the action `γτ` of `QCalculus.GaroufalidisWheelerSlash` are
Mathlib's `UpperHalfPlane.denom` and its action on `ℍ`, so the factor does not vanish on the upper
half-plane and the action keeps it. Their product laws hold over every field and are proved there.

Archimedean step: T3 jfac_ne_zero_and_actT_im_pos
-/

namespace QOU.QCalculus.GaroufalidisWheelerSlash

open scoped MatrixGroups

/-- For `Im τ > 0` and `γ ∈ SL(2, ℤ)`: `cτ + d ≠ 0` and `Im γτ > 0`. -/
theorem jfac_ne_zero_and_actT_im_pos (γ : SL(2, ℤ)) {τ : ℂ} (h : 0 < τ.im) :
    jfac γ τ ≠ 0 ∧ 0 < (actT γ τ).im := by
  refine ⟨by simpa [UpperHalfPlane.denom, jfac] using
    UpperHalfPlane.denom_ne_zero (γ : GL (Fin 2) ℝ) ⟨τ, h⟩, ?_⟩
  have := (γ • UpperHalfPlane.mk τ h).im_pos
  rwa [← UpperHalfPlane.coe_im, UpperHalfPlane.coe_specialLinearGroup_apply] at this

end QOU.QCalculus.GaroufalidisWheelerSlash
