import QOU.Core.BondCutSymmetryFibreTowerBound
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence.NormCoeffLe
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence

/-!
# `FuchsianConvergence`, step 4 of 6: `bounded_weighted`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianConvergence` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 bounded_weighted
-/

namespace QOU.KZ.FuchsianConvergence

open Finset QOU.KZ.FuchsianFormal

variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R]

/-- **Boundedness of the weighted coefficients** `‖H_k‖ r^k` when `‖M_m‖ ≤ C ρ^m` and
`r ρ < 1`. -/
theorem bounded_weighted (M H : ℕ → R) (h0 : H 0 = 1) (hH : IsFormalGauge M H)
    (C ρ r : ℝ) (hC : 0 ≤ C) (hρ : 0 ≤ ρ) (hr : 0 < r) (hθ : r * ρ < 1)
    (hM : ∀ m, 0 < m → ‖M m‖ ≤ C * ρ ^ m) :
    ∃ D, ∀ k, ‖H k‖ * r ^ k ≤ D := by
  set θ := r * ρ with hθdef
  have hθ0 : 0 ≤ θ := mul_nonneg hr.le hρ
  have h1θ : 0 < 1 - θ := by linarith
  obtain ⟨k1, hk1⟩ := exists_nat_gt (4 * ‖M 0‖ + 2 * C * θ / (1 - θ) + 1)
  set D := ∑ j ∈ range k1, ‖H j‖ * r ^ j with hD
  have hDnn : 0 ≤ D := sum_nonneg fun j _ => by positivity
  refine ⟨D, fun k => ?_⟩
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    by_cases hk : k < k1
    · exact single_le_sum (f := fun j => ‖H j‖ * r ^ j) (fun j _ => by positivity)
        (mem_range.2 hk)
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
    -- weight everything by r^k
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

end QOU.KZ.FuchsianConvergence
