import QOU.Transcendental.BraidsAndKnots.SmallHbar.CoeffStep
import QOU.Transcendental.BraidsAndKnots.KZPentagon

/-!
# `SmallHbar`, step 5 of 12: `norm_coeff_le_small`

Split from `QOU.Transcendental.BraidsAndKnots.SmallHbar` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 norm_coeff_le_small
-/

namespace QOU.KZ.SmallHbar
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.AssociatorKZ
section Banach
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

omit [CompleteSpace R] in
/-- **Coefficient estimate for small residues.** With `β = a/(1 − 2a)` and `λ = 1 + β`:
`∑_{j ≤ k} ‖H_j‖ ≤ λ^k` and `‖H_{k+1}‖ ≤ β λ^k`. -/
theorem norm_coeff_le_small [NormOneClass R] (A B : R) (H : ℕ → R) (h0 : H 0 = 1)
    (hH : IsFormalGauge (kzM0 A B) H) {a : ℝ} (hA : ‖A‖ ≤ a) (hB : ‖B‖ ≤ a)
    (ha : 2 * a < 1) (k : ℕ) :
    ∑ j ∈ range (k + 1), ‖H j‖ ≤ (1 + a / (1 - 2 * a)) ^ k ∧
      ‖H (k + 1)‖ ≤ a / (1 - 2 * a) * (1 + a / (1 - 2 * a)) ^ k := by
  have ha0 : 0 ≤ a := (norm_nonneg _).trans hA
  have hd : 0 < 1 - 2 * a := by linarith
  set β := a / (1 - 2 * a)
  have hβ : 0 ≤ β := div_nonneg ha0 hd.le
  induction k with
  | zero =>
    have hs : ∑ j ∈ range 1, ‖H j‖ ≤ 1 := by simp [h0]
    refine ⟨by simpa using hs, ?_⟩
    have st := coeff_step A B H h0 hH hA hB 1 one_pos
    simp only [Nat.cast_one, one_mul] at st
    rw [pow_zero, mul_one, le_div_iff₀ hd]
    calc ‖H (0 + 1)‖ * (1 - 2 * a) = (1 - 2 * a) * ‖H 1‖ := by ring
      _ ≤ a * ∑ j ∈ range 1, ‖H j‖ := st
      _ ≤ a * 1 := by gcongr
      _ = a := mul_one a
  | succ k ih =>
    obtain ⟨hS, hh⟩ := ih
    have hS' : ∑ j ∈ range (k + 1 + 1), ‖H j‖ ≤ (1 + β) ^ (k + 1) := by
      rw [sum_range_succ, pow_succ]
      nlinarith [pow_nonneg (show (0 : ℝ) ≤ 1 + β by linarith) k]
    refine ⟨hS', ?_⟩
    have st := coeff_step A B H h0 hH hA hB (k + 2) (by omega)
    have hk1 : (1 : ℝ) ≤ ((k + 2 : ℕ) : ℝ) := by norm_cast; omega
    have hHn := norm_nonneg (H (k + 1 + 1))
    have : (1 - 2 * a) * ‖H (k + 1 + 1)‖ ≤ a * (1 + β) ^ (k + 1) := by
      calc (1 - 2 * a) * ‖H (k + 1 + 1)‖ ≤ ((k + 2 : ℕ) : ℝ) * (1 - 2 * a) * ‖H (k + 2)‖ := by
            nlinarith [mul_nonneg hd.le hHn]
        _ ≤ a * ∑ j ∈ range (k + 2), ‖H j‖ := st
        _ ≤ a * (1 + β) ^ (k + 1) := by gcongr
    rw [show β * (1 + β) ^ (k + 1) = a * (1 + β) ^ (k + 1) / (1 - 2 * a) by
      simp only [β]; ring, le_div_iff₀ hd]
    linarith
end Banach
end QOU.KZ.SmallHbar
