import QOU.Transcendental.MassTheory.CrewPartialTheta.BorelFormula.FiveHalvesSplit

/-!
# Resurgence of partial theta series: the explicit Borel transform

A step of `Theorem12`.

Archimedean step: T2 hasSum_borel
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum MathlibExt.PartialTheta
open scoped Real

namespace QOU.MassTheory.CrewPartialTheta

variable {M k₁ k₂ : ℕ} {c : ℝ}

/-- The explicit formula of the source for the Borel transform `G_f`. -/
theorem hasSum_borel (h0 : 0 < k₁) (h1 : k₁ < k₂) (h2 : 2 * k₂ < M) {b : ℕ} (hb : 0 < b) {p : ℂ}
    (hp : p.re < b * π ^ 2 / M ^ 2) :
    HasSum (fun l : ℕ => 3 * π * c / (M ^ 2 * b) * (l * ftilde M k₁ k₂ l /
      (l ^ 2 * π ^ 2 / M ^ 2 - p / b) ^ (5 / 2 : ℂ))) (borelFn M b (ggen M k₁ k₂ c) p) := by
  have hM : 0 < M := by omega
  have hMr : (0 : ℝ) < M := by exact_mod_cast hM
  have hbr : (0 : ℝ) < b := by exact_mod_cast hb
  have hπ := Real.pi_pos
  have hMc : (M : ℂ) ≠ 0 := by exact_mod_cast hM.ne'
  have hbc : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  have hpc : (π : ℂ) ≠ 0 := by exact_mod_cast hπ.ne'
  have hs := summable_borel hM hb (ggen M k₁ k₂ c) p
  rw [borelFn_eq]
  refine hs.hasSum.congr_fun fun l => ?_
  rcases Nat.eq_zero_or_pos l with rfl | hl
  · simp [medCoeff]
  have hlr : (1 : ℝ) ≤ l := by exact_mod_cast hl
  have hl0 : (0 : ℝ) < l := by linarith
  have hlc : (l : ℂ) ≠ 0 := by exact_mod_cast hl.ne'
  have hP : 0 < pole M b l := pole_pos hM hb hl
  have hPc : (pole M b l : ℂ) ≠ 0 := by exact_mod_cast hP.ne'
  have hre : 0 < (1 - p / pole M b l).re := by
    rw [sub_re, one_re, div_ofReal_re, sub_pos, div_lt_one hP]
    refine hp.trans_le ?_
    rw [pole]
    have : 1 ≤ (l : ℝ) ^ 2 := one_le_pow₀ hlr
    refine div_le_div_of_nonneg_right ?_ (by positivity)
    nlinarith [mul_le_mul_of_nonneg_left this (by positivity : (0 : ℝ) ≤ b * π ^ 2)]
  set A : ℝ := (l * π / M) ^ 2 with hA
  have e1 : (l ^ 2 * π ^ 2 / M ^ 2 - p / b : ℂ) = A * (1 - p / pole M b l) := by
    rw [hA, pole]; push_cast; field_simp
  have e2 : A ^ (5 / 2 : ℝ) = (l * π / M) ^ 5 := by
    rw [hA, ← Real.rpow_natCast, ← Real.rpow_natCast, ← Real.rpow_mul (by positivity)]; norm_num
  have e3 : (1 - p / pole M b l) ^ ((-(5 / 2) : ℝ) : ℂ) =
      ((1 - p / pole M b l) ^ (5 / 2 : ℂ))⁻¹ := by rw [← cpow_neg]; push_cast; rfl
  rw [e1, five_halves_split (by positivity) _ hre, e2, e3, medCoeff, four_ggen h0 h1 h2]
  generalize ((1 - p / pole M b l) ^ (5 / 2 : ℂ))  = W
  rcases eq_or_ne W 0 with rfl | hW
  · simp
  rw [pole]; push_cast; field_simp; ring

end QOU.MassTheory.CrewPartialTheta
