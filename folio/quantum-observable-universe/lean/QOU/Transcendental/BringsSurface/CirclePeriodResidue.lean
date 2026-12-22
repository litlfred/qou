import Mathlib.Analysis.Complex.CauchyIntegral

/-!
# The period of a meromorphic differential over a circle

Let `f = g + ∑ᵢ cᵢ (z - wᵢ)^(nᵢ)` on a circle, with `g` holomorphic on the disc and every `wᵢ`
inside it. Its period is `2πi` times the sum of the residues, the `cᵢ` with `nᵢ = -1`. This is the
period of the prolonged Seiberg-Witten differential in `conj:mi-sw-abelianisation` for a circle
`γ`: it depends only on the residues at the poles that `γ` encloses.

Archimedean step: the circle integral of a finite principal part plus a holomorphic function.

## References
- [leitner2026] brings-surface/mi-sw-abelianisation
-/

set_option autoImplicit false

open Metric Complex

namespace QOU.Transcendental.BringsSurface

/-- **Residue theorem for finite principal parts on a disc.** -/
-- Ref: [leitner2026] brings-surface/mi-sw-abelianisation
theorem circleIntegral_principal_parts {ι : Type*} (s : Finset ι) (c w : ι → ℂ) (n : ι → ℤ)
    {z₀ : ℂ} {r : ℝ} (hr : 0 < r) (hw : ∀ i ∈ s, w i ∈ ball z₀ r) {g : ℂ → ℂ}
    (hg : DiffContOnCl ℂ g (ball z₀ r)) :
    (∮ z in C(z₀, r), (g z + ∑ i ∈ s, c i * (z - w i) ^ n i)) =
      2 * Real.pi * I * ∑ i ∈ s with n i = -1, c i := by
  have hgi : CircleIntegrable g z₀ r :=
    ContinuousOn.circleIntegrable hr.le (hg.continuousOn_ball.mono sphere_subset_closedBall)
  have hti : ∀ i ∈ s, CircleIntegrable (fun z => c i * (z - w i) ^ n i) z₀ r := by
    intro i hi
    refine ContinuousOn.circleIntegrable hr.le fun z hz => ?_
    have hne : z - w i ≠ 0 := by
      refine sub_ne_zero.mpr fun h => ?_
      have h1 := mem_ball.mp (hw i hi)
      rw [← h, mem_sphere.mp hz] at h1
      exact lt_irrefl _ h1
    exact (continuousAt_const.mul
      ((continuousAt_id.sub continuousAt_const).zpow₀ _ (Or.inl hne))).continuousWithinAt
  have hg0 : (∮ z in C(z₀, r), g z) = 0 :=
    circleIntegral_eq_zero_of_differentiable_on_off_countable hr.le Set.countable_empty
      hg.continuousOn_ball fun z hz => hg.differentiableAt isOpen_ball hz.1
  have hsum : ∀ t ⊆ s, CircleIntegrable (fun z => ∑ i ∈ t, c i * (z - w i) ^ n i) z₀ r ∧
      (∮ z in C(z₀, r), ∑ i ∈ t, c i * (z - w i) ^ n i) =
        ∑ i ∈ t, if n i = -1 then 2 * Real.pi * I * c i else 0 := by
    classical
    intro t
    induction t using Finset.induction_on with
    | empty => intro _; simp [circleIntegral]
    | insert i t hi ih =>
      intro hsub
      obtain ⟨h1, h2⟩ := ih ((Finset.subset_insert i t).trans hsub)
      have his : i ∈ s := hsub (Finset.mem_insert_self i t)
      simp only [Finset.sum_insert hi]
      refine ⟨(hti i his).add h1, ?_⟩
      rw [circleIntegral.integral_add (hti i his) h1, h2, circleIntegral.integral_const_mul]
      congr 1
      split_ifs with h
      · simp only [h, zpow_neg_one]
        rw [circleIntegral.integral_sub_inv_of_mem_ball (hw i his)]; ring
      · rw [circleIntegral.integral_sub_zpow_of_ne h, mul_zero]
  obtain ⟨h1, h2⟩ := hsum s subset_rfl
  rw [circleIntegral.integral_add hgi h1, hg0, h2, zero_add, ← Finset.sum_filter, Finset.mul_sum]

end QOU.Transcendental.BringsSurface
