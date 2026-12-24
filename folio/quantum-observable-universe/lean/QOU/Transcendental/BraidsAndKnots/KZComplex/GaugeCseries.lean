import QOU.Transcendental.BraidsAndKnots.KZComplex
import QOU.Transcendental.BraidsAndKnots.AssociatorKZ
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

/-!
# `KZComplex`, step 2 of 11: `gauge_cseries`

Split from `QOU.Transcendental.BraidsAndKnots.KZComplex` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gauge_cseries
-/


namespace QOU.KZ.KZComplex

open Set Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence QOU.KZ.FuchsianAnalytic
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]


/-- `z H'(z) + H(z) A = M(z) H(z)` for complex `z`. -/
theorem gauge_cseries {M H : ℕ → R} {r : ℝ} (hbM : BoundedOn M r) (hbH : BoundedOn H r)
    (hH : IsFormalGauge M H) {z : ℂ} (hz : ‖z‖ < r) :
    (∑' n : ℕ, ((n : ℂ) * z ^ n) • H n) + cseries H z * M 0 = cseries M z * cseries H z := by
  have sH := summable_norm_cseries hbH hz
  have sM := summable_norm_cseries hbM hz
  have sN := summable_norm_n_cseries hbH hz
  have sHA : Summable fun n => ‖z ^ n • (H n * M 0)‖ :=
    Summable.of_nonneg_of_le (fun _ => norm_nonneg _)
      (fun n => by rw [← smul_mul_assoc]; exact norm_mul_le _ _) (sH.mul_right ‖M 0‖)
  unfold cseries
  rw [tsum_mul_tsum_eq_tsum_sum_range_of_summable_norm sM sH, ← sH.of_norm.tsum_mul_right,
    ← sN.of_norm.tsum_add (sH.of_norm.mul_right (M 0))]
  refine tsum_congr fun n => ?_
  have hsum : ∑ k ∈ range (n + 1), z ^ k • M k * z ^ (n - k) • H (n - k)
      = z ^ n • ∑ j ∈ range (n + 1), M (n - j) * H j := by
    rw [smul_sum, ← sum_range_reflect (fun j => z ^ n • (M (n - j) * H j)) (n + 1)]
    refine sum_congr rfl fun k hk => ?_
    have hk := mem_range.1 hk
    have e1 : n + 1 - 1 - k = n - k := by omega
    have e2 : n - (n - k) = k := by omega
    have e3 : k + (n - k) = n := by omega
    simp only [e1, e2]
    rw [smul_mul_smul_comm, ← pow_add, e3]
  rw [hsum, ← hH n, smul_add, smul_mul_assoc]
  congr 1
  rw [natCast_mul_eq_csmul n (H n), smul_smul, mul_comm]

/-- `z^A = exp(log z · A)` with the principal logarithm. -/
noncomputable def cpowA (A : R) (z : ℂ) : R := NormedSpace.exp ℂ (Complex.log z • A)


end QOU.KZ.KZComplex
