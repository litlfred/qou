import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.ContinuousHyInv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.HyHyInv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.HyInvHy
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.HyInvMem

/-!
# The Biot–Savart integral in hyperbolic space: the properties for all fields: `isPreconnected_outside`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic`.

Archimedean step: T3 `isPreconnected_outside`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

/-- The outside of a ball is connected. -/
lemma isPreconnected_outside (R : ℝ) (hR : 0 ≤ R) : IsPreconnected (pos' '' {x : H3 | R < ‖hy x‖}) := by
  have hrank : 1 < Module.rank ℝ T3 := by
    rw [← Module.finrank_eq_rank]; simp
  have h1 : IsPreconnected {Y : T3 | R < ‖Y‖} := by
    have h2 : {Y : T3 | R < ‖Y‖} = (fun p : ℝ × T3 => p.1 • p.2) '' (Ioi R ×ˢ Metric.sphere 0 1) := by
      ext Y; constructor
      · intro hY
        have h0 : ‖Y‖ ≠ 0 := (hR.trans_lt hY).ne'
        refine ⟨(‖Y‖, ‖Y‖⁻¹ • Y), ⟨hY, ?_⟩, ?_⟩
        · rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ h0]
        · simp only [smul_smul, mul_inv_cancel₀ h0, one_smul]
      · rintro ⟨p, ⟨h3, h4⟩, rfl⟩
        rw [mem_sphere_zero_iff_norm] at h4
        change R < ‖p.1 • p.2‖
        rw [norm_smul, h4, mul_one]
        exact lt_of_lt_of_le h3 (le_abs_self _)
    rw [h2]
    exact (isPreconnected_Ioi.prod (isPreconnected_sphere hrank 0 1)).image _ (by fun_prop)
  have h3 : pos' '' {x : H3 | R < ‖hy x‖} = hyInv '' {Y : T3 | R < ‖Y‖} := by
    ext p; constructor
    · rintro ⟨x, hx, rfl⟩; exact ⟨hy x, hx, hyInv_hy x⟩
    · rintro ⟨Y, hY, rfl⟩
      exact ⟨ofPos (hyInv Y), by change R < ‖hy (ofPos (hyInv Y))‖; rwa [hy_hyInv], pos'_ofPos (hyInv_mem Y)⟩
  rw [h3]; exact h1.image _ continuous_hyInv.continuousOn

end QOU.FluidDynamics.H3
