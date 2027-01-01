import QOU.Transcendental.MathlibExt.StateHeight.NormSinhLe
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# A majorant for sinh(zs)/sinh(s)

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 norm_sinh_ratio_le
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

/-- `|sinh(zs)/sinh s| ≤ |z| (1 + 2s) e^{−ms}` for `|Re z| ≤ 1 − m`, and the majorant is integrable. -/
theorem norm_sinh_ratio_le {m : ℝ} (m0 : 0 < m) :
    IntegrableOn (fun s : ℝ => (1 + 2 * s) * Real.exp (-(m * s))) (Ioi 0) ∧
      ∀ z : ℂ, |z.re| ≤ 1 - m → ∀ s : ℝ, 0 < s →
        ‖sinh (z * s) / Real.sinh s‖ ≤ ‖z‖ * ((1 + 2 * s) * Real.exp (-(m * s))) := by
  have E1 : IntegrableOn (fun s : ℝ => Real.exp (-m * s)) (Ioi 0) := integrableOn_exp_mul_Ioi (by linarith) 0
  have E2 : IntegrableOn (fun s : ℝ => s ^ ((2 : ℝ) - 1) * Real.exp (-(m * s))) (Ioi 0) := by
    by_contra h
    have g2 : Real.Gamma 2 = 1 := by
      have h := Real.Gamma_nat_eq_factorial 1
      rwa [Nat.factorial_one, Nat.cast_one, one_add_one_eq_two] at h
    have G := Real.integral_rpow_mul_exp_neg_mul_Ioi (a := 2) (r := m) two_pos m0
    rw [integral_undef h, g2, mul_one] at G
    exact (Real.rpow_pos_of_pos (by positivity : 0 < 1 / m) 2).ne G
  refine ⟨?_, fun z hz s s0 => ?_⟩
  · refine (E1.add (E2.const_mul 2)).congr (Eventually.of_forall fun s => ?_)
    simp only [Pi.add_apply]
    rw [show (2 : ℝ) - 1 = 1 by norm_num, Real.rpow_one, neg_mul]; ring
  · have h := norm_sinh_le (z * s)
    rw [norm_mul z, norm_real, Real.norm_of_nonneg s0.le, re_mul_ofReal, abs_mul, abs_of_pos s0] at h
    have S := Real.sinh_pos_iff.2 s0
    have q : s / Real.sinh s ≤ (1 + 2 * s) * Real.exp (-s) := by
      rw [div_le_iff₀ S, Real.sinh_eq]
      have h1 : Real.exp (-s) * Real.exp s = 1 := by rw [← Real.exp_add, neg_add_cancel, Real.exp_zero]
      have h2 : (1 + 2 * s) * (Real.exp (-s) * Real.exp (-s)) ≤ 1 := by
        have h3 := Real.add_one_le_exp (2 * s)
        have h4 : Real.exp (-s) * Real.exp (-s) * Real.exp (2 * s) = 1 := by
          rw [← Real.exp_add, ← Real.exp_add, show -s + -s + 2 * s = 0 by ring, Real.exp_zero]
        have h5 : 0 < Real.exp (-s) * Real.exp (-s) := by positivity
        nlinarith
      linear_combination h2 / 2 - (1 + 2 * s) / 2 * h1
    rw [norm_div, norm_real, Real.norm_of_nonneg S.le]
    calc _ ≤ ‖z‖ * s * Real.exp (|z.re| * s) / Real.sinh s := by gcongr
      _ = ‖z‖ * Real.exp (|z.re| * s) * (s / Real.sinh s) := by ring
      _ ≤ ‖z‖ * Real.exp (|z.re| * s) * ((1 + 2 * s) * Real.exp (-s)) := by gcongr
      _ = ‖z‖ * ((1 + 2 * s) * (Real.exp (|z.re| * s) * Real.exp (-s))) := by ring
      _ ≤ _ := by
          rw [← Real.exp_add]
          gcongr
          nlinarith

end Complex.StateHeight
