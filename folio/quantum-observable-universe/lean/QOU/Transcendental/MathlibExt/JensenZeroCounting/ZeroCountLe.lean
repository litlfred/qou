import QOU.Transcendental.MathlibExt.JensenZeroCounting.JensenEntireLe
import Mathlib.Analysis.Complex.JensenFormula
import Mathlib.Analysis.Complex.ValueDistribution.CountingFunction
import Mathlib.Analysis.SpecialFunctions.Integrability.LogMeromorphic

/-!
# `JensenZeroCounting`, step 5 of 5: `zero_count_le`

Split from `QOU.Transcendental.MathlibExt.JensenZeroCounting` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 zero_count_le
-/


open Real Metric Set Function

namespace JensenZeroCounting


/-- **The zero-counting bound.** Let `f` be entire with `f 0 ≠ 0`, `r > 0`, and
`‖f z‖ ≤ M` (with `1 ≤ M`) on `‖z‖ = 2r`. Then the number of zeros of `f` in `‖z‖ ≤ r`,
counted with multiplicity, `n(r) = ∑ᶠ u, ord_u f`, satisfies
`n(r) · log 2 ≤ log M − log ‖f 0‖`. -/
theorem zero_count_le {f : ℂ → ℂ} (hf : Differentiable ℂ f) (hf0 : f 0 ≠ 0) {r M : ℝ}
    (hr : 0 < r) (hM : 1 ≤ M) (hbound : ∀ z ∈ sphere (0 : ℂ) (2 * r), ‖f z‖ ≤ M) :
    (∑ᶠ u, (MeromorphicOn.divisor f (closedBall 0 r) u : ℝ)) * log 2
      ≤ log M - log ‖f 0‖ := by
  have hR : (2 * r) ≠ 0 := by positivity
  have habs : |2 * r| = 2 * r := abs_of_pos (by positivity)
  have hJ := jensen_entire_le hf hf0 hR hM (by rwa [habs])
  rw [habs] at hJ
  refine le_trans ?_ hJ
  set Dr := MeromorphicOn.divisor f (closedBall (0 : ℂ) r)
  set D := MeromorphicOn.divisor f (closedBall (0 : ℂ) (2 * r))
  have hanD : AnalyticOnNhd ℂ f (closedBall 0 (2 * r)) := fun z _ => hf.analyticAt z
  have hsub : closedBall (0 : ℂ) r ⊆ closedBall 0 (2 * r) :=
    closedBall_subset_closedBall (by linarith)
  -- `Dr` is the restriction of `D`.
  have hDr_in : ∀ u ∈ closedBall (0 : ℂ) r, Dr u = D u := by
    intro u hur
    simp only [Dr, D]
    rw [← MeromorphicOn.divisor_restrict hanD.meromorphicOn hsub,
      Function.locallyFinsuppWithin.restrict_apply, if_pos hur]
  have hDr_out : ∀ u ∉ closedBall (0 : ℂ) r, Dr u = 0 := by
    intro u hur
    by_contra hne
    exact hur (Dr.supportWithinDomain hne)
  have hDnn : ∀ u, (0 : ℝ) ≤ D u := fun u => by
    exact_mod_cast MeromorphicOn.AnalyticOnNhd.divisor_nonneg hanD u
  have hfin : D.support.Finite := D.finiteSupport (isCompact_closedBall 0 _)
  have hsubD : (fun u => (D u : ℝ) * log (2 * r * ‖u‖⁻¹)).support ⊆ hfin.toFinset := by
    intro u hu; simp only [Set.Finite.coe_toFinset, mem_support]; intro h; simp_all
  have hsubDr : (fun u => (Dr u : ℝ)).support ⊆ hfin.toFinset := by
    intro u hu
    simp only [Set.Finite.coe_toFinset, mem_support] at hu ⊢
    by_cases hur : u ∈ closedBall (0 : ℂ) r
    · rwa [hDr_in u hur, Int.cast_ne_zero] at hu
    · exact absurd (by simp [hDr_out u hur]) hu
  rw [finsum_eq_sum_of_support_subset _ hsubD, finsum_eq_sum_of_support_subset _ hsubDr,
    Finset.sum_mul]
  refine Finset.sum_le_sum fun u hu => ?_
  have hu' : u ∈ D.support := by simpa using hu
  have huball : u ∈ closedBall (0 : ℂ) (2 * r) := D.supportWithinDomain hu'
  rw [mem_closedBall, dist_zero_right] at huball
  by_cases hur : u ∈ closedBall (0 : ℂ) r
  · rw [hDr_in u hur]
    rw [mem_closedBall, dist_zero_right] at hur
    refine mul_le_mul_of_nonneg_left ?_ (hDnn u)
    by_cases hu0 : u = 0
    · -- `u = 0` is not in the support since `f 0 ≠ 0`.
      exfalso
      exact hu' (by rw [hu0]; exact divisor_eq_zero_of_ne_zero hanD (by simp; positivity) hf0)
    · have hn : 0 < ‖u‖ := norm_pos_iff.mpr hu0
      apply log_le_log (by norm_num)
      rw [le_mul_inv_iff₀ hn]
      linarith
  · rw [hDr_out u hur, Int.cast_zero, zero_mul]
    refine mul_nonneg (hDnn u) (log_nonneg ?_)
    by_cases hu0 : u = 0
    · exact absurd (hu0 ▸ mem_closedBall_self hr.le) hur
    · rw [le_mul_inv_iff₀ (norm_pos_iff.mpr hu0)]
      linarith


end JensenZeroCounting
