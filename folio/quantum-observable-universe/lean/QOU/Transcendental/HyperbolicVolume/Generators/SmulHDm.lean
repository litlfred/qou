import QOU.Transcendental.HyperbolicVolume.Generators.SmulHTm

set_option autoImplicit false

/-!
# SL₂(ℂ) preserves hyperbolic volume: `smulH_Dm`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Generators`.

Archimedean step: T3 `smulH_Dm`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

/-- `z ↦ μ z`. -/
noncomputable def mulE (μ : ℂ) (hμ : μ ≠ 0) : ℂ ≃ₗ[ℝ] ℂ :=
  (LinearEquiv.smulOfNeZero ℂ ℂ μ hμ).restrictScalars ℝ

theorem smulH_Dm (l : ℂ) (hl : l ≠ 0) (p : H3) :
    smulH (Dm l hl) p = linH (mulE (l ^ 2) (pow_ne_zero 2 hl)) (pow_pos (norm_pos_iff.2 hl) 2) p := by
  have hc : conj l ≠ 0 := (map_ne_zero _).2 hl
  refine smulH_eq_of (r := (‖l‖ ^ 2)⁻¹) (hermAct_eq_smul ?_ ?_ ?_) <;>
    simp only [A00, A01, A11, ent_Dm, liftH, linH, mulE, ent_mkSL, e00_ofE, e01_ofE, e10_ofE, e11_ofE, ofReal_add, ofReal_pow, ofReal_one,
      ofReal_mul, ofReal_inv, ofReal_norm_sq', map_one, map_zero, map_add, map_inv₀, map_pow,
      map_mul, LinearEquiv.restrictScalars_apply, LinearEquiv.smulOfNeZero_apply, smul_eq_mul,
      ofReal_ofNat] <;> field_simp <;> ring

end QOU.HyperbolicVolume
