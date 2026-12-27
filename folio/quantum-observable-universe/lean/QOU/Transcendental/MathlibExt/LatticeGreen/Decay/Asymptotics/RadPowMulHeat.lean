import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics.GreenEq

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics`: `rad_pow_mul_heat`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology Set

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)

variable {W} (F : W.Frame)

namespace Frame

/-- The rescaled Gaussian. -/
noncomputable def gauss (s : ℝ) : ℝ := ((2 * π) ^ Fintype.card ι)⁻¹ *
  (|LinearMap.det (F.A : (ι → ℝ) →ₗ[ℝ] (ι → ℝ))|⁻¹ *
    (√(2 * π / s) ^ Fintype.card ι * exp (-(1 / (2 * s)))))

theorem rad_pow_mul_heat (x : ι → ℤ) (hx : 0 < F.rad x) (s : ℝ) :
    F.rad x ^ Fintype.card ι * W.heat (s * F.rad x ^ 2) x = ((2 * π) ^ Fintype.card ι)⁻¹ *
      ∫ u, W.resc s (F.rad x) u * cos (pair ((F.rad x)⁻¹ • castVec x) u) := by
  have h := Measure.integral_comp_inv_smul (volume : Measure (ι → ℝ))
    (fun θ => (zone ι).indicator (fun θ => exp (-(s * F.rad x ^ 2 * W.symb θ))) θ *
      cos (dot x θ)) (F.rad x)
  rw [Module.finrank_fintype_fun_eq_card, abs_of_pos (by positivity), smul_eq_mul] at h
  rw [heat, mul_left_comm]
  congr 1
  have e : ∫ θ in zone ι, exp (-(s * F.rad x ^ 2 * W.symb θ)) * cos (dot x θ) =
      ∫ θ, (zone ι).indicator (fun θ => exp (-(s * F.rad x ^ 2 * W.symb θ))) θ *
        cos (dot x θ) := by
    rw [← integral_indicator measurableSet_zone]
    refine integral_congr_ae (ae_of_all _ fun θ => ?_)
    simp only [indicator]; split_ifs <;> simp
  rw [e, ← h]
  refine integral_congr_ae (ae_of_all _ fun u => ?_)
  simp only [resc, dot_eq_pair, pair_smul_left, pair_smul_right]

end Frame

end Walk

end LatticeWalk.Decay
