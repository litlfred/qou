import QOU.Transcendental.MassTheory.QWalkHeatKernel.HasSumExpMulExp

/-!
# `QWalkHeatKernel`, step 2 of 8: `hasSum_diag`

Split from `QOU.Transcendental.MassTheory.QWalkHeatKernel` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QWalkHeatKernel.lean`.

Archimedean step: T2 hasSum_diag
-/

set_option autoImplicit false
open scoped Nat
namespace QOU.Transcendental.MassTheory.QWalkHeatKernel

/-- The diagonal regrouping of the double exponential series: for each `n : ℤ`,
the fibre sum along `j − k = n` is summable, and the fibre sums add up to `eᵃ eᵇ`. -/
theorem hasSum_diag (a b : ℝ) :
    HasSum (fun n : ℤ => ∑' m : ℕ,
        a ^ (m + n.toNat) / ((m + n.toNat) ! : ℝ) * (b ^ (m + (-n).toNat) / ((m + (-n).toNat) ! : ℝ)))
      (Real.exp a * Real.exp b) ∧
    ∀ n : ℤ, Summable (fun m : ℕ =>
        a ^ (m + n.toNat) / ((m + n.toNat) ! : ℝ) * (b ^ (m + (-n).toNat) / ((m + (-n).toNat) ! : ℝ))) := by
  have h := (diagEquiv.symm.hasSum_iff).2 (hasSum_exp_mul_exp a b)
  refine ⟨h.prod_fiberwise fun n => (h.summable.prod_factor n).hasSum, fun n => ?_⟩
  exact h.summable.prod_factor n

end QOU.Transcendental.MassTheory.QWalkHeatKernel
