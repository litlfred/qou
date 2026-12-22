import QOU.Transcendental.MathlibExt.HadamardZeroFree.ExistsEntireLog
import Mathlib.Analysis.Complex.HasPrimitives
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Analytic.Uniqueness
import Mathlib.Algebra.Polynomial.BigOperators
import QOU.Transcendental.MathlibExt.BorelCaratheodory
import QOU.Transcendental.MathlibExt.BorelCaratheodory.NormLeOfReLe
import QOU.Transcendental.MathlibExt.HadamardFactorization
import QOU.Transcendental.MathlibExt.HadamardFactorization.HadamardFactorization

/-!
# `HadamardZeroFree`, step 4 of 5: `exists_norm_le_of_norm_exp_le`

Split from `QOU.Transcendental.MathlibExt.HadamardZeroFree` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exists_norm_le_of_norm_exp_le
-/


open Complex Metric Set Filter Topology
open scoped NNReal ENNReal Real

namespace HadamardZeroFree


/-! ## Growth transfer via Borel–Carathéodory -/

/-- If `‖exp (h z)‖ ≤ A exp (C ‖z‖^ρ)` for an entire `h`, then `h` has polynomial growth
`‖h z‖ ≤ K (1 + ‖z‖)^ρ`. -/
theorem exists_norm_le_of_norm_exp_le {h : ℂ → ℂ} (hh : Differentiable ℂ h) {ρ A C : ℝ}
    (hρ : 0 ≤ ρ) (hC : 0 < C) (hA : 0 < A)
    (hb : ∀ z, ‖Complex.exp (h z)‖ ≤ A * Real.exp (C * ‖z‖ ^ ρ)) :
    ∃ K : ℝ, ∀ z, ‖h z‖ ≤ K * (1 + ‖z‖) ^ ρ := by
  have hre : ∀ w, (h w).re ≤ Real.log A + C * ‖w‖ ^ ρ := by
    intro w
    have := hb w
    rw [Complex.norm_exp, ← Real.exp_log hA, ← Real.exp_add] at this
    exact Real.exp_le_exp.mp this
  have h0re : -(h 0).re ≤ ‖h 0‖ := (abs_le.mp (Complex.abs_re_le_norm (h 0))).1 |> fun h => by
    linarith
  refine ⟨2 * |Real.log A| + 2 * C * 2 ^ ρ + 3 * ‖h 0‖ + 2, fun z => ?_⟩
  set r : ℝ := 1 + ‖z‖ with hr
  have hr1 : 1 ≤ r := by have := norm_nonneg z; linarith
  set R : ℝ := 2 * r with hR
  set M : ℝ := |Real.log A| + C * R ^ ρ + ‖h 0‖ + 1 with hM
  have hRpos : 0 < R := by linarith
  have hMpos : 0 < M := by
    have : 0 ≤ C * R ^ ρ := mul_nonneg hC.le (Real.rpow_nonneg hRpos.le _)
    have := abs_nonneg (Real.log A); have := norm_nonneg (h 0); linarith
  have hreF : ∀ w ∈ ball (0 : ℂ) R, (h w - h 0).re ≤ M := by
    intro w hw
    have hw' : ‖w‖ < R := by simpa using hw
    have hpow : ‖w‖ ^ ρ ≤ R ^ ρ := Real.rpow_le_rpow (norm_nonneg _) hw'.le hρ
    have := hre w
    have := mul_le_mul_of_nonneg_left hpow hC.le
    have := le_abs_self (Real.log A)
    rw [Complex.sub_re]
    linarith
  have hBC := BorelCaratheodory.norm_le_of_re_le (R := R) (M := M) (r := r)
    (f := fun w => h w - h 0) hRpos hMpos (by linarith) (hh.sub_const _).differentiableOn
    (sub_self _) hreF (show ‖z‖ ≤ r by linarith)
  have hRr : R - r = r := by rw [hR]; ring
  rw [hRr, mul_div_assoc, div_self (by linarith), mul_one] at hBC
  have htri : ‖h z‖ ≤ ‖h z - h 0‖ + ‖h 0‖ := by
    have := norm_add_le (h z - h 0) (h 0); simpa using this
  have hRρ : R ^ ρ = 2 ^ ρ * r ^ ρ := Real.mul_rpow (by norm_num) (by linarith)
  have hrρ : 1 ≤ r ^ ρ := Real.one_le_rpow hr1 hρ
  have h2ρ : 0 ≤ C * 2 ^ ρ := mul_nonneg hC.le (Real.rpow_nonneg (by norm_num) _)
  have hla := abs_nonneg (Real.log A)
  have hh0 := norm_nonneg (h 0)
  rw [hM, hRρ] at hBC
  nlinarith [mul_nonneg (by linarith : (0:ℝ) ≤ 2 * |Real.log A| + 3 * ‖h 0‖ + 2)
    (by linarith : (0:ℝ) ≤ r ^ ρ - 1)]


end HadamardZeroFree
