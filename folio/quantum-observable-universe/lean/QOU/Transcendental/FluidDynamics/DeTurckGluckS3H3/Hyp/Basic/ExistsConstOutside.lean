import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.IsPreconnectedOutside

/-!
# The Biot–Savart integral in hyperbolic space: the properties for all fields: `exists_const_outside`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic`.

Archimedean step: T3 `exists_const_outside`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma exists_const_outside {f : H3 → ℝ} (h : CDiff 1 f) {R : ℝ} (hR : 0 ≤ R) (hg : ∀ x, R < ‖hy x‖ → grad f x = 0) :
    ∃ a, ∀ x, R < ‖hy x‖ → f x = a := by
  have ho : IsOpen (pos' '' {x : H3 | R < ‖hy x‖}) :=
    isOpenEmbedding_pos'.isOpenMap _ (isOpen_lt continuous_const continuous_hy.norm)
  obtain ⟨a, ha⟩ := ho.exists_is_const_of_fderiv_eq_zero (𝕜 := ℝ) (f := fun p => f (ofPos p)) (isPreconnected_outside R hR)
    ((h.differentiableOn one_ne_zero).mono (by rintro _ ⟨x, -, rfl⟩; exact pos'_mem x)) (by
      rintro _ ⟨x, hx, rfl⟩
      have h1 : ∀ i, D f x (bas i) = 0 := fun i => by
        have := congrArg (fun v : T3 => v i) (hg x hx)
        simp only [grad, Fin.sum_univ_three, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, bas_apply] at this
        fin_cases i <;> simpa using this
      ext b
      have h2 : D f x (x.t⁻¹ • b) = 0 := by rw [D_eq_sum]; simp [h1]
      rw [D, smul_smul, mul_inv_cancel₀ x.pos.ne', one_smul] at h2
      exact h2)
  exact ⟨a, fun x hx => by simpa only [ofPos_pos'] using ha _ ⟨x, hx, rfl⟩⟩

end QOU.FluidDynamics.H3
