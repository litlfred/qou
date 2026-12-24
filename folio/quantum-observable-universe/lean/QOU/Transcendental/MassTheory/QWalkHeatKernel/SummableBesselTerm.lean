import QOU.Transcendental.MassTheory.QWalkHeatKernel.HasSumDiag

/-!
# `QWalkHeatKernel`, step 3 of 8: `summable_besselTerm`

Split from `QOU.Transcendental.MassTheory.QWalkHeatKernel` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QWalkHeatKernel.lean`.

Archimedean step: T2 summable_besselTerm
-/

set_option autoImplicit false
open scoped Nat
namespace QOU.Transcendental.MassTheory.QWalkHeatKernel

/-! ## Summability of the Bessel series -/

/-- **The Bessel series converges** for every real `t`. -/
theorem summable_besselTerm (n : ℕ) (t : ℝ) : Summable (besselTerm n t) := by
  have h := (hasSum_diag t t).2 (n : ℤ)
  refine h.congr fun k => ?_
  simp only [Int.toNat_natCast, Int.toNat_neg_natCast, add_zero, besselTerm]
  rw [div_mul_div_comm, ← pow_add, mul_comm ((k + n)! : ℝ)]
  ring_nf

end QOU.Transcendental.MassTheory.QWalkHeatKernel
