import QOU.Transcendental.QCalculus.FigureEightResurgence.HasSumSinhRatio
import QOU.Transcendental.MathlibExt.Polylog.Clausen.SummableClausenTwo
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# The hyperbolic integral of the Clausen function

One step of the chain in `FigureEightResurgence.lean`.

Integrate the Fourier series of `hasSum_sinh_ratio` term by term: `∫₀^∞ ds/(π²n² + s²) = 1/(2n)`.

Archimedean step: T3 integral_sinh_ratio
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- `∫₀^∞ (1 − 2x − sinh(s(1 − 2x))/sinh s) ds/s² = Cl₂(2πx)/π`. -/
theorem integral_sinh_ratio {x : ℝ} (hx0 : 0 ≤ x) (hx1 : x < 1) :
    ∫ s in Ioi (0 : ℝ), (1 - 2 * x - Real.sinh (s * (1 - 2 * x)) / Real.sinh s) / s ^ 2 =
      Polylog.Clausen.clausenTwo (2 * Real.pi * x) / Real.pi := by
  have hpi := Real.pi_pos
  let c : ℕ → ℝ := fun n => 2 * Real.sin (2 * Real.pi * n * x) / (Real.pi * n)
  let f : ℕ → ℝ → ℝ := fun n s => c n * (Real.pi ^ 2 * n ^ 2 + s ^ 2)⁻¹
  have c0 : c 0 = 0 := by simp [c]
  -- the elementary integral
  have base : ∀ n : ℕ, 0 < n → IntegrableOn (fun s : ℝ => (Real.pi ^ 2 * n ^ 2 + s ^ 2)⁻¹) (Ioi 0) ∧
      ∫ s in Ioi (0 : ℝ), (Real.pi ^ 2 * n ^ 2 + s ^ 2)⁻¹ = 1 / (2 * n) := by
    intro n hn
    have hn' : (0 : ℝ) < n := by exact_mod_cast hn
    have a : 0 < Real.pi * n := by positivity
    have e : ∀ s : ℝ, (Real.pi ^ 2 * n ^ 2 + s ^ 2)⁻¹ =
        ((Real.pi * n) ^ 2)⁻¹ * (1 + ((Real.pi * n)⁻¹ * s) ^ 2)⁻¹ := fun s => by
      rw [← mul_inv]; congr 1; field_simp
    have i : IntegrableOn (fun s : ℝ => (1 + ((Real.pi * n)⁻¹ * s) ^ 2)⁻¹) (Ioi 0) :=
      (integrable_inv_one_add_sq.comp_mul_left' (inv_pos.2 a).ne').integrableOn
    simp only [e]
    refine ⟨i.const_mul _, ?_⟩
    rw [integral_const_mul, integral_comp_mul_left_Ioi (fun s => (1 + s ^ 2)⁻¹) 0 (inv_pos.2 a),
      mul_zero, integral_Ioi_inv_one_add_sq, Real.arctan_zero, smul_eq_mul]
    field_simp; ring
  have hint : ∀ n, IntegrableOn (f n) (Ioi 0) := fun n => by
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · simp only [f, c0, zero_mul]; exact integrableOn_zero
    · exact (base n hn).1.const_mul _
  have val : ∀ n, ∫ s in Ioi (0 : ℝ), f n s = (Real.sin (n * (2 * Real.pi * x)) / (n : ℝ) ^ 2) / Real.pi := by
    intro n
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · simp [f, c0]
    · simp only [f]
      rw [integral_const_mul, (base n hn).2]
      have hn' : (n : ℝ) ≠ 0 := by positivity
      simp only [c]
      rw [show 2 * Real.pi * n * x = n * (2 * Real.pi * x) by ring]
      field_simp
  have nrmv : ∀ n, ∫ s in Ioi (0 : ℝ), ‖f n s‖ ≤ 1 / (n : ℝ) ^ 2 := by
    intro n
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · simp [f, c0]
    · have hn' : (0 : ℝ) < n := by exact_mod_cast hn
      have e : ∀ s, ‖f n s‖ = |c n| * (Real.pi ^ 2 * n ^ 2 + s ^ 2)⁻¹ := fun s => by
        simp only [f]; rw [norm_mul, Real.norm_eq_abs, Real.norm_of_nonneg (by positivity)]
      simp only [e]
      rw [integral_const_mul, (base n hn).2]
      have : |c n| ≤ 2 / (1 * n) := by
        simp only [c]
        rw [abs_div, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2), abs_of_pos (by positivity : 0 < Real.pi * n)]
        have h1 := Real.abs_sin_le_one (2 * Real.pi * n * x)
        have h2 := Real.pi_gt_three
        exact div_le_div₀ (by norm_num) (by linarith) (by positivity) (by gcongr; linarith)
      calc _ ≤ 2 / (1 * (n : ℝ)) * (1 / (2 * n)) := by gcongr
        _ = _ := by field_simp
  have key := hasSum_integral_of_summable_integral_norm hint
    ((Real.summable_one_div_nat_pow.2 (by norm_num : 1 < 2)).of_nonneg_of_le
      (fun n => integral_nonneg fun s => norm_nonneg _) nrmv)
  have lhs : ∫ s in Ioi (0 : ℝ), ∑' n, f n s =
      ∫ s in Ioi (0 : ℝ), (1 - 2 * x - Real.sinh (s * (1 - 2 * x)) / Real.sinh s) / s ^ 2 := by
    refine setIntegral_congr_fun measurableSet_Ioi fun s hs => ?_
    have hs' : (0 : ℝ) < s := hs
    refine (((hasSum_sinh_ratio hs' hx0 hx1).div_const (s ^ 2)).congr_fun fun n => ?_).tsum_eq
    simp only [f, c]
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · simp
    have hn' : (0 : ℝ) < n := by exact_mod_cast hn
    field_simp
  rw [← lhs, ← key.tsum_eq, tsum_congr val, tsum_div_const]
  rfl

end QOU.QCalculus.FigureEightResurgence
