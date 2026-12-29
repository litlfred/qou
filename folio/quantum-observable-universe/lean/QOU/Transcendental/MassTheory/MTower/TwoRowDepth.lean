import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import QOU.MassTheory.MTower.TwoRowDepth

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Uniform tail bound for deep truncations of the brane tower: the exponential step

Archimedean step: T2 norm_prod_inv_sub_one_le

Bean `qou-9f4h`. The algebra is in `QOU.MassTheory.MTower.TwoRowDepth`; this file adds only
`Π(1 + a_j) ≤ exp(Σ a_j)` (the exponential tower at a point). In a normed field, if every
`2‖x_j‖ ≤ 1` then `‖Π_{j∈s}(1 − x_j)⁻¹ − 1‖ ≤ exp(2 Σ_{j∈s} ‖x_j‖) − 1`. With
`x_j = q^{−j} μ` for `K < j ≤ k`, this bounds every cut `k ≥ K` uniformly, which lets the
exhaustive depth test stand one option for all `k ≥ K`. No measured value, no `q₀`.
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory.MTower.TwoRowDepth

open Finset QOU.MassTheory.MTower.TwoRowDepth

/-- **The tail bound** (the one archimedean step). -/
theorem norm_prod_inv_sub_one_le {𝕜 : Type*} [NormedField 𝕜] [Nontrivial 𝕜] {ι : Type*}
    (s : Finset ι) (x : ι → 𝕜) (hx : ∀ j ∈ s, 2 * ‖x j‖ ≤ 1) :
    ‖∏ j ∈ s, (1 - x j)⁻¹ - 1‖ ≤ Real.exp (2 * ∑ j ∈ s, ‖x j‖) - 1 := by
  have hne : ∀ j ∈ s, (1 - x j) ≠ 0 := by
    intro j hj h
    have : x j = 1 := by linear_combination -h
    have := hx j hj
    rw [‹x j = 1›, norm_one] at this
    linarith
  let nv : AbsoluteValue 𝕜 ℝ :=
    { toFun := fun a => ‖a‖
      map_mul' := norm_mul
      nonneg' := norm_nonneg
      eq_zero' := fun _ => norm_eq_zero
      add_le' := norm_add_le }
  have halg := abv_prod_inv_sub_one_le nv s x (fun j => (1 - x j)⁻¹)
    (fun j hj => mul_inv_cancel₀ (hne j hj)) hx
  change ‖∏ j ∈ s, (1 - x j)⁻¹ - 1‖ ≤ ∏ j ∈ s, (1 + 2 * ‖x j‖) - 1 at halg
  have hexp : ∏ j ∈ s, (1 + 2 * ‖x j‖) ≤ Real.exp (2 * ∑ j ∈ s, ‖x j‖) := by
    rw [mul_sum, Real.exp_sum]
    apply prod_le_prod₀
    · intro j _; positivity
    · intro j _; linarith [Real.add_one_le_exp (2 * ‖x j‖)]
  linarith

end QOU.Transcendental.MassTheory.MTower.TwoRowDepth
