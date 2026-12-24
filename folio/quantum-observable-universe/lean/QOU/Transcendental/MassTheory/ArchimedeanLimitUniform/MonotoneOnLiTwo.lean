import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit
import Mathlib.Topology.Algebra.InfiniteSum.Order

/-!
# `Li₂` is increasing on `[0, 1]`

Bean `qou-03lh`. Every term `xⁿ/n²` is.
-/

set_option autoImplicit false

namespace QOU.Archimedean

open _root_.QPochhammer

/-- `Li₂` is monotone on the closed unit interval. -/
-- Ref: [leitner2026] thm:dilogarithm-archimedean-limit
theorem monotoneOn_LiTwo : MonotoneOn LiTwo (Set.Icc 0 1) := by
  have hs : Summable fun k : ℕ => (1 : ℝ) / ((k : ℝ) + 1) ^ 2 := by
    have h := (summable_nat_add_iff 1).2 (Real.summable_one_div_nat_pow.2 one_lt_two)
    simpa using h
  have hx : ∀ x ∈ Set.Icc (0 : ℝ) 1, Summable fun k : ℕ => x ^ (k + 1) / ((k : ℝ) + 1) ^ 2 := by
    intro x hx
    refine Summable.of_nonneg_of_le (fun k => ?_) (fun k => ?_) hs
    · have h0 : 0 ≤ x ^ (k + 1) := pow_nonneg hx.1 _
      positivity
    · exact div_le_div_of_nonneg_right (pow_le_one₀ hx.1 hx.2) (by positivity)
  intro x hx0 y hy0 hxy
  exact (hx x hx0).tsum_le_tsum
    (fun k => div_le_div_of_nonneg_right (pow_le_pow_left₀ hx0.1 hxy _) (by positivity)) (hx y hy0)

end QOU.Archimedean
