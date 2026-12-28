import MathlibExt.DiagonalOperator.QFourier

/-!
# Convergence of the Sobolev constant of the `q`-Fourier model

Archimedean step: T2 summable_nat
-/

set_option autoImplicit false

namespace MathlibExt.DiagonalOperator.QFourier

/-- The series `Σ 1 / (1 + [n + 1]_q²)` converges: compare it with a geometric series. -/
theorem summable_nat {q : ℝ} (hq : 1 < q) : Summable fun n : ℕ => (1 + qn q (n + 1 : ℕ) ^ 2)⁻¹ := by
  have h0 : 0 < q := by linarith
  refine Summable.of_nonneg_of_le (fun n => by positivity) (fun n => ?_)
    (summable_geometric_of_lt_one (inv_nonneg.mpr (sq_nonneg q)) (inv_lt_one_of_one_lt₀ (by nlinarith : 1 < q ^ 2)))
  rw [inv_pow, ← pow_mul, mul_comm, pow_mul]
  refine inv_anti₀ (by positivity) ?_
  have := pow_le_pow_left₀ (by positivity) (pow_le_qn hq n) 2
  linarith

end MathlibExt.DiagonalOperator.QFourier
