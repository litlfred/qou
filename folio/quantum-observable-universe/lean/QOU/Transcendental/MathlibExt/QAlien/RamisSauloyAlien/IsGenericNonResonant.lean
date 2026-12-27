import QOU.Transcendental.MathlibExt.QAlien.RamisSauloyAlien.WeightNeZero

/-!
# The `q`-alien derivations of Ramis and Sauloy: `IsGeneric.nonResonant`

A step of `RamisSauloyAlien`.

Archimedean step: T1 IsGeneric.nonResonant
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes Filter Topology MathlibExt.QDiffSummation

namespace QModule

theorem IsGeneric.nonResonant {q c : ℂ} (hq : q ≠ 0) (hc : c ≠ 0)
    {Γ : Subgroup (ℂˣ × Multiplicative ℤ)} (h : IsGeneric q c Γ) {A B : QModule}
    (hA : A.HasWeightsIn Γ) (hB : B.HasWeightsIn Γ) : NonResonant q c A B := by
  intro μ ν l l' hμν hl hl' n hn
  let u := Units.mk0 l (weight_ne_zero hl)
  let v := Units.mk0 l' (weight_ne_zero hl')
  have h1 := Γ.mul_mem (hA u ν hl) (Γ.inv_mem (hB v μ hl'))
  refine h (u * v⁻¹) (ν - μ) h1 (sub_ne_zero.2 hμν.ne') (-n) ?_
  have h2 : ((u * v⁻¹ : ℂˣ) : ℂ) = l * l'⁻¹ := by simp [u, v]
  have hl0 := weight_ne_zero hl'
  rw [h2, zpow_neg, ← mul_assoc, ← div_eq_mul_inv, div_eq_iff hl0,
    eq_inv_mul_iff_mul_eq₀ (zpow_ne_zero n hq)]
  refine mul_left_cancel₀ (zpow_ne_zero μ hc) ?_
  rw [← hn, zpow_sub₀ hc]
  field_simp

end QModule

end MathlibExt.QAlien
