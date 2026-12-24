import QOU.Core.BondCutSymmetryFibreTowerBound
import QOU.Transcendental.BraidsAndKnots.FuchsianParam.DifferentiableOnCoeff

/-!
# `FuchsianParam`, step 5 of 18: `weighted_le_of_initial`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianParam` so that each module carries one archimedean step.
The file's overview is in `FuchsianParam.lean`. Statement and proof unchanged.

Archimedean step: T3 weighted_le_of_initial
-/

namespace QOU.KZ.FuchsianParam
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence QOU.KZ.FuchsianAnalytic
  QOU.KZ.KZComplex
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]
section Bounds

omit [CompleteSpace R] in
/-- **Majorant step with a prescribed bound** (variant of `bounded_weighted`): beyond the
threshold `k₁`, the weighted coefficients never exceed a bound `D` valid below `k₁`. -/
theorem weighted_le_of_initial (M H : ℕ → R) (h0 : H 0 = 1) (hH : IsFormalGauge M H)
    (C ρ r : ℝ) (hC : 0 ≤ C) (hρ : 0 ≤ ρ) (hr : 0 < r) (hθ : r * ρ < 1)
    (hM : ∀ m, 0 < m → ‖M m‖ ≤ C * ρ ^ m) (k1 : ℕ)
    (hk1 : 4 * ‖M 0‖ + 2 * C * (r * ρ) / (1 - r * ρ) + 1 < k1) (D : ℝ) (hD0 : 0 ≤ D)
    (hDk : ∀ j < k1, ‖H j‖ * r ^ j ≤ D) (k : ℕ) : ‖H k‖ * r ^ k ≤ D := by
  set θ := r * ρ with hθdef
  have hθ0 : 0 ≤ θ := mul_nonneg hr.le hρ
  have h1θ : 0 < 1 - θ := by linarith
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    by_cases hk : k < k1
    · exact hDk k hk
    push_neg at hk
    have hkpos : (0 : ℝ) < k := by
      have : (1 : ℝ) < k1 := by
        have : 0 ≤ 2 * C * θ / (1 - θ) := by positivity
        linarith [norm_nonneg (M 0)]
      exact lt_of_lt_of_le (by linarith) (Nat.cast_le.2 hk)
    have hk0 : 0 < k := by exact_mod_cast hkpos
    have hkbig : 4 * ‖M 0‖ + 2 * C * θ / (1 - θ) ≤ k := by
      have : (k1 : ℝ) ≤ k := Nat.cast_le.2 hk
      linarith
    have hk4 : 4 * ‖M 0‖ ≤ k := by
      have : 0 ≤ 2 * C * θ / (1 - θ) := by positivity
      linarith
    have hkθ : 2 * C * θ / (1 - θ) ≤ k := by linarith [norm_nonneg (M 0)]
    have hest := norm_coeff_le M H h0 hH k hk0 hk4
    have hterm : ∀ j ∈ range k,
        ‖M (k - j)‖ * ‖H j‖ * r ^ k ≤ C * (θ ^ (k - j) * D) := by
      intro j hj
      have hjk := mem_range.1 hj
      have hMj := hM (k - j) (by omega)
      have hrk : r ^ k = r ^ (k - j) * r ^ j := by rw [← pow_add]; congr 1; omega
      calc ‖M (k - j)‖ * ‖H j‖ * r ^ k
          ≤ C * ρ ^ (k - j) * ‖H j‖ * r ^ k := by gcongr
        _ = C * (θ ^ (k - j) * (‖H j‖ * r ^ j)) := by rw [hrk, hθdef, mul_pow]; ring
        _ ≤ C * (θ ^ (k - j) * D) := by gcongr; exact ih j hjk
    have hsum : (k : ℝ) * (‖H k‖ * r ^ k) ≤ 2 * C * D * (θ / (1 - θ)) := by
      calc (k : ℝ) * (‖H k‖ * r ^ k) = ((k : ℝ) * ‖H k‖) * r ^ k := by ring
        _ ≤ (2 * ∑ j ∈ range k, ‖M (k - j)‖ * ‖H j‖) * r ^ k := by gcongr
        _ = 2 * ∑ j ∈ range k, ‖M (k - j)‖ * ‖H j‖ * r ^ k := by rw [mul_assoc, sum_mul]
        _ ≤ 2 * ∑ j ∈ range k, C * (θ ^ (k - j) * D) :=
          mul_le_mul_of_nonneg_left (sum_le_sum hterm) (by norm_num)
        _ = 2 * C * D * ∑ j ∈ range k, θ ^ (k - j) := by
          rw [← mul_sum, ← sum_mul]; ring
        _ ≤ 2 * C * D * (θ / (1 - θ)) := by
          gcongr
          have h1 : θ < 1 := by linarith
          simpa [div_eq_mul_inv] using Hecke.BondCutSymmetryFibreTowerBound.sum_pow_sub_le hθ0 h1
            (sub_pos.mpr h1).ne'.isUnit k
    have : 2 * C * D * (θ / (1 - θ)) ≤ (k : ℝ) * D := by
      have : 2 * C * θ / (1 - θ) * D ≤ (k : ℝ) * D := by gcongr
      calc 2 * C * D * (θ / (1 - θ)) = 2 * C * θ / (1 - θ) * D := by ring
        _ ≤ _ := this
    exact le_of_mul_le_mul_left (hsum.trans this) hkpos

end Bounds
end QOU.KZ.FuchsianParam
