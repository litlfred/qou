import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics.TendstoLong

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics`: `integral_gauss_eq`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology Set

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)
variable {W} (F : W.Frame)

namespace Frame

theorem integral_gauss_eq (hd : 3 ≤ Fintype.card ι) : ∫ s in Ioi (0 : ℝ), F.gauss s =
    Gamma ((Fintype.card ι : ℝ) / 2 - 1) / (2 * π ^ ((Fintype.card ι : ℝ) / 2) *
      |LinearMap.det (F.A : (ι → ℝ) →ₗ[ℝ] (ι → ℝ))|) := by
  have hdet : 0 < |LinearMap.det (F.A : (ι → ℝ) →ₗ[ℝ] (ι → ℝ))| :=
    abs_pos.2 F.A.isUnit_det'.ne_zero
  have e (s : ℝ) : F.gauss s = ((2 * π) ^ Fintype.card ι)⁻¹ *
      (|LinearMap.det (F.A : (ι → ℝ) →ₗ[ℝ] (ι → ℝ))|⁻¹ * √(2 * π) ^ Fintype.card ι) *
      (√(s⁻¹) ^ Fintype.card ι * exp (-(1 / 2 / s))) := by
    rw [gauss, div_eq_mul_inv (2 * π) s, sqrt_mul (by positivity), mul_pow, div_div]; ring
  simp only [e]
  rw [integral_const_mul, (integral_sqrt_inv hd (by norm_num : (0 : ℝ) < 1 / 2)).2]
  have e1 : √(2 * π) ^ Fintype.card ι * √(2 * π) ^ Fintype.card ι =
      (2 * π) ^ Fintype.card ι := by
    rw [← mul_pow, mul_self_sqrt (by positivity)]
  have e2 : √(2 * π) ^ Fintype.card ι =
      (2 : ℝ) ^ ((Fintype.card ι : ℝ) / 2) * π ^ ((Fintype.card ι : ℝ) / 2) := by
    rw [sqrt_eq_rpow, ← rpow_natCast, ← rpow_mul (by positivity),
      mul_rpow (by norm_num) pi_pos.le]
    congr 2 <;> ring
  have e3 : (1 / (1 / 2) : ℝ) ^ ((Fintype.card ι : ℝ) / 2 - 1) =
      (2 : ℝ) ^ ((Fintype.card ι : ℝ) / 2) / 2 := by
    rw [one_div_one_div, rpow_sub_one (by norm_num)]
  have h2 : (0 : ℝ) < 2 ^ ((Fintype.card ι : ℝ) / 2) := by positivity
  have hp : 0 < π ^ ((Fintype.card ι : ℝ) / 2) := by positivity
  rw [← e1, e3, e2]
  field_simp

end Frame

end Walk

end LatticeWalk.Decay
