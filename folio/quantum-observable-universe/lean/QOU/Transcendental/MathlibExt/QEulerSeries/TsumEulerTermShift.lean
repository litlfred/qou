import QOU.Transcendental.MathlibExt.QEulerSeries.TsumRecTermShift

/-!
# `QEulerSeries`, step 12 of 21: `tsum_eulerTerm_shift`

One archimedean step per module; the overview is in `QEulerSeries.lean`.

Archimedean step: T2 tsum_eulerTerm_shift
-/

set_option autoImplicit false

namespace MathlibExt.QEulerSeries

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe

variable {A : Type*} [NormedCommRing A]
variable [CompleteSpace A]

/-- `Σ (−1)ⁿ q^{n(n−1)/2} zⁿ/(q;q)_n = (1 − z) Σ (−1)ⁿ q^{n(n−1)/2} (zq)ⁿ/(q;q)_n`. -/
theorem tsum_eulerTerm_shift {q : A} (hq : ‖q‖ < 1) (z : A) :
    ∑' n, eulerTerm q z n = (1 - z) * ∑' n, eulerTerm q (z * q) n := by
  have hsc : ∀ (c : A) (n : ℕ), eulerTerm q (z * c) n = c ^ n * eulerTerm q z n := fun c n => by
    rw [eulerTerm, eulerTerm, mul_pow]; ring
  have hs := (summable_eulerTerm hq z).of_norm
  have hs' := (summable_eulerTerm hq (z * q)).of_norm
  have h1 : ∑' n, (eulerTerm q z n - eulerTerm q (z * q) n) =
      -z * ∑' n, eulerTerm q (z * q) n := by
    rw [(hs.sub hs').tsum_eq_zero_add, ← hs'.tsum_mul_left]
    simp only [hsc, pow_zero, one_mul, sub_self, zero_add]
    refine tsum_congr fun n => ?_
    linear_combination eulerTerm_step hq z n
  rw [hs.tsum_sub hs'] at h1
  linear_combination h1

end MathlibExt.QEulerSeries
