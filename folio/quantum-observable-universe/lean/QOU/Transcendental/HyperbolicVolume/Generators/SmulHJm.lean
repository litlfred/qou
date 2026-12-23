import QOU.Transcendental.HyperbolicVolume.Generators.SmulHDm

set_option autoImplicit false

/-!
# SL₂(ℂ) preserves hyperbolic volume: `smulH_Jm`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Generators`.

Archimedean step: T3 `smulH_Jm`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

/-- `z ↦ −z̄`. -/
noncomputable def negConj : ℂ ≃ₗ[ℝ] ℂ := Complex.conjAe.toLinearEquiv.trans (LinearEquiv.neg ℝ)

theorem smulH_Jm (p : H3) : smulH Jm p = linH negConj one_pos (invH p) := by
  have hρ : 0 < ‖p.z‖ ^ 2 + p.t ^ 2 := by nlinarith [p.pos, sq_nonneg ‖p.z‖]
  have hρc : ((‖p.z‖ : ℂ) ^ 2 + (p.t : ℂ) ^ 2) ≠ 0 := by exact_mod_cast hρ.ne'
  refine smulH_eq_of (r := ‖p.z‖ ^ 2 + p.t ^ 2) (hermAct_eq_smul ?_ ?_ ?_)
  all_goals
    simp only [A00, A01, A11, Jm, liftH, linH, invH, negConj, ent_mkSL, e00_ofE, e01_ofE, e10_ofE, e11_ofE, ofReal_add, ofReal_pow,
      ofReal_one, ofReal_mul, ofReal_inv, map_one, map_zero, map_add, map_neg,
      LinearEquiv.trans_apply, AlgEquiv.toLinearEquiv_apply, Complex.conjAe_coe,
      LinearEquiv.neg_apply, Complex.real_smul, one_mul, ofReal_ofNat]
  · have hcast : ((‖p.z‖ : ℂ) ^ 2 + (p.t : ℂ) ^ 2) = ((‖p.z‖ ^ 2 + p.t ^ 2 : ℝ) : ℂ) := by
      push_cast; ring
    rw [norm_neg, Complex.norm_conj, norm_mul, norm_inv, hcast, Complex.norm_real,
      Real.norm_eq_abs, abs_of_pos hρ]
    have hρ' : (((‖p.z‖ ^ 2 + p.t ^ 2 : ℝ)) : ℂ) ≠ 0 := by exact_mod_cast hρ.ne'
    push_cast at hρ' ⊢
    field_simp
    ring
  · simp only [map_mul, map_inv₀, conj_ofReal, map_add, map_pow]
    field_simp; ring
  · ring

end QOU.HyperbolicVolume
