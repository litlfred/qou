import QOU.Transcendental.MassTheory.CrewPartialTheta.DualSeries.FourEven

/-!
# Resurgence of partial theta series: the partial theta series and its dual: `EvenPeriodic.four`

A step of `DualSeries`.

Archimedean step: T2 EvenPeriodic.four
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- The cosine transform is again even, periodic, with mean value zero and value zero at `0`. -/
theorem EvenPeriodic.four (h : EvenPeriodic N g) : EvenPeriodic N (four N g) where
  pos := h.pos
  per n := by
    have hN : (N : ℂ) ≠ 0 := by exact_mod_cast h.pos.ne'
    refine Finset.sum_congr rfl fun m _ => ?_
    have : (2 * π * m * (n + N : ℤ) / N : ℂ) = 2 * π * m * n / N + m * (2 * π) := by
      push_cast; field_simp
    rw [this, cos_add_nat_mul_two_pi]
  even := four_even N g
  zero := h.four_zero
  mean := by
    simp only [PartialTheta.four]
    rw [Finset.sum_comm]
    refine Finset.sum_eq_zero fun m hm => ?_
    rw [← Finset.mul_sum]
    rcases Nat.eq_zero_or_pos m with rfl | h0
    · simp [h.zero]
    · rw [sum_cos_eq_zero h0 (Finset.mem_range.1 hm), mul_zero]

end MathlibExt.PartialTheta
