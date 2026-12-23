import QOU.Transcendental.MathlibExt.QEulerSeries.TsumEulerTermShift

/-!
# `QEulerSeries`, step 13 of 21: `pochInf_mul_tsum_recTerm`

One archimedean step per module; the overview is in `QEulerSeries.lean`.

Archimedean step: T2 pochInf_mul_tsum_recTerm
-/

set_option autoImplicit false

namespace MathlibExt.QEulerSeries

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe

variable {A : Type*} [NormedCommRing A] [NormOneClass A]
variable [CompleteSpace A]

/-- **Euler's second series**: `(z;q)_∞ · Σ zⁿ/(q;q)_n = 1` for `‖q‖, ‖z‖ < 1`. -/
theorem pochInf_mul_tsum_recTerm {q z : A} (hq : ‖q‖ < 1) (hz : ‖z‖ < 1) :
    pochInf q z * ∑' n, recTerm q z n = 1 := by
  have hsc : ∀ (c : A) (n : ℕ), recTerm q (z * c) n = c ^ n * recTerm q z n := fun c n => by
    rw [recTerm, recTerm, mul_pow]; ring
  have hN : ∀ N, cPoch q z N * ∑' n, recTerm q z n = ∑' n, (q ^ N) ^ n * recTerm q z n := by
    intro N
    induction N with
    | zero => simp [cPoch]
    | succ N ih =>
      have hz' : ‖z * q ^ N‖ < 1 := by
        refine lt_of_le_of_lt ?_ hz
        clear ih
        induction N with
        | zero => simp
        | succ N ih =>
          rw [pow_succ, ← mul_assoc]
          exact (norm_mul_le _ _).trans ((mul_le_of_le_one_right (norm_nonneg _) hq.le).trans ih)
      have h := tsum_recTerm_shift hq hz'
      simp only [hsc, mul_assoc z, ← pow_succ] at h
      rw [cPoch_succ, mul_right_comm, ih, ← h]; ring
  have h1 := (tendsto_cPoch hq z).mul_const (∑' n, recTerm q z n)
  simp only [hN] at h1
  have h2 := tendsto_scaled hq (summable_recTerm hq hz)
  have h3 : recTerm q z 0 = 1 := by simp [recTerm, qPoch]
  rw [h3] at h2
  exact tendsto_nhds_unique h1 h2

end MathlibExt.QEulerSeries
