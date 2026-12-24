/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.SeparatedContour.CircleResidues
import QOU.Transcendental.MathlibExt.SeparatedContour.CircleParameter
import QOU.Transcendental.MathlibExt.SeparatedContour.PolarPart

/-!
# The sum of the residues at finitely many moving poles is analytic

The poles may collide. Then no single residue is analytic, but the sum is, because it is a sum of integrals over
fixed circles.

Archimedean step: T3 `analyticAt_sum_residue`
-/

set_option autoImplicit false

open Set Filter Topology Metric

namespace Complex.SeparatedContour

/-- **The sum of the residues at finitely many moving poles** depends analytically on the parameters. -/
theorem analyticAt_sum_residue {ι : Type*} {F : ℂ × ℂ × ℂ → ℂ → ℂ} {x₀ : ℂ × ℂ × ℂ} (W : Finset ι)
    {p : ι → ℂ × ℂ × ℂ → ℂ} (hp : ∀ i ∈ W, ContinuousAt (p i) x₀)
    (hF : ∀ i ∈ W, ∀ᶠ y : (ℂ × ℂ × ℂ) × ℂ in 𝓝 (x₀, p i x₀), (∀ j ∈ W, y.2 ≠ p j y.1) →
      AnalyticAt ℂ (fun y : (ℂ × ℂ × ℂ) × ℂ => F y.1 y.2) y)
    (hm : ∀ᶠ x in 𝓝 x₀, ∀ i ∈ W, MeromorphicAt (F x) (p i x)) :
    AnalyticAt ℂ (fun x => ∑ u ∈ W.image (fun i => p i x), residue (F x) u) x₀ := by
  classical
  set Q := W.image fun i => p i x₀ with hQ
  -- a radius that separates the points of `Q` and stays where `F` is analytic off the poles
  obtain ⟨R, hR, hRF, hRd⟩ : ∃ R > 0, (∀ i ∈ W, ∀ x ∈ ball x₀ (2 * R), ∀ u ∈ ball (p i x₀) (2 * R),
      (∀ j ∈ W, u ≠ p j x) → AnalyticAt ℂ (fun y : (ℂ × ℂ × ℂ) × ℂ => F y.1 y.2) (x, u)) ∧
      ∀ q ∈ Q, ∀ q' ∈ Q, q ≠ q' → 2 * R < dist q q' := by
    have h1 : ∀ᶠ R in 𝓝[>] (0 : ℝ), ∀ i ∈ W, ∀ x ∈ ball x₀ (2 * R), ∀ u ∈ ball (p i x₀) (2 * R),
        (∀ j ∈ W, u ≠ p j x) → AnalyticAt ℂ (fun y : (ℂ × ℂ × ℂ) × ℂ => F y.1 y.2) (x, u) := by
      rw [Filter.eventually_all_finset]
      intro i hi
      obtain ⟨ε, hε, h⟩ := Metric.eventually_nhds_iff_ball.1 (hF i hi)
      filter_upwards [Ioo_mem_nhdsGT (show (0:ℝ) < ε / 2 by positivity)] with R hR x hx u hu
      refine h (x, u) ?_
      rw [mem_ball, Prod.dist_eq]
      exact max_lt ((mem_ball.1 hx).trans (by linarith [hR.2])) ((mem_ball.1 hu).trans (by linarith [hR.2]))
    have h2 : ∀ᶠ R in 𝓝[>] (0 : ℝ), ∀ q ∈ Q, ∀ q' ∈ Q, q ≠ q' → 2 * R < dist q q' := by
      rw [Filter.eventually_all_finset]; intro q _
      rw [Filter.eventually_all_finset]; intro q' _
      by_cases hqq : q = q'
      · exact Eventually.of_forall fun R h => absurd hqq h
      filter_upwards [Ioo_mem_nhdsGT (show (0:ℝ) < dist q q' / 2 from half_pos (dist_pos.2 hqq))] with R hR _
      linarith [hR.2]
    obtain ⟨R, ⟨h, h'⟩, h0⟩ := ((h1.and h2).and self_mem_nhdsWithin).exists
    exact ⟨R, h0, h, h'⟩
  have hnear : ∀ᶠ x in 𝓝 x₀, x ∈ ball x₀ (2 * R) ∧ (∀ i ∈ W, p i x ∈ ball (p i x₀) (R / 2)) ∧
      ∀ i ∈ W, MeromorphicAt (F x) (p i x) := by
    refine Eventually.and (eventually_of_mem (ball_mem_nhds x₀ (by positivity : 0 < 2 * R)) fun _ h => h)
      (Eventually.and ?_ hm)
    rw [Filter.eventually_all_finset]
    exact fun i hi => hp i hi (ball_mem_nhds _ (by positivity))
  have hsum : ∀ᶠ x in 𝓝 x₀, ∑ u ∈ W.image (fun i => p i x), residue (F x) u =
      ∑ q ∈ Q, (2 * Real.pi * I)⁻¹ * ∮ u in C(q, R), F x u := by
    filter_upwards [hnear] with x hx
    obtain ⟨hx0, hxp, hxm⟩ := hx
    set P := W.image fun i => p i x with hP
    have hpart : P = Q.biUnion fun q => P.filter (· ∈ ball q R) := by
      ext u
      simp only [Finset.mem_biUnion, Finset.mem_filter]
      constructor
      · intro hu
        obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hu
        exact ⟨p i x₀, Finset.mem_image_of_mem _ hi, hu, ball_subset_ball (by linarith) (hxp i hi)⟩
      · rintro ⟨_, _, h, _⟩; exact h
    have hdisj : (Q : Set ℂ).PairwiseDisjoint fun q => P.filter (· ∈ ball q R) := by
      intro q hq q' hq' hne
      rw [Function.onFun, Finset.disjoint_left]
      intro u hu hu'
      have h1 := mem_ball.1 (Finset.mem_filter.1 hu).2
      have h2 := mem_ball.1 (Finset.mem_filter.1 hu').2
      have := hRd q hq q' hq' hne
      have := dist_triangle_left q q' u
      linarith
    conv_lhs => rw [hpart]
    rw [Finset.sum_biUnion hdisj]
    refine Finset.sum_congr rfl fun q hq => ?_
    obtain ⟨i, hi, hiq⟩ := Finset.mem_image.1 hq
    have hcirc := circleIntegral_eq_sum_residue (f := F x) (U := ball q (3 / 2 * R)) (c := q) (R := R)
      (P := P.filter (· ∈ ball q R)) hR isOpen_ball (closedBall_subset_ball (by linarith))
      (fun u hu => (Finset.mem_filter.1 hu).2)
      (fun u hu huP => by
        have hne : ∀ j ∈ W, u ≠ p j x := by
          rintro j hj rfl
          have hj' := mem_ball.1 (hxp j hj)
          by_cases hjq : p j x₀ = q
          · exact huP (Finset.mem_filter.2 ⟨Finset.mem_image_of_mem _ hj, by
              rw [← hjq]; exact ball_subset_ball (by linarith) (hxp j hj)⟩)
          · have h1 := hRd _ (Finset.mem_image_of_mem _ hj) q hq hjq
            have h2 := dist_triangle_left (p j x₀) q (p j x)
            have h3 := mem_ball.1 hu
            simp only at h1
            linarith
        have := hRF i hi x hx0 u (by rw [hiq]; exact ball_subset_ball (by linarith) hu) hne
        exact (AnalyticAt.comp (g := fun y : (ℂ × ℂ × ℂ) × ℂ => F y.1 y.2) (f := fun u => (x, u)) this
          (by fun_prop)).differentiableAt)
      (fun u hu => by
        obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 (Finset.mem_filter.1 hu).1
        exact exists_hasPolarPart (hxm j hj))
    rw [hcirc, inv_mul_cancel_left₀ two_pi_I_ne_zero]
  refine AnalyticAt.congr ?_ (hsum.mono fun x h => h.symm)
  refine Finset.analyticAt_fun_sum _ fun q hq => analyticAt_const.mul (analyticAt_circleIntegral hR.le fun u hu => ?_)
  obtain ⟨i, hi, hiq⟩ := Finset.mem_image.1 hq
  have hu' := mem_sphere.1 hu
  refine hRF i hi x₀ (mem_ball_self (by positivity)) u (by rw [mem_ball, hiq, hu']; linarith) fun j hj huj => ?_
  by_cases hjq : p j x₀ = q
  · rw [huj, hjq, dist_self] at hu'; exact hR.ne hu'
  · have h1 := hRd _ (Finset.mem_image_of_mem _ hj) q hq hjq
    simp only at h1
    rw [← huj, hu'] at h1; linarith

end Complex.SeparatedContour
