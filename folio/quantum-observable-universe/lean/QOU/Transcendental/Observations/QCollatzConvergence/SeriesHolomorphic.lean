import QOU.Transcendental.Observations.QCollatzConvergence.SeriesBound
import Mathlib.Analysis.Complex.LocallyUniformLimit

/-!
# The backward series is holomorphic on the inner region

Near each point of the region the series is dominated by one geometric series.

Archimedean step: T2 `differentiableOn_series`.
-/

open Complex Filter Topology

namespace QOU.Transcendental.Observations.QCollatz

/-- The backward series is holomorphic on the inner region. -/
theorem differentiableOn_series (w : ℕ → Bool) {S : ℂ → ℂ} (hS : Differentiable ℂ S) :
    DifferentiableOn ℂ (fun q => ∑' k, term w S k q) U := by
  intro q hq
  obtain ⟨ρ, hρ0, hρ1, h1, h2⟩ : ∃ ρ : ℝ, 0 ≤ ρ ∧ ρ < 1 ∧ ‖q + 1‖ < ρ ∧
      ‖q + 1‖ < ρ * ‖q ^ 2 + q + 1‖ := by
    obtain ⟨h1, h2⟩ := hq
    have h0 : 0 < ‖q ^ 2 + q + 1‖ := (norm_nonneg _).trans_lt h2
    have hm : max ‖q + 1‖ (‖q + 1‖ / ‖q ^ 2 + q + 1‖) < 1 :=
      max_lt h1 ((div_lt_one h0).2 h2)
    obtain ⟨ρ, hρ, hρ1⟩ := exists_between hm
    have a := (le_max_left _ _).trans_lt hρ
    have b := (le_max_right _ _).trans_lt hρ
    exact ⟨ρ, (norm_nonneg _).trans a.le, hρ1, a, (div_lt_iff₀ h0).1 b⟩
  have h0 : 0 < ‖q ^ 2 + q + 1‖ := (norm_nonneg _).trans_lt hq.2
  obtain ⟨B, hB⟩ := exists_gt (‖S q‖ / ‖q ^ 2 + q + 1‖)
  have hB0 : 0 ≤ B := (div_nonneg (norm_nonneg _) (norm_nonneg _)).trans hB.le
  have hSc := hS.continuous
  let V : Set ℂ := U ∩ ({z | ‖z + 1‖ < ρ} ∩ ({z | ‖z + 1‖ < ρ * ‖z ^ 2 + z + 1‖} ∩
    {z | ‖S z‖ < B * ‖z ^ 2 + z + 1‖}))
  have hV : IsOpen V := inner_region.1.inter ((isOpen_lt (by fun_prop) (by fun_prop)).inter
    ((isOpen_lt (by fun_prop) (by fun_prop)).inter (isOpen_lt (by fun_prop) (by fun_prop))))
  have hqV : q ∈ V := ⟨hq, h1, h2, (div_lt_iff₀ h0).1 hB⟩
  have := differentiableOn_tsum_of_summable_norm (F := fun k q => term w S k q)
    (u := fun k => B * ρ ^ k) (U := V)
    ((summable_geometric_of_lt_one hρ0 hρ1).mul_left B) (fun k => ?_) hV
    (fun k z hz => (series_bound ((norm_nonneg _).trans_lt hz.1.2) hz.2.1.le
      hz.2.2.1.le).2 S k B hB0 hz.2.2.2.le)
  · exact (this.differentiableAt (hV.mem_nhds hqV)).differentiableWithinAt
  · have hne : ∀ z ∈ V, z ^ 2 + z + 1 ≠ 0 := fun z hz => inner_region.2.2.2 z hz.1
    have hg : ∀ i, DifferentiableOn ℂ (fun z => g w i z) V := by
      intro i; unfold g; split_ifs
      · exact DifferentiableOn.div (by fun_prop) (by fun_prop) hne
      · fun_prop
    unfold term
    refine DifferentiableOn.mul ?_ (DifferentiableOn.fun_finsetProd fun i _ => hg i)
    split_ifs
    · exact DifferentiableOn.div hS.neg.differentiableOn (by fun_prop) hne
    · fun_prop

end QOU.Transcendental.Observations.QCollatz
