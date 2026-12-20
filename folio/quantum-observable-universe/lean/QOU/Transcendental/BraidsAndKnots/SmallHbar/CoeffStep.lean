import QOU.Transcendental.BraidsAndKnots.SmallHbar.NormMulSubOneLe
import QOU.Transcendental.BraidsAndKnots.KZPentagon

/-!
# `SmallHbar`, step 4 of 12: `coeff_step`

Split from `QOU.Transcendental.BraidsAndKnots.SmallHbar` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 coeff_step
-/

namespace QOU.KZ.SmallHbar
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.AssociatorKZ
section Banach
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

omit [CompleteSpace R] in
/-- One step of the coefficient estimate: for `k ≥ 1`,
`k (1 − 2a) ‖H_k‖ ≤ a ∑_{j<k} ‖H_j‖`. -/
theorem coeff_step (A B : R) (H : ℕ → R) (h0 : H 0 = 1) (hH : IsFormalGauge (kzM0 A B) H)
    {a : ℝ} (hA : ‖A‖ ≤ a) (hB : ‖B‖ ≤ a) (k : ℕ) (hk : 0 < k) :
    (k : ℝ) * (1 - 2 * a) * ‖H k‖ ≤ a * ∑ j ∈ range k, ‖H j‖ := by
  have hrec := ((isFormalGauge_iff _ H h0).1 hH) k hk
  have ha : 0 ≤ a := (norm_nonneg _).trans hA
  have hk1 : (1 : ℝ) ≤ k := by exact_mod_cast hk
  -- lower bound on the indicial operator
  have h1 : ‖(k : R) * H k‖ = k * ‖H k‖ := by
    rw [FuchsianConvergence.natCast_mul_eq_smul, norm_smul, Real.norm_natCast]
  have h2 : ‖(k : R) * H k‖ ≤ ‖indicial A k (H k)‖ + ‖ad A (H k)‖ := by
    unfold indicial
    calc ‖(k : R) * H k‖ = ‖((k : R) * H k - ad A (H k)) + ad A (H k)‖ := by rw [sub_add_cancel]
      _ ≤ _ := norm_add_le _ _
  have h3 := FuchsianConvergence.norm_ad_le A (H k)
  have h4 : ‖indicial A k (H k)‖ ≤ a * ∑ j ∈ range k, ‖H j‖ := by
    rw [show kzM0 A B 0 = A from rfl] at hrec
    rw [hrec]
    refine (norm_sum_le _ _).trans ?_
    rw [mul_sum]
    refine sum_le_sum fun j hj => ?_
    have hj := mem_range.1 hj
    obtain ⟨m, hm⟩ : ∃ m, k - j = m + 1 := ⟨k - j - 1, by omega⟩
    rw [hm]
    simp only [kzM0, neg_mul, norm_neg]
    exact (norm_mul_le _ _).trans (mul_le_mul_of_nonneg_right hB (norm_nonneg _))
  have hHk := norm_nonneg (H k)
  have : (k : ℝ) * ‖H k‖ ≤ a * ∑ j ∈ range k, ‖H j‖ + 2 * a * ‖H k‖ := by
    nlinarith [mul_le_mul_of_nonneg_right hA hHk]
  nlinarith [mul_le_mul_of_nonneg_left hk1 (mul_nonneg (mul_nonneg zero_le_two ha) hHk)]
end Banach
end QOU.KZ.SmallHbar
