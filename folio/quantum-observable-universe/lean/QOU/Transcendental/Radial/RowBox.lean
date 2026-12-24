import QOU.Transcendental.Radial.RowLemmaTwo
import QOU.Transcendental.Radial.PositivePart
import Mathlib.Algebra.Order.Group.Int

/-!
# A row of the ball profile over a wide box

For `0 < c < R`, the sum of `max(R − √(c² + (s n + ε)²), 0)` over any integer interval `A < n ≤ B`
containing the chord equals `(1/s)·∫_{−R}^{R} max(R − √(c² + t²), 0)` minus the `P₂` boundary term, up
to `min(s²/(3R) + s²/(3c), s)`: the positive part vanishes off the chord, and `row_em`,
`row_em2` give the two remainders.

Archimedean step: T3 row_box
-/

open Real Finset MeasureTheory intervalIntegral QOU.EulerMaclaurin

namespace QOU.Radial



set_option maxHeartbeats 2000000 in
/-- **A row of the ball profile over a wide box**, both remainders. -/
theorem row_box (R c s ε : ℝ) (A B : ℤ) (hc : 0 < c) (hcR : c < R) (hs : 0 < s)
    (hA : A ≤ ⌊(-Real.sqrt (R ^ 2 - c ^ 2) - ε) / s⌋)
    (hB : ⌊(Real.sqrt (R ^ 2 - c ^ 2) - ε) / s⌋ ≤ B) :
    |∑ n ∈ Ioc A B, max (R - Real.sqrt (c ^ 2 + (s * n + ε) ^ 2)) 0 -
      (1 / s) * (∫ t in -R..R, max (R - Real.sqrt (c ^ 2 + t ^ 2)) 0) +
      s * Real.sqrt (R ^ 2 - c ^ 2) / (2 * R) *
        (Pk 2 ((Real.sqrt (R ^ 2 - c ^ 2) - ε) / s) + Pk 2 ((-Real.sqrt (R ^ 2 - c ^ 2) - ε) / s))| ≤
      min (s ^ 2 / (3 * R) + s ^ 2 / (3 * c)) s := by
  have sum_cut : ∀ (R c s ε : ℝ) (hs : 0 < s) (hc : 0 ≤ c) (hcR : c ≤ R) (A B : ℤ) (hA : A ≤ ⌊(-Real.sqrt (R ^ 2 - c ^ 2) - ε) / s⌋) (hB : ⌊(Real.sqrt (R ^ 2 - c ^ 2) - ε) / s⌋ ≤ B), ∑ n ∈ Ioc A B, max (R - Real.sqrt (c ^ 2 + (s * n + ε) ^ 2)) 0 = ∑ n ∈ Ioc ⌊(-Real.sqrt (R ^ 2 - c ^ 2) - ε) / s⌋ ⌊(Real.sqrt (R ^ 2 - c ^ 2) - ε) / s⌋, (R - Real.sqrt (c ^ 2 + (s * n + ε) ^ 2)) := by
    intro R c s ε hs hc hcR A B hA hB
    set X := Real.sqrt (R ^ 2 - c ^ 2) with hX
    have hX0 : 0 ≤ X := Real.sqrt_nonneg _
    have hX2 : X ^ 2 = R ^ 2 - c ^ 2 := Real.sq_sqrt (by nlinarith)
    have hR0 : 0 ≤ R := hc.trans hcR
    set a := ⌊(-X - ε) / s⌋
    set b := ⌊(X - ε) / s⌋
    have hsub : Ioc a b ⊆ Ioc A B := by
      intro n hn; simp only [mem_Ioc] at hn ⊢; omega
    rw [← Finset.sum_subset hsub]
    · refine sum_congr rfl fun n hn => max_eq_left ?_
      simp only [mem_Ioc] at hn
      have h1 : (-X - ε) / s < n := by
        have := Int.lt_floor_add_one ((-X - ε) / s)
        have h2 : (a : ℝ) + 1 ≤ n := by exact_mod_cast hn.1
        linarith
      have h2 : (n : ℝ) ≤ (X - ε) / s := (Int.cast_le.2 hn.2).trans (Int.floor_le _)
      rw [div_lt_iff₀ hs] at h1
      rw [le_div_iff₀ hs] at h2
      have : (s * n + ε) ^ 2 ≤ X ^ 2 := by nlinarith
      rw [sub_nonneg]
      calc Real.sqrt (c ^ 2 + (s * n + ε) ^ 2) ≤ Real.sqrt (R ^ 2) :=
            Real.sqrt_le_sqrt (by linarith)
        _ = R := Real.sqrt_sq hR0
    · intro n _ hn
      simp only [mem_Ioc, not_and_or, not_lt, not_le] at hn
      have hsq : X ^ 2 ≤ (s * n + ε) ^ 2 := by
        rcases hn with h | h
        · have h2 : (n : ℝ) ≤ (-X - ε) / s := (Int.cast_le.2 h).trans (Int.floor_le _)
          rw [le_div_iff₀ hs] at h2; nlinarith
        · have := Int.lt_floor_add_one ((X - ε) / s)
          have h2 : (b : ℝ) + 1 ≤ n := by exact_mod_cast h
          have h3 : (X - ε) / s < n := by linarith
          rw [div_lt_iff₀ hs] at h3; nlinarith
      apply max_eq_right
      rw [sub_nonpos]
      calc R = Real.sqrt (R ^ 2) := (Real.sqrt_sq hR0).symm
        _ ≤ _ := Real.sqrt_le_sqrt (by linarith)
  have hX : Real.sqrt (R ^ 2 - c ^ 2) ≤ R := by
    calc Real.sqrt (R ^ 2 - c ^ 2) ≤ Real.sqrt (R ^ 2) := Real.sqrt_le_sqrt (by nlinarith)
      _ = R := Real.sqrt_sq (by linarith)
  rw [sum_cut R c s ε hs hc.le hcR.le A B hA hB,
    integral_pos_part R c R hc.le hcR.le hX]
  exact le_min (QOU.RowLemma.row_em R c s ε hc hcR hs) (row_em2 R c s ε hc hcR hs)

end QOU.Radial
