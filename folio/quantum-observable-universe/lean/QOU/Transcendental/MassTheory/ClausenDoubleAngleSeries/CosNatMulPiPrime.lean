import QOU.Transcendental.MassTheory.ClausenDoubleAngleSeries.SummableSinTerm

/-!
# `ClausenDoubleAngleSeries`, step 3 of 5: `cos_nat_mul_pi'`

Split from `QOU.Transcendental.MassTheory.ClausenDoubleAngleSeries` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ClausenDoubleAngleSeries.lean`.

Archimedean step: T1 cos_nat_mul_pi'
-/

namespace QOU.Archimedean.ClausenDoubleAngleSeries
open _root_.ClausenFunctionMathlibFiller

open _root_.ClausenFunctionMathlibFiller
open _root_.ClausenFunctionMathlibFiller

/-- `cos(nπ) = (−1)^n`. -/
theorem cos_nat_mul_pi' (n : ℕ) : Real.cos (n * Real.pi) = (-1) ^ n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.cast_succ, add_mul, one_mul, Real.cos_add_pi, ih, pow_succ]
    ring

end QOU.Archimedean.ClausenDoubleAngleSeries
