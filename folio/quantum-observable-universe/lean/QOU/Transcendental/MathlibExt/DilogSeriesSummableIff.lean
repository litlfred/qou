import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.Complex.Basic

/-!
# Where the dilogarithm series converges

The series `∑ z^(k+1) / (k+1)²` of complex numbers is summable exactly on the closed unit disc.

Archimedean step: T3 dilogSeries_summable_iff

## References
- [zagier1986] the dilogarithm
- [leitner2026] prop:upstream-mathlib-additions
-/

set_option autoImplicit false

open Filter Topology

namespace DilogSeriesSummableIff

/-- **The dilogarithm series is summable at `z` iff `‖z‖ ≤ 1`.** -/
-- Ref: [zagier1986]
theorem dilogSeries_summable_iff (z : ℂ) :
    Summable (fun k : ℕ => z ^ (k + 1) / ((k : ℂ) + 1) ^ 2) ↔ ‖z‖ ≤ 1 := by
  have hnorm : ∀ k : ℕ, ‖z ^ (k + 1) / ((k : ℂ) + 1) ^ 2‖ = ‖z‖ ^ (k + 1) / ((k + 1 : ℕ) : ℝ) ^ 2 :=
    fun k => by
      rw [norm_div, norm_pow, norm_pow, show (k : ℂ) + 1 = ((k + 1 : ℕ) : ℂ) by push_cast; rfl,
        Complex.norm_natCast]
  constructor
  · intro h
    by_contra hz
    have h0 := h.tendsto_atTop_zero.norm
    simp only [hnorm, norm_zero] at h0
    have h1 := (tendsto_pow_const_div_const_pow_of_one_lt 2 (not_le.mp hz)).comp
      (tendsto_add_atTop_nat 1)
    have h2 := h0.mul h1
    rw [mul_zero] at h2
    refine one_ne_zero (tendsto_nhds_unique (tendsto_const_nhds (x := (1 : ℝ))) (h2.congr
      fun k => ?_))
    have hz0 : ‖z‖ ^ (k + 1) ≠ 0 := pow_ne_zero _ (by linarith [not_le.mp hz])
    have hk : ((k + 1 : ℕ) : ℝ) ^ 2 ≠ 0 := pow_ne_zero _ (Nat.cast_ne_zero.mpr k.succ_ne_zero)
    simp only [Function.comp_apply]
    rw [div_mul_div_comm, mul_comm, div_self (mul_ne_zero hk hz0)]
  · intro hz
    refine Summable.of_norm_bounded
      ((summable_nat_add_iff 1).mpr (Real.summable_one_div_nat_pow.mpr one_lt_two)) fun k => ?_
    rw [hnorm]
    gcongr
    exact pow_le_one₀ (norm_nonneg z) hz

end DilogSeriesSummableIff
