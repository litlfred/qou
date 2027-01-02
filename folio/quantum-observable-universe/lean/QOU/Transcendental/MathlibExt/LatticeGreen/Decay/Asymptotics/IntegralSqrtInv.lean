import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics`: `integral_sqrt_inv`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology Set

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

/-- `∫ s^(-d/2) exp (-b / s) ds`, with `s^(-d/2)` written as `√(1/s)^d`. -/
theorem integral_sqrt_inv {d : ℕ} (hd : 3 ≤ d) {b : ℝ} (hb : 0 < b) :
    IntegrableOn (fun s : ℝ => √(s⁻¹) ^ d * exp (-(b / s))) (Ioi 0) ∧
      ∫ s in Ioi (0 : ℝ), √(s⁻¹) ^ d * exp (-(b / s)) =
        (1 / b) ^ ((d : ℝ) / 2 - 1) * Gamma ((d : ℝ) / 2 - 1) := by
  have hd' : (3 : ℝ) ≤ d := by exact_mod_cast hd
  set g : ℝ → ℝ := fun v => v ^ ((d : ℝ) / 2 - 1 - 1) * exp (-(b * v))
  have e : EqOn (fun s : ℝ => (|(-1 : ℝ)| * s ^ ((-1 : ℝ) - 1)) • g (s ^ (-1 : ℝ)))
      (fun s : ℝ => √(s⁻¹) ^ d * exp (-(b / s))) (Ioi 0) := by
    intro s hs
    have hs' : 0 < s := hs
    simp only [g, smul_eq_mul, abs_neg, abs_one, one_mul]
    rw [← mul_assoc]
    congr 1
    · rw [← rpow_mul hs'.le, ← rpow_add hs', sqrt_eq_rpow, ← rpow_natCast, ← rpow_mul
        (inv_nonneg.2 hs'.le), inv_rpow hs'.le, ← rpow_neg hs'.le]
      congr 1; ring
    · rw [rpow_neg_one, div_eq_mul_inv]
  have hg : IntegrableOn g (Ioi 0) := by
    have := integrableOn_rpow_mul_exp_neg_mul_rpow (p := 1) (s := (d : ℝ) / 2 - 1 - 1)
      (by linarith) zero_lt_one hb
    simpa [g] using this
  constructor
  · exact ((integrableOn_Ioi_comp_rpow_iff g (by norm_num : (-1 : ℝ) ≠ 0)).2 hg).congr_fun e
      measurableSet_Ioi
  · rw [← setIntegral_congr_fun measurableSet_Ioi e, integral_comp_rpow_Ioi g (by norm_num)]
    exact integral_rpow_mul_exp_neg_mul_Ioi (by linarith) hb

end LatticeWalk.Decay
