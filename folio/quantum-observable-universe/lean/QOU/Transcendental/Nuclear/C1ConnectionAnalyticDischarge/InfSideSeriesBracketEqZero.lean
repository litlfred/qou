import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.InfSideDenNeZero

/-!
# `C1ConnectionAnalyticDischarge`, step 13 of 33: `infSideSeries_bracket_eq_zero`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 infSideSeries_bracket_eq_zero
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

namespace QOU.QBeta.C1Analytic

/-- **Exact analytic `∞`-side operator bracket (`qou-c1ln` Row 4a):**
For `1 < ‖p‖`, `T² p³ = p² - 1`, and **every** `u : ℂ`, `infSideSeries p T` solves
`(T² / p) (p⁴ - u²) H(u p⁻²) = (p² - 1) T u H(u p⁻¹) + (p² - 1) H(u)`. -/
theorem infSideSeries_bracket_eq_zero {p T : ℂ} (hp : 1 < ‖p‖)
    (hT : T ^ 2 * p ^ 3 = p ^ 2 - 1) (u : ℂ) :
    (T ^ 2 / p) * (p ^ 4 - u ^ 2) * infSideSeries p T (u * (p⁻¹) ^ 2) =
      (p ^ 2 - 1) * T * u * infSideSeries p T (u * p⁻¹) +
        (p ^ 2 - 1) * infSideSeries p T u := by
  have hp0 : p ≠ 0 := by intro h; rw [h, norm_zero] at hp; linarith
  have hp2 : p ^ 2 ≠ 1 := by
    intro h1
    have hn : ‖p ^ 2‖ = 1 := by rw [h1, norm_one]
    rw [norm_pow] at hn; nlinarith
  set h : ℕ → ℂ := infSideCoeff p T
  have hs2 : Summable (fun k => h k * (u * (p⁻¹) ^ 2) ^ k) := summable_infSideCoeff p T hp hp2 _
  have hs1 : Summable (fun k => h k * (u * p⁻¹) ^ k) := summable_infSideCoeff p T hp hp2 _
  have hs0 : Summable (fun k => h k * u ^ k) := summable_infSideCoeff p T hp hp2 _
  have hhead2 := tsum_eq_zero_one_add hs2
  have hhead1 := hs1.tsum_eq_zero_add
  have hhead0 := tsum_eq_zero_one_add hs0
  have hh0 : h 0 = 1 := rfl
  have hh1_eq : (T ^ 2 * p ^ 3 * (p⁻¹) ^ 2 - (p ^ 2 - 1)) * h 1 - (p ^ 2 - 1) * T = 0 := by
    have hden1 : T ^ 2 * p ^ 3 * (p⁻¹) ^ 2 - (p ^ 2 - 1) = infSideDen p T 1 := by
      unfold infSideDen; rw [Ring.inverse_eq_inv']; ring
    have hden1_ne : infSideDen p T 1 ≠ 0 := infSideDen_ne_zero hp hT (le_refl 1)
    have hr1 : h 1 = (-T * (1 - p ^ 2)) / infSideDen p T 1 := by
      show infSideCoeff p T 1 = _
      rw [infSideCoeff, Ring.inverse_eq_inv', div_eq_mul_inv]
    rw [hden1, hr1, mul_div_cancel₀ _ hden1_ne]
    ring
  have hA : T ^ 2 * p ^ 3 * (∑' k : ℕ, h (k + 2) * (u * (p⁻¹) ^ 2) ^ (k + 2)) =
      ∑' k : ℕ, T ^ 2 * p ^ 3 * (p⁻¹) ^ (2 * (k + 2)) * h (k + 2) * u ^ (k + 2) := by
    rw [← tsum_mul_left]
    refine tsum_congr fun k => ?_
    rw [mul_pow, ← pow_mul]
    ring
  have hB : T ^ 2 / p * u ^ 2 * (∑' k : ℕ, h k * (u * (p⁻¹) ^ 2) ^ k) =
      ∑' k : ℕ, T ^ 2 / p * (p⁻¹) ^ (2 * k) * h k * u ^ (k + 2) := by
    rw [← tsum_mul_left]
    refine tsum_congr fun k => ?_
    rw [mul_pow, ← pow_mul, pow_add u k 2]
    ring
  have hC : (p ^ 2 - 1) * T * u * (∑' k : ℕ, h (k + 1) * (u * p⁻¹) ^ (k + 1)) =
      ∑' k : ℕ, (p ^ 2 - 1) * T * (p⁻¹) ^ (k + 1) * h (k + 1) * u ^ (k + 2) := by
    rw [← tsum_mul_left]
    refine tsum_congr fun k => ?_
    rw [mul_pow, pow_add u k 2, pow_add u k 1]
    ring
  have hD : (p ^ 2 - 1) * (∑' k : ℕ, h (k + 2) * u ^ (k + 2)) =
      ∑' k : ℕ, (p ^ 2 - 1) * h (k + 2) * u ^ (k + 2) := by
    rw [← tsum_mul_left]
    exact tsum_congr fun k => by ring
  have hsA : Summable (fun k : ℕ =>
      T ^ 2 * p ^ 3 * (p⁻¹) ^ (2 * (k + 2)) * h (k + 2) * u ^ (k + 2)) := by
    have := ((summable_nat_add_iff 2).mpr hs2).mul_left (T ^ 2 * p ^ 3)
    refine this.congr fun k => ?_
    rw [mul_pow, ← pow_mul]; ring
  have hsB : Summable (fun k : ℕ => T ^ 2 / p * (p⁻¹) ^ (2 * k) * h k * u ^ (k + 2)) := by
    have := hs2.mul_left (T ^ 2 / p * u ^ 2)
    refine this.congr fun k => ?_
    rw [mul_pow, ← pow_mul, pow_add u k 2]; ring
  have hsC : Summable (fun k : ℕ =>
      (p ^ 2 - 1) * T * (p⁻¹) ^ (k + 1) * h (k + 1) * u ^ (k + 2)) := by
    have := ((summable_nat_add_iff 1).mpr hs1).mul_left ((p ^ 2 - 1) * T * u)
    refine this.congr fun k => ?_
    rw [mul_pow, pow_add u k 2, pow_add u k 1]; ring
  have hsD : Summable (fun k : ℕ => (p ^ 2 - 1) * h (k + 2) * u ^ (k + 2)) := by
    have := ((summable_nat_add_iff 2).mpr hs0).mul_left (p ^ 2 - 1)
    exact this.congr fun k => by ring
  have htail : (∑' k : ℕ, T ^ 2 * p ^ 3 * (p⁻¹) ^ (2 * (k + 2)) * h (k + 2) * u ^ (k + 2)) -
      (∑' k : ℕ, T ^ 2 / p * (p⁻¹) ^ (2 * k) * h k * u ^ (k + 2)) -
      (∑' k : ℕ, (p ^ 2 - 1) * T * (p⁻¹) ^ (k + 1) * h (k + 1) * u ^ (k + 2)) -
      (∑' k : ℕ, (p ^ 2 - 1) * h (k + 2) * u ^ (k + 2)) = 0 := by
    rw [← hsA.tsum_sub hsB, ← (hsA.sub hsB).tsum_sub hsC, ← ((hsA.sub hsB).sub hsC).tsum_sub hsD]
    have hzero : ∀ k : ℕ,
        T ^ 2 * p ^ 3 * (p⁻¹) ^ (2 * (k + 2)) * h (k + 2) * u ^ (k + 2) -
          T ^ 2 / p * (p⁻¹) ^ (2 * k) * h k * u ^ (k + 2) -
          (p ^ 2 - 1) * T * (p⁻¹) ^ (k + 1) * h (k + 1) * u ^ (k + 2) -
          (p ^ 2 - 1) * h (k + 2) * u ^ (k + 2) = 0 := by
      intro k
      have hk0 := infSideCoeff_infCoeffAt_eq_zero p T k (infSideDen_ne_zero hp hT (by omega)).isUnit
      unfold infCoeffAt at hk0
      simp only [Ring.inverse_eq_inv'] at hk0
      linear_combination hk0 * u ^ (k + 2)
    rw [tsum_congr hzero, tsum_zero]
  rw [← sub_eq_zero]
  change (T ^ 2 / p) * (p ^ 4 - u ^ 2) * (∑' k, h k * (u * (p⁻¹) ^ 2) ^ k) -
    ((p ^ 2 - 1) * T * u * (∑' k, h k * (u * p⁻¹) ^ k) + (p ^ 2 - 1) * (∑' k, h k * u ^ k)) = 0
  have hsplit_lhs : (T ^ 2 / p) * (p ^ 4 - u ^ 2) * (∑' k, h k * (u * (p⁻¹) ^ 2) ^ k) =
      T ^ 2 * p ^ 3 * (∑' k, h k * (u * (p⁻¹) ^ 2) ^ k) -
        T ^ 2 / p * u ^ 2 * (∑' k, h k * (u * (p⁻¹) ^ 2) ^ k) := by
    field_simp
  rw [hsplit_lhs, hB, hhead2, hhead1, hhead0, hh0]
  simp only [pow_zero, pow_one, mul_one]
  have hexp : T ^ 2 * p ^ 3 * (1 + h 1 * (u * (p⁻¹) ^ 2) +
        ∑' k : ℕ, h (k + 2) * (u * (p⁻¹) ^ 2) ^ (k + 2)) -
      (∑' k : ℕ, T ^ 2 / p * (p⁻¹) ^ (2 * k) * h k * u ^ (k + 2)) -
      ((p ^ 2 - 1) * T * u * (1 + ∑' k : ℕ, h (k + 1) * (u * p⁻¹) ^ (k + 1)) +
        (p ^ 2 - 1) * (1 + h 1 * u + ∑' k : ℕ, h (k + 2) * u ^ (k + 2))) =
      (T ^ 2 * p ^ 3 - (p ^ 2 - 1)) +
        ((T ^ 2 * p ^ 3 * (p⁻¹) ^ 2 - (p ^ 2 - 1)) * h 1 - (p ^ 2 - 1) * T) * u +
        (T ^ 2 * p ^ 3 * (∑' k : ℕ, h (k + 2) * (u * (p⁻¹) ^ 2) ^ (k + 2)) -
          (∑' k : ℕ, T ^ 2 / p * (p⁻¹) ^ (2 * k) * h k * u ^ (k + 2)) -
          (p ^ 2 - 1) * T * u * (∑' k : ℕ, h (k + 1) * (u * p⁻¹) ^ (k + 1)) -
          (p ^ 2 - 1) * (∑' k : ℕ, h (k + 2) * u ^ (k + 2))) := by ring
  rw [hexp, sub_eq_zero.mpr hT, hh1_eq, zero_mul, add_zero, zero_add, hA, hC, hD, htail]

end QOU.QBeta.C1Analytic
