import QOU.Transcendental.MassTheory.DilogPartBBorelCantelli.BrSNonneg

/-!
# `DilogPartBBorelCantelli`, step 2 of 3: `branch_endpoint_eq`

Split from `QOU.Transcendental.MassTheory.DilogPartBBorelCantelli` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBBorelCantelli.lean`.

Archimedean step: T3 branch_endpoint_eq
-/

namespace QOU.Archimedean
open _root_.DilogPartBBoundarySeed

open Filter Topology

variable {x q : ℝ}
/-- **Branch-index endpoint identity** `x·q^{⌊s⌋} = exp((⌊s⌋ − s)·log q)`.  Since
    `s·log q = log(1/x) = −log x`, we get `x·q^{⌊s⌋} = exp(−s·log q + ⌊s⌋·log q)`. -/
theorem branch_endpoint_eq (hx0 : 0 < x) (hq1 : 1 < q) :
    x * q ^ (Nat.floor (brS x q))
      = Real.exp (((Nat.floor (brS x q) : ℝ) - brS x q) * Real.log q) := by
  have hlogq : 0 < Real.log q := Real.log_pos hq1
  have hlq : Real.log q ≠ 0 := ne_of_gt hlogq
  have hqpos : (0 : ℝ) < q := by linarith
  have hcancel : brS x q * Real.log q = Real.log (1 / x) := by
    unfold brS; field_simp
  have hlogx : Real.log x = - (brS x q * Real.log q) := by
    rw [hcancel, one_div, Real.log_inv, neg_neg]
  calc x * q ^ (Nat.floor (brS x q))
      = Real.exp (Real.log x) * Real.exp (Real.log q) ^ (Nat.floor (brS x q)) := by
        rw [Real.exp_log hx0, Real.exp_log hqpos]
    _ = Real.exp (Real.log x) * Real.exp ((Nat.floor (brS x q) : ℝ) * Real.log q) := by
        rw [← Real.exp_nat_mul]
    _ = Real.exp (Real.log x + (Nat.floor (brS x q) : ℝ) * Real.log q) := by rw [← Real.exp_add]
    _ = Real.exp (((Nat.floor (brS x q) : ℝ) - brS x q) * Real.log q) := by
        rw [hlogx]; congr 1; ring

end QOU.Archimedean
