import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.CDiffBS
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.CDiffSub
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.DSub
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.ExistsConstOutside

/-!
# The Biot–Savart integral in hyperbolic space: the properties for all fields: `BS_grad`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic`.

Archimedean step: T3 `BS_grad`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {V : H3 → T3}

/-- **The integral vanishes on gradients.** -/
theorem BS_grad {f : H3 → ℝ} (hc : CDiff 1 V) (hs : HasCompactSupport V) (h : CDiff 1 f) (hV : ∀ x, V x = grad f x) (y : H3) :
    BS V y = 0 := by
  obtain ⟨R, hR⟩ := hs.exists_bound_of_continuousOn continuous_hy.continuousOn
  obtain ⟨a, ha⟩ := exists_const_outside h (abs_nonneg R) fun x hx => by
    rw [← hV]; exact image_eq_zero_of_notMem_tsupport fun hx' => by linarith [hR x hx', le_abs_self R]
  have h0 : CDiff 1 fun _ : H3 => a := contDiffOn_const
  have hg : ∀ x, V x = grad (fun x => f x - a) x := fun x => by
    have h1 : ∀ i, D (fun x => f x - a) x (bas i) = D f x (bas i) := fun i => by
      rw [D_sub h h0]; simp [D]
    rw [hV]; simp only [grad, h1]
  have hsf : HasCompactSupport fun x => f x - a := by
    refine HasCompactSupport.intro (isCompact_ch_le √(1 + |R| ^ 2)) fun x hx => sub_eq_zero.2 (ha x ?_)
    have h1 : √(1 + |R| ^ 2) < ch x := not_le.1 hx
    rw [sqrt_lt' (ch_pos x)] at h1
    refine lt_of_pow_lt_pow_left₀ 2 (norm_nonneg _) ?_
    rw [norm_hy_sq]; linarith
  rw [BS_eq]; beta_reduce; rw [conv_grad (h.sub h0) hg hc.continuous hs hsf, smul_zero]

end QOU.FluidDynamics.H3
