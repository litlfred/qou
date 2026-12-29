import QOU.Transcendental.MathlibExt.GaussianThetaBound
import QOU.Transcendental.MathlibExt.GaussianThetaSum

/-!
# `GaussianThetaBound`, step 2 of 4: `hasSum_int_geometric_ne_zero`

Split from `QOU.Transcendental.MathlibExt.GaussianThetaBound` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasSum_int_geometric_ne_zero
-/


namespace MathlibExt

open Complex Real


/-- The two-sided geometric series over `ℤ` with the `n = 0` term removed:
`∑_{n≠0} q^{|n|} = 2q/(1−q)`. -/
theorem hasSum_int_geometric_ne_zero {q : ℝ} (hq0 : 0 ≤ q) (hq1 : q < 1) :
    HasSum (fun n : ℤ => if n = 0 then (0 : ℝ) else q ^ n.natAbs)
      (2 * q / (1 - q)) := by
  have hne : (1 : ℝ) - q ≠ 0 := by linarith
  have hnat : HasSum (fun n : ℕ => if n = 0 then (0 : ℝ) else q ^ n)
      ((1 - q)⁻¹ - 1) := by
    have h := (hasSum_geometric_of_lt_one hq0 hq1).sub (hasSum_ite_eq (0 : ℕ) (1 : ℝ))
    have heq : (fun n : ℕ => q ^ n - if n = 0 then (1 : ℝ) else 0)
        = fun n : ℕ => if n = 0 then (0 : ℝ) else q ^ n := by
      funext n; by_cases h : n = 0 <;> simp [h]
    rwa [heq] at h
  -- both directions restrict to the same ℕ-series
  have hpos : HasSum
      (fun n : ℕ => (fun m : ℤ => if m = 0 then (0 : ℝ) else q ^ m.natAbs) ((n : ℤ)))
      ((1 - q)⁻¹ - 1) := by
    have heq : (fun n : ℕ =>
          (fun m : ℤ => if m = 0 then (0 : ℝ) else q ^ m.natAbs) ((n : ℤ)))
        = fun n : ℕ => if n = 0 then (0 : ℝ) else q ^ n := by
      funext n; by_cases h : n = 0 <;> simp [h]
    rw [heq]; exact hnat
  have hneg : HasSum
      (fun n : ℕ => (fun m : ℤ => if m = 0 then (0 : ℝ) else q ^ m.natAbs) (-(n : ℤ)))
      ((1 - q)⁻¹ - 1) := by
    have heq : (fun n : ℕ =>
          (fun m : ℤ => if m = 0 then (0 : ℝ) else q ^ m.natAbs) (-(n : ℤ)))
        = fun n : ℕ => if n = 0 then (0 : ℝ) else q ^ n := by
      funext n; by_cases h : n = 0 <;> simp [h]
    rw [heq]; exact hnat
  -- `f` MUST be given explicitly.  Left to unification this one step costs
  -- more than a 1000000-heartbeat budget: `?f ↑n =?= (if ↑n = 0 then ...)` is
  -- a higher-order problem with many solutions, and Lean searches for them.
  have h := HasSum.of_nat_of_neg
    (f := fun m : ℤ => if m = 0 then (0 : ℝ) else q ^ m.natAbs) hpos hneg
  have hz : (fun m : ℤ => if m = 0 then (0 : ℝ) else q ^ m.natAbs) 0 = 0 := by simp
  rw [if_pos rfl] at h
  have hval : ((1 - q)⁻¹ - 1) + ((1 - q)⁻¹ - 1) - (0 : ℝ) = 2 * q / (1 - q) := by
    field_simp
    ring
  rwa [hval] at h


end MathlibExt
