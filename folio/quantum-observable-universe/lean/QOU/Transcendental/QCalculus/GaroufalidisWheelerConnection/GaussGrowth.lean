import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.SummableGaussInt

/-!
# `GaroufalidisWheelerConnection`, step 13 of 111: `gauss_growth`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 gauss_growth
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerConnection

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerFigureEight MathlibExt.QEulerSeries
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_half e_int e_ne_zero e_one)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_mul_q
  jacobiTheta_one)
open QOU.Core.QGammaTower (qPoch)
open QOU.Core.QPochhammerConvolution

/-- growth of an entire series with Gaussian coefficients at `ρ^{-2m} R` -/
theorem gauss_growth {ρ C A R : ℝ} (h0 : 0 < ρ) (h1 : ρ < 1) (hC : 0 ≤ C) (hA : 1 ≤ A) (hR : 1 ≤ R) :
    ∃ D : ℝ, 0 ≤ D ∧ ∀ (a : ℕ → ℂ), (∀ k, ‖a k‖ ≤ C * (ρ ^ (k ^ 2) * A ^ k)) →
      ∀ (m : ℕ) (y : ℂ), ‖y‖ * ρ ^ (2 * m) ≤ R →
      Summable (fun k => ‖a k * y ^ k‖) ∧
        ‖∑' k, a k * y ^ k‖ * ρ ^ (m ^ 2) ≤ D * (A * R) ^ m := by
  have hAR : 1 ≤ A * R := by nlinarith
  have hAR0 : 0 < A * R := by linarith
  have hS := summable_gauss_int h0 h1 hAR0
  refine ⟨C * ∑' j : ℤ, ρ ^ (j.natAbs ^ 2) * (A * R) ^ j.natAbs, ?_, fun a ha m y hy => ?_⟩
  · exact mul_nonneg hC (tsum_nonneg fun j => by positivity)
  set g : ℤ → ℝ := fun j => ρ ^ (j.natAbs ^ 2) * (A * R) ^ j.natAbs with hg
  have hinj : Function.Injective fun k : ℕ => (k : ℤ) - m := fun a b h => by simpa using h
  have hgs : Summable fun k : ℕ => g ((k : ℤ) - m) := hS.comp_injective hinj
  have hterm : ∀ k, ‖a k * y ^ k‖ * ρ ^ (m ^ 2) ≤ C * (A * R) ^ m * g ((k : ℤ) - m) := by
    intro k
    have e1 : k ^ 2 + m ^ 2 = 2 * m * k + ((k : ℤ) - m).natAbs ^ 2 := by
      zify; rw [sq_abs]; ring
    have e2 : k ≤ m + ((k : ℤ) - m).natAbs := by omega
    have hy' : (‖y‖ * ρ ^ (2 * m)) ^ k ≤ R ^ k := pow_le_pow_left₀ (by positivity) hy k
    calc ‖a k * y ^ k‖ * ρ ^ (m ^ 2) = ‖a k‖ * ‖y‖ ^ k * ρ ^ (m ^ 2) := by rw [norm_mul, norm_pow]
      _ ≤ C * (ρ ^ (k ^ 2) * A ^ k) * ‖y‖ ^ k * ρ ^ (m ^ 2) := by gcongr; exact ha k
      _ = C * A ^ k * (ρ ^ (k ^ 2 + m ^ 2) * ‖y‖ ^ k) := by rw [pow_add]; ring
      _ = C * A ^ k * ρ ^ (((k : ℤ) - m).natAbs ^ 2) * (‖y‖ * ρ ^ (2 * m)) ^ k := by
          rw [e1, pow_add, mul_pow, ← pow_mul]; ring
      _ ≤ C * A ^ k * ρ ^ (((k : ℤ) - m).natAbs ^ 2) * R ^ k := by gcongr
      _ = C * ρ ^ (((k : ℤ) - m).natAbs ^ 2) * (A * R) ^ k := by rw [mul_pow]; ring
      _ ≤ C * ρ ^ (((k : ℤ) - m).natAbs ^ 2) * (A * R) ^ (m + ((k : ℤ) - m).natAbs) := by
          gcongr; try exact hAR
      _ = _ := by rw [pow_add]; simp only [hg]; ring
  have hs' : Summable fun k => ‖a k * y ^ k‖ * ρ ^ (m ^ 2) :=
    Summable.of_nonneg_of_le (fun k => by positivity) hterm (hgs.mul_left _)
  have hpos : ρ ^ (m ^ 2) ≠ 0 := by positivity
  have hs : Summable fun k => ‖a k * y ^ k‖ := by
    exact (summable_mul_right_iff hpos).1 hs'
  refine ⟨hs, ?_⟩
  have b1 : ‖∑' k, a k * y ^ k‖ ≤ ∑' k, ‖a k * y ^ k‖ := norm_tsum_le_tsum_norm hs
  have b2 : (∑' k, ‖a k * y ^ k‖) * ρ ^ (m ^ 2) = ∑' k, ‖a k * y ^ k‖ * ρ ^ (m ^ 2) :=
    tsum_mul_right.symm
  have b3 : ∑' k, ‖a k * y ^ k‖ * ρ ^ (m ^ 2) ≤ ∑' k : ℕ, C * (A * R) ^ m * g ((k : ℤ) - m) :=
    hs'.tsum_le_tsum hterm (hgs.mul_left _)
  have b4 : ∑' k : ℕ, C * (A * R) ^ m * g ((k : ℤ) - m) =
      C * (A * R) ^ m * ∑' k : ℕ, g ((k : ℤ) - m) := tsum_mul_left
  have b5 : ∑' k : ℕ, g ((k : ℤ) - m) ≤ ∑' j, g j :=
    hgs.tsum_le_tsum_of_inj _ hinj (fun c _ => by simp only [hg]; positivity) (fun _ => le_rfl) hS
  have b6 := mul_le_mul_of_nonneg_right b1 (by positivity : 0 ≤ ρ ^ (m ^ 2))
  have b7 := mul_le_mul_of_nonneg_left b5 (by positivity : 0 ≤ C * (A * R) ^ m)
  have b8 : C * (A * R) ^ m * ∑' j, g j = C * (∑' j, g j) * (A * R) ^ m := by ring
  linarith

end QOU.QCalculus.GaroufalidisWheelerConnection
