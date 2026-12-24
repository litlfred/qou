import QOU.Transcendental.MassTheory.SlotSinhHornSplit.OneLeSinhc

/-!
# `SlotSinhHornSplit`, step 2 of 4: `one_sub_exp_pow_eq`

Split from `QOU.Transcendental.MassTheory.SlotSinhHornSplit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `SlotSinhHornSplit.lean`.

Archimedean step: T1 one_sub_exp_pow_eq
-/

set_option autoImplicit false
namespace QOU.Transcendental.SlotSinhHornSplit

open Real Finset QOU.Core.QPochhammerHornSplit

/-- `1 − e^{−2sj} = 2 e^{−sj} sinh(sj)`. -/
theorem one_sub_exp_pow_eq (s : ℝ) (j : ℕ) :
    1 - (Real.exp (-s) ^ 2) ^ j = 2 * Real.exp (-s) ^ j * Real.sinh (s * j) := by
  have ea : Real.exp (-s) ^ j = Real.exp (-(s * j)) := by
    rw [← Real.exp_nat_mul]; congr 1; ring
  have eb : (Real.exp (-s) ^ 2) ^ j = Real.exp (-(s * j)) ^ 2 := by
    rw [← pow_mul, mul_comm, pow_mul, ea]
  rw [ea, eb, Real.sinh_eq]
  have h1 : Real.exp (s * j) * Real.exp (-(s * j)) = 1 := by
    rw [← Real.exp_add]; simp
  nlinarith [h1]

end QOU.Transcendental.SlotSinhHornSplit
