import QOU.Transcendental.MathlibExt.QEulerSeries.PochInfMulTsumRecTerm

/-!
# `QEulerSeries`, step 14 of 21: `pochInf_eq_tsum_eulerTerm`

One archimedean step per module; the overview is in `QEulerSeries.lean`.

Archimedean step: T2 pochInf_eq_tsum_eulerTerm
-/

set_option autoImplicit false

namespace MathlibExt.QEulerSeries

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe

variable {A : Type*} [NormedCommRing A] [NormOneClass A]
variable [CompleteSpace A]

/-- **Euler's first series**: `(z;q)_∞ = Σ (−1)ⁿ q^{n(n−1)/2} zⁿ/(q;q)_n` for `‖q‖ < 1`, all `z`. -/
theorem pochInf_eq_tsum_eulerTerm {q : A} (hq : ‖q‖ < 1) (z : A) :
    pochInf q z = ∑' n, eulerTerm q z n := by
  have hsc : ∀ (c : A) (n : ℕ), eulerTerm q (z * c) n = c ^ n * eulerTerm q z n := fun c n => by
    rw [eulerTerm, eulerTerm, mul_pow]; ring
  have hN : ∀ N, ∑' n, eulerTerm q z n = cPoch q z N * ∑' n, (q ^ N) ^ n * eulerTerm q z n := by
    intro N
    induction N with
    | zero => simp [cPoch]
    | succ N ih =>
      have h := tsum_eulerTerm_shift hq (z * q ^ N)
      simp only [hsc, mul_assoc z, ← pow_succ] at h
      rw [cPoch_succ, ih, h]; ring
  have h2 := tendsto_scaled hq (summable_eulerTerm hq z)
  have h3 : eulerTerm q z 0 = 1 := by simp [eulerTerm, qPoch, tri]
  rw [h3] at h2
  have h1 := (tendsto_cPoch hq z).mul h2
  simp only [← hN, mul_one] at h1
  exact tendsto_nhds_unique h1 tendsto_const_nhds

end MathlibExt.QEulerSeries
