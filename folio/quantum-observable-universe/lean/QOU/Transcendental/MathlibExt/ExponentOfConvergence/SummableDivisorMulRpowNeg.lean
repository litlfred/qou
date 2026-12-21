import QOU.Transcendental.MathlibExt.ExponentOfConvergence.CountLeRpow
import QOU.Transcendental.MathlibExt.ExponentOfConvergence

/-!
# `ExponentOfConvergence`, step 5 of 7: `summable_divisor_mul_rpow_neg`

Split from `QOU.Transcendental.MathlibExt.ExponentOfConvergence` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 summable_divisor_mul_rpow_neg
-/

open Real Metric Set Function

namespace ExponentOfConvergence

open JensenZeroCounting
open HadamardFactorization (IsEntireOfOrderLE)

/-- **Exponent of convergence ≤ order (Hadamard PI-4).** If `f` satisfies
`IsEntireOfOrderLE f ρ` with `0 ≤ ρ` and `f 0 ≠ 0`, then for every `σ > ρ`,
`∑_u ord_u(f) · ‖u‖^{−σ}` converges. -/
theorem summable_divisor_mul_rpow_neg {f : ℂ → ℂ} {ρ σ : ℝ} (hf : IsEntireOfOrderLE f ρ)
    (hf0 : f 0 ≠ 0) (hρ : 0 ≤ ρ) (hσ : ρ < σ) :
    Summable fun u : ℂ => (zeroDivisor f u : ℝ) * ‖u‖ ^ (-σ) := by
  have hd : Differentiable ℂ f := hf.1
  obtain ⟨K, hK, hcount⟩ := count_le_rpow hf hf0 hρ
  have hσ0 : 0 < σ := lt_of_le_of_lt hρ hσ
  have hnn : ∀ u : ℂ, (0 : ℝ) ≤ zeroDivisor f u * ‖u‖ ^ (-σ) := fun u =>
    mul_nonneg (zeroDivisor_nonneg hd u) (rpow_nonneg (norm_nonneg _) _)
  -- the finitely many zeros in the unit ball
  set D1 := MeromorphicOn.divisor f (closedBall (0 : ℂ) 1)
  have hfin1 : D1.support.Finite := D1.finiteSupport (isCompact_closedBall 0 _)
  set S1 := ∑ u ∈ hfin1.toFinset, (zeroDivisor f u : ℝ) * ‖u‖ ^ (-σ)
  -- the geometric ratio
  set g := (2 : ℝ) ^ (ρ - σ)
  have hg0 : 0 ≤ g := by positivity
  have hg1 : g < 1 := rpow_lt_one_of_one_lt_of_neg one_lt_two (by linarith)
  have hgeo : Summable fun k : ℕ => g ^ k := summable_geometric_of_lt_one hg0 hg1
  set S2 := K * 2 ^ σ * ∑' k : ℕ, g ^ k
  refine summable_of_sum_le hnn (c := S1 + S2) fun s => ?_
  rw [← Finset.sum_filter_add_sum_filter_not s (fun u => ‖u‖ ≤ 1)]
  refine add_le_add ?_ ?_
  · -- inside the unit ball
    calc ∑ u ∈ s with ‖u‖ ≤ 1, (zeroDivisor f u : ℝ) * ‖u‖ ^ (-σ)
        = ∑ u ∈ (s.filter fun u => ‖u‖ ≤ 1) ∩ hfin1.toFinset,
            (zeroDivisor f u : ℝ) * ‖u‖ ^ (-σ) := by
          refine (Finset.sum_subset Finset.inter_subset_left fun u hu hnot => ?_).symm
          have hu1 : u ∈ closedBall (0 : ℂ) 1 := by
            simpa [mem_closedBall, dist_zero_right] using (Finset.mem_filter.mp hu).2
          have : D1 u = 0 := by
            by_contra h
            exact hnot (Finset.mem_inter.mpr ⟨hu, by simpa using h⟩)
          rw [← divisor_ball_eq hd hu1]
          simp [D1, this]
      _ ≤ S1 := Finset.sum_le_sum_of_subset_of_nonneg Finset.inter_subset_right
          fun u _ _ => hnn u
  · -- outside the unit ball: dyadic shells
    set s2 := s.filter fun u => ¬ ‖u‖ ≤ 1
    have hshell : ∀ u ∈ s2, ∃ k : ℕ, ‖u‖ ≤ 2 ^ k ∧ (2 : ℝ) ^ k ≤ 2 * ‖u‖ := by
      intro u hu
      have hu1 : 1 < ‖u‖ := lt_of_not_ge (Finset.mem_filter.mp hu).2
      obtain ⟨n, hn1, hn2⟩ := exists_nat_pow_near hu1.le one_lt_two
      refine ⟨n + 1, hn2.le, ?_⟩
      rw [pow_succ]; linarith
    choose! kf hkf using hshell
    set T := s2.image kf
    rw [← Finset.sum_fiberwise_of_maps_to (g := kf) (t := T)
      (fun u hu => Finset.mem_image_of_mem kf hu)]
    calc ∑ k ∈ T, ∑ u ∈ s2 with kf u = k, (zeroDivisor f u : ℝ) * ‖u‖ ^ (-σ)
        ≤ ∑ k ∈ T, K * 2 ^ σ * g ^ k := by
          refine Finset.sum_le_sum fun k _ => ?_
          have hk2 : (1 : ℝ) ≤ 2 ^ k := one_le_pow₀ one_le_two
          have h2k : (0 : ℝ) < 2 ^ k := by positivity
          -- each term: ‖u‖^{-σ} ≤ (2^k/2)^{-σ}
          have hterm : ∀ u ∈ s2.filter (fun u => kf u = k),
              (zeroDivisor f u : ℝ) * ‖u‖ ^ (-σ)
                ≤ (zeroDivisor f u : ℝ) * ((2 : ℝ) ^ k / 2) ^ (-σ) := by
            intro u hu
            obtain ⟨hu', rfl⟩ := Finset.mem_filter.mp hu
            refine mul_le_mul_of_nonneg_left ?_ (zeroDivisor_nonneg hd u)
            exact rpow_le_rpow_of_nonpos (by positivity) (by linarith [(hkf u hu').2])
              (by linarith)
          have hball : ∀ u ∈ s2.filter (fun u => kf u = k), u ∈ closedBall (0 : ℂ) (2 ^ k) := by
            intro u hu
            obtain ⟨hu', rfl⟩ := Finset.mem_filter.mp hu
            simpa [mem_closedBall, dist_zero_right] using (hkf u hu').1
          calc ∑ u ∈ s2 with kf u = k, (zeroDivisor f u : ℝ) * ‖u‖ ^ (-σ)
              ≤ ∑ u ∈ s2 with kf u = k, (zeroDivisor f u : ℝ) * ((2 : ℝ) ^ k / 2) ^ (-σ) :=
                Finset.sum_le_sum hterm
            _ = (∑ u ∈ s2 with kf u = k, (zeroDivisor f u : ℝ)) * ((2 : ℝ) ^ k / 2) ^ (-σ) := by
                rw [Finset.sum_mul]
            _ ≤ (K * ((2 : ℝ) ^ k) ^ ρ) * ((2 : ℝ) ^ k / 2) ^ (-σ) :=
                mul_le_mul_of_nonneg_right
                  ((sum_divisor_le_count hd _ hball).trans (hcount _ hk2)) (by positivity)
            _ = K * 2 ^ σ * g ^ k := by
                have e1 : ((2 : ℝ) ^ k / 2) ^ (-σ) = ((2 : ℝ) ^ k) ^ (-σ) * 2 ^ σ := by
                  rw [div_rpow h2k.le (by norm_num), rpow_neg (by norm_num : (0:ℝ) ≤ 2),
                    div_inv_eq_mul]
                have e2 : ((2 : ℝ) ^ k) ^ ρ * ((2 : ℝ) ^ k) ^ (-σ) = g ^ k := by
                  rw [← rpow_add h2k, ← rpow_natCast, ← rpow_mul (by norm_num),
                    ← rpow_natCast, ← rpow_mul (by norm_num)]
                  congr 1; ring
                rw [e1, ← e2]; ring
      _ = K * 2 ^ σ * ∑ k ∈ T, g ^ k := by rw [Finset.mul_sum]
      _ ≤ S2 := mul_le_mul_of_nonneg_left
          (hgeo.sum_le_tsum T fun k _ => pow_nonneg hg0 k) (by positivity)

end ExponentOfConvergence
