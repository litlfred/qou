import QOU.Transcendental.Observations.QCltEsseenCharFun.ComplexMGFEqExpSer
import QOU.Transcendental.Observations.QCltEsseenCharFun
import Mathlib.Probability.Moments.MGFAnalytic
import Mathlib.Probability.Moments.ComplexMGF
import Mathlib.Analysis.Analytic.OfScalars
import QOU.Transcendental.Observations.QCltBerryEsseenCited

/-!
# `QCltEsseenCharFun`, step 12 of 14: `complexMGF_eq_exp_quad`

Split from `QOU.Transcendental.Observations.QCltEsseenCharFun` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 complexMGF_eq_exp_quad
-/


namespace QOU.Observations.QCltEsseenCharFun

open MeasureTheory ProbabilityTheory Filter Topology
open QOU.Observations.QCltBerryEsseenCited
variable {μ : Measure ℝ}

section Identity

open Complex
variable {N D A : ℝ}


/-- **Quadratic part plus a cubic remainder.** For `|z| ≤ 1/(4eDA)`,
`𝔼[e^{zX}] = exp(Var·z²/2 + R)` with `|R| ≤ (N/D)(2eDA|z|)³`. -/
theorem complexMGF_eq_exp_quad [IsProbabilityMeasure μ]
    (hexp : ∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ) (hcent : ∫ x, x ∂μ = 0)
    (hN : 0 < N) (hD : 0 < D) (hA : 0 < A) (hcum : UniformCumulantBound μ N D A) {z : ℂ}
    (hz : ‖z‖ ≤ rad D A / 2) :
    ∃ R : ℂ, complexMGF id μ z = cexp (variance id μ / 2 * z ^ 2 + R) ∧
      ‖R‖ ≤ N / D * (2 * Real.exp 1 * D * A * ‖z‖) ^ 3 := by
  set k := 2 * Real.exp 1 * D * A with hk
  have hkpos : 0 < k := by positivity
  set ρ := k * ‖z‖ with hρ
  have hρ0 : 0 ≤ ρ := by positivity
  have hρ1 : ρ ≤ 1 / 2 := by
    have : k * rad D A = 1 := by rw [hk]; unfold rad; field_simp
    calc ρ ≤ k * (rad D A / 2) := mul_le_mul_of_nonneg_left hz hkpos.le
      _ = 1 / 2 := by rw [mul_div_assoc', this]
  have hzR : z ∈ Metric.ball (0 : ℂ) (rad D A) := by
    rw [Metric.mem_ball, dist_zero_right]; linarith [rad_pos hD hA]
  set f : ℕ → ℂ := fun n => (cc μ n : ℂ) * z ^ n with hf
  have hb : ∀ n, 2 ≤ n → ‖f n‖ ≤ N / (2 * D) * ρ ^ n := fun n hn => by
    rw [hf, norm_mul, Complex.norm_real, Real.norm_eq_abs, norm_pow]
    exact abs_cc_mul_le hD hA hcum hn _ (norm_nonneg _)
  have hgeo := hasSum_geometric_of_lt_one hρ0 (by linarith)
  have hs : Summable f := by
    refine (summable_nat_add_iff 2).1 ?_
    refine Summable.of_norm_bounded ((hgeo.mul_left (N / (2 * D) * ρ ^ 2)).summable) ?_
    intro n
    calc ‖f (n + 2)‖ ≤ N / (2 * D) * ρ ^ (n + 2) := hb _ (by omega)
      _ = N / (2 * D) * ρ ^ 2 * ρ ^ n := by ring
  refine ⟨∑' n, f (n + 3), ?_, ?_⟩
  · rw [complexMGF_eq_exp_ser hexp hD hA hcum hzR, ser_sum_eq, ← hs.sum_add_tsum_nat_add 3]
    congr 1
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, hf, cc_zero, cc_one hexp hcent,
      cc_two hexp hcent]
    push_cast
    ring
  · have hg := hgeo.mul_left (N / (2 * D) * ρ ^ 3)
    refine (tsum_of_norm_bounded hg fun n => ?_).trans ?_
    · calc ‖f (n + 3)‖ ≤ N / (2 * D) * ρ ^ (n + 3) := hb _ (by omega)
        _ = N / (2 * D) * ρ ^ 3 * ρ ^ n := by ring
    · have h2 : (1 - ρ)⁻¹ ≤ 2 := by
        rw [inv_le_comm₀ (by linarith) (by norm_num)]; linarith
      have : 0 ≤ N / (2 * D) * ρ ^ 3 := by positivity
      calc N / (2 * D) * ρ ^ 3 * (1 - ρ)⁻¹ ≤ N / (2 * D) * ρ ^ 3 * 2 :=
            mul_le_mul_of_nonneg_left h2 this
        _ = N / D * ρ ^ 3 := by field_simp


end Identity
end QOU.Observations.QCltEsseenCharFun
