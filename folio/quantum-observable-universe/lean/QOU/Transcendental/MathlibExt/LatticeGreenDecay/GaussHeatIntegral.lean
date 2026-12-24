import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.HeatIntegral
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# `gaussHeat_integral`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 gaussHeat_integral
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real MeasureTheory UnitAddTorus Set

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

omit [DecidableEq ι] in
/-- The time integral of the Gaussian heat kernel is the continuous Green function. -/
theorem gaussHeat_integral (hι : 3 ≤ Fintype.card ι) (T U : (ι → ℝ) →ₗ[ℝ] (ι → ℝ)) (v : ι → ℤ)
    (hn : 0 < sq (U fun i => (v i : ℝ))) :
    IntegrableOn (fun t => gaussHeat T U t v) (Ioi 0) ∧
      ∫ t in Ioi (0 : ℝ), gaussHeat T U t v
        = Gamma (Fintype.card ι / 2 - 1) / (4 * π ^ (Fintype.card ι / 2 : ℝ) * |LinearMap.det T|)
          * sq (U fun i => (v i : ℝ)) ^ (1 - Fintype.card ι / 2 : ℝ) := by
  set n := sq (U fun i => (v i : ℝ))
  set d : ℝ := Fintype.card ι / 2
  have hd : 0 < d - 1 := by
    have : (3 : ℝ) ≤ Fintype.card ι := by exact_mod_cast hι
    simp only [d]; linarith
  obtain ⟨h1, h2⟩ := heat_integral one_pos hd (by positivity : 0 < n / 4)
  have e : ∀ t ∈ Ioi (0 : ℝ), |LinearMap.det T|⁻¹ * (4 * π) ^ (-d)
      * (t ^ (-((d - 1) * 1) - 1) * exp (-(n / 4 * t ^ (-1 : ℝ)))) = gaussHeat T U t v := by
    intro t ht
    have ht : 0 < t := ht
    have e1 : -((d - 1) * 1) - 1 = -d := by ring
    have e2 : -(n / 4 * t ^ (-1 : ℝ)) = -(n / (4 * t)) := by
      rw [rpow_neg_one]; field_simp
    rw [e1, e2, gaussHeat, mul_rpow (by positivity) ht.le]; ring
  constructor
  · exact IntegrableOn.congr_fun (Integrable.const_mul h1 _) e measurableSet_Ioi
  · rw [← setIntegral_congr_fun measurableSet_Ioi e, integral_const_mul, h2]
    have e3 : (1 / (n / 4)) ^ (d - 1) = 4 ^ d / 4 * n ^ (1 - d) := by
      rw [one_div_div, div_rpow (by norm_num) hn.le, rpow_sub_one (by norm_num),
        div_eq_mul_inv (_ / _), ← rpow_neg hn.le, neg_sub]
    rw [e3, rpow_neg (by positivity), mul_rpow (by norm_num) pi_pos.le]
    have : (4 : ℝ) ^ d ≠ 0 := by positivity
    field_simp

end LatticeGreenDecay
