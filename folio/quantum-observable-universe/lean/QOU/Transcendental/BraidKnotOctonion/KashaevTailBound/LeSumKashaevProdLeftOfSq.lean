import QOU.Transcendental.BraidKnotOctonion.KashaevTailBound.LeSumKashaevProdLeft

/-!
# `KashaevTailBound`, step 14 of 22: `le_sum_kashaevProd_left_of_sq`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevTailBound` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevTailBound.lean`.

Archimedean step: T3 le_sum_kashaevProd_left_of_sq
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **The `√N` from below.**  When `√3·π·m² ≤ N` the last term is `≥ e^{−1}`, so
the window sum is at least `e^{−1}·m·g_{k*}`.  Taking `m ≈ √(N/(√3π))` makes
that `≥ c√N·g_{k*}` — the matching side of `sum_kashaevProd_right_le`.

The caller chooses `m`; picking it as an explicit floor-of-a-square-root is
Nat arithmetic that would obscure the one inequality doing the work. -/
theorem le_sum_kashaevProd_left_of_sq {N m : ℕ} (hN : 6 ≤ N) (hm : m ≤ 5 * N / 6)
    (hsq : Real.sqrt 3 * π * (m : ℝ) ^ 2 ≤ N) :
    kashaevProd N (5 * N / 6) * ((m : ℝ) * Real.exp (-1))
      ≤ ∑ d ∈ Finset.range m, kashaevProd N (5 * N / 6 - d) := by
  have hN0 : N ≠ 0 := by omega
  have hpi := Real.pi_pos
  have hNR : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN0
  have hs3 : (0 : ℝ) < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have hmR : (0 : ℝ) ≤ (m : ℝ) := Nat.cast_nonneg m
  refine le_trans ?_ (le_sum_kashaevProd_left hN m hm)
  refine mul_le_mul_of_nonneg_left ?_ (kashaevProd_nonneg N _)
  refine mul_le_mul_of_nonneg_left ?_ hmR
  refine Real.exp_le_exp.mpr ?_
  rw [neg_le_neg_iff, div_le_one hNR]
  have hmm : (m : ℝ) * ((m : ℝ) - 1) ≤ (m : ℝ) ^ 2 := by nlinarith
  nlinarith [mul_le_mul_of_nonneg_left hmm (mul_nonneg hs3.le hpi.le), hsq]

end QOU.Knot.FigureEightVolume
