import QOU.Transcendental.MathlibExt.SummatoryContinuation.Cont

/-!
# The continuation agrees with the series

Step of `QOU.Transcendental.MathlibExt.SummatoryContinuation`; bean qou-pddf.

Archimedean step: T2 cont_eq_LSeries
-/

set_option autoImplicit false

namespace SummatoryContinuation

open Filter Topology Asymptotics Set Complex MeasureTheory

/-- Where the series converges absolutely, the continuation is the series. -/
theorem cont_eq_LSeries {f : ℕ → ℂ} {r : ℝ}
    (hO : (fun n : ℕ => ∑ k ∈ Finset.Icc 1 n, f k) =O[atTop] fun n : ℕ => (n : ℝ) ^ r)
    (hr : 0 ≤ r) {s : ℂ} (hs : r < s.re) (hS : LSeriesSummable f s) : cont f s = LSeries f s := by
  rw [LSeries_eq_mul_integral f hr hs hS hO, cont, mellin]
  congr 1
  have h1 : ∀ t : ℝ, (t : ℂ) ^ (-s - 1) • ∑ k ∈ Finset.Icc 1 ⌊t⌋₊, f k
      = (∑ k ∈ Finset.Icc 1 ⌊t⌋₊, f k) * (t : ℂ) ^ (-(s + 1)) := fun t => by
    rw [smul_eq_mul, mul_comm, neg_add']
  simp only [h1]
  refine (setIntegral_eq_of_subset_of_forall_diff_eq_zero measurableSet_Ioi
    (Ici_subset_Ioi.2 (zero_lt_one (α := ℝ))) fun t ht => ?_).trans integral_Ici_eq_integral_Ioi
  have : t < 1 := not_le.1 ht.2
  simp [Nat.floor_eq_zero.2 this]

end SummatoryContinuation
