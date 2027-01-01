import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.IntegralDInv

/-!
# The four properties do not determine the operator on `H³`: `lam_grad`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique`.

Archimedean step: T2 `lam_grad`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma lam_grad {V : H3 → T3} {f : H3 → ℝ} (hs : HasCompactSupport V) (h : CDiff 1 f) (hV : ∀ x, V x = grad f x) : lam V = 0 := by
  obtain ⟨R, hR⟩ := hs.exists_bound_of_continuousOn continuous_hy.continuousOn
  obtain ⟨a, ha⟩ := exists_const_outside h (abs_nonneg R) fun x hx => by
    rw [← hV]; exact image_eq_zero_of_notMem_tsupport fun hx' => by linarith [hR x hx', le_abs_self R]
  have h0 : CDiff 1 fun _ : H3 => a := contDiffOn_const
  have hsf : HasCompactSupport fun x => f x - a := by
    refine HasCompactSupport.intro (isCompact_ch_le √(1 + |R| ^ 2)) fun x hx => sub_eq_zero.2 (ha x ?_)
    have h1 : √(1 + |R| ^ 2) < ch x := not_le.1 hx
    rw [sqrt_lt' (ch_pos x)] at h1
    refine lt_of_pow_lt_pow_left₀ 2 (norm_nonneg _) ?_
    rw [norm_hy_sq]; linarith
  have e : ∀ x, V x⁻¹ 2 = D (fun x => f x - a) x⁻¹ (bas 2) := fun x => by
    rw [D_sub h h0, hV, grad, Fin.sum_univ_three]; simp [bas_apply, D]
  simp only [lam, e, integral_D_inv (h.sub h0) hsf 2]

end QOU.FluidDynamics.H3
