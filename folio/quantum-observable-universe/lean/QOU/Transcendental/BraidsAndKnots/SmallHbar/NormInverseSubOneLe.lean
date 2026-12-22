import QOU.Transcendental.BraidsAndKnots.SmallHbar.NormExpSubOneLe
import QOU.Transcendental.BraidsAndKnots.KZPentagon

/-!
# `SmallHbar`, step 2 of 12: `norm_inverse_sub_one_le`

Split from `QOU.Transcendental.BraidsAndKnots.SmallHbar` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 norm_inverse_sub_one_le
-/

namespace QOU.KZ.SmallHbar
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.AssociatorKZ
section Banach
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

omit [NormedAlgebra ℝ R] in
/-- **Inverse near `1`.** If `‖u − 1‖ < 1` then `u` is a unit and
`‖u⁻¹ − 1‖ ≤ ‖u − 1‖ / (1 − ‖u − 1‖)`. -/
theorem norm_inverse_sub_one_le (u : R) (h : ‖u - 1‖ < 1) :
    IsUnit u ∧ ‖Ring.inverse u - 1‖ ≤ ‖u - 1‖ / (1 - ‖u - 1‖) := by
  set t := 1 - u with ht
  have htn : ‖t‖ < 1 := by rw [ht, norm_sub_rev]; exact h
  have hu : u = 1 - t := by rw [ht]; abel
  set s := ∑' i : ℕ, t ^ i
  have h1 : s * u = 1 := by rw [hu]; exact geom_series_mul_neg t htn
  have h2 : u * s = 1 := by rw [hu]; exact mul_neg_geom_series t htn
  have hunit : IsUnit u := ⟨⟨u, s, h2, h1⟩, rfl⟩
  refine ⟨hunit, ?_⟩
  have hinv : Ring.inverse u = s := Ring.inverse_unit ⟨u, s, h2, h1⟩
  have hsum := summable_geometric_of_norm_lt_one htn
  have hsn : Summable fun i : ℕ => ‖t‖ ^ (i + 1) :=
    (summable_nat_add_iff 1).2 (summable_geometric_of_lt_one (norm_nonneg _) htn)
  rw [hinv, show s = ∑' i : ℕ, t ^ i from rfl, hsum.tsum_eq_zero_add, pow_zero,
    add_sub_cancel_left, show ‖u - 1‖ = ‖t‖ by rw [ht, norm_sub_rev]]
  calc ‖∑' i : ℕ, t ^ (i + 1)‖ ≤ ∑' i : ℕ, ‖t‖ ^ (i + 1) :=
        (norm_tsum_le_tsum_norm (Summable.of_nonneg_of_le (fun _ => norm_nonneg _)
          (fun i => norm_pow_le' t i.succ_pos) hsn)).trans
          (Summable.tsum_le_tsum (fun i => norm_pow_le' t i.succ_pos)
            (Summable.of_nonneg_of_le (fun _ => norm_nonneg _)
              (fun i => norm_pow_le' t i.succ_pos) hsn) hsn)
    _ = ‖t‖ / (1 - ‖t‖) := by
        simp only [pow_succ, tsum_mul_right, tsum_geometric_of_lt_one (norm_nonneg _) htn]
        rw [div_eq_inv_mul]
end Banach
end QOU.KZ.SmallHbar
