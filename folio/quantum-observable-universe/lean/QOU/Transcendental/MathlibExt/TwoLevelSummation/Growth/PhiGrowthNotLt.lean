import QOU.Transcendental.MathlibExt.TwoLevelSummation.Growth.RealThetaLe

/-!
# The growth order of the `q`-Borel transform of the square is exactly two: `phi_growth_not_lt`

A step of `Growth`.

Archimedean step: T2 phi_growth_not_lt
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology
open QOU.Core.QPochhammerThetaTerm (tri two_mul_tri)

variable {q : ℂ}

/-- The growth order is not less than two. -/
theorem phi_growth_not_lt (hq : 1 < ‖q‖) {k : ℝ} (hk : 0 < k) (hk2 : k < 2) :
    ¬HasQExpGrowth q {ξ | ∀ n : ℕ, ξ ≠ q ^ n} (phi q) k := by
  intro H
  set Q := ‖q‖ with hQ
  have hQ0 : 0 < Q := by linarith
  obtain ⟨r, r0, r1, hr⟩ := pole_distance hq
  obtain ⟨C, C0, A, A0, h⟩ := H (r / 8) (by positivity)
  obtain ⟨k', hk1', hk2'⟩ := exists_between hk2
  set R := max (2 * A) (2 / A) with hR
  have hRA : 1 ≤ R := by
    rcases le_total 1 A with h1 | h1
    · exact le_trans (by linarith) (le_max_left _ _)
    · exact le_trans (by rw [le_div_iff₀ A0]; linarith) (le_max_right _ _)
  obtain ⟨S, S0, hS⟩ := realTheta_le hq hk hk1' hRA
  -- the bound at the pole
  have key : ∀ m : ℕ, 2 * Q ^ (m ^ 2 + m) ≤ r * Q ^ m * (C * (S * Q ^ (k' * m ^ 2 / 2 : ℝ))) :=
      fun m => by
    have hm : 0 < Q ^ m := by positivity
    have hb : 0 < r * Q ^ m := by positivity
    set U := Metric.ball (q ^ m) (r * Q ^ m)
    have hcl : closure U = Metric.closedBall (q ^ m) (r * Q ^ m) := closure_ball _ hb.ne'
    have hd : DiffContOnCl ℂ (phiReg q m) U := by
      refine DifferentiableOn.diffContOnCl fun ξ hξ => ?_
      rw [hcl, mem_closedBall_iff_norm] at hξ
      exact (phiReg_differentiableAt hq m fun n hn => (hr m n ξ hξ hn).2).differentiableWithinAt
    have hfr : ∀ ξ ∈ frontier U, ‖phiReg q m ξ‖ ≤ r * Q ^ m *
        (C * (S * Q ^ (k' * m ^ 2 / 2 : ℝ))) := fun ξ hξ => by
      rw [frontier_ball _ hb.ne', mem_sphere_iff_norm] at hξ
      have hne : ξ ≠ q ^ m := fun h0 => by rw [h0, sub_self, norm_zero] at hξ; linarith
      have hx1 : ‖ξ‖ ≤ 2 * Q ^ m := by
        have := norm_sub_norm_le ξ (q ^ m); rw [norm_pow] at this; nlinarith
      have hx2 : Q ^ m / 2 ≤ ‖ξ‖ := by
        have := norm_sub_norm_le (q ^ m) ξ; rw [norm_pow, norm_sub_rev] at this; nlinarith
      have hx : 0 < ‖ξ‖ := by linarith
      have h0 : ξ ≠ 0 := norm_pos_iff.1 hx
      have hdist : ∀ n : ℕ, r / 8 * ‖ξ‖ ≤ ‖ξ - q ^ n‖ ∧ ξ ≠ q ^ n := fun n => by
        by_cases hn : n = m
        · subst hn; exact ⟨by rw [hξ]; nlinarith, hne⟩
        · exact hr m n ξ hξ.le hn
      have h1 := h ξ (fun n => (hdist n).2) h0 fun χ hχ => by
        simp only [Set.mem_setOf_eq, not_forall, not_not] at hχ
        obtain ⟨n, rfl⟩ := hχ
        rw [show 1 - q ^ n / ξ = (ξ - q ^ n) / ξ by field_simp, norm_div, le_div_iff₀ hx]
        exact (hdist n).1
      rw [phiReg_eq hq m hne, norm_mul, norm_sub_rev, hξ]
      refine mul_le_mul_of_nonneg_left (h1.le.trans ?_) hb.le
      refine mul_le_mul_of_nonneg_left ?_ C0.le
      have h2 := hS m (A * ‖ξ‖ / Q ^ m) ?_ ?_
      · rwa [mul_div_cancel₀ _ hm.ne'] at h2
      · rw [inv_le_comm₀ (by positivity) (by positivity), inv_div]
        refine le_trans ?_ (le_max_right _ _)
        rw [div_le_div_iff₀ (by positivity) A0]; nlinarith
      · refine le_trans ?_ (le_max_left _ _)
        rw [div_le_iff₀ hm]; nlinarith
    have h3 := Complex.norm_le_of_forall_mem_frontier_norm_le Metric.isBounded_ball hd hfr
      (subset_closure (Metric.mem_ball_self hb))
    rwa [phiReg_self hq, norm_mul, norm_pow, Complex.norm_ofNat] at h3
  -- compare the exponents
  set e := 1 - k' / 2 with he
  have e0 : 0 < e := by linarith
  have key2 : ∀ m : ℕ, 2 * (Q ^ e) ^ m ≤ r * (C * S) := fun m => by
    have hm : 0 < Q ^ m := by positivity
    have h1 := key m
    rw [pow_add, show r * Q ^ m * (C * (S * Q ^ (k' * m ^ 2 / 2 : ℝ))) =
      r * (C * S) * Q ^ (k' * m ^ 2 / 2 : ℝ) *
          Q ^ m by ring, ← mul_assoc, mul_le_mul_iff_left₀ hm] at h1
    have h2 : Q ^ m ^ 2 = Q ^ (e * m ^ 2) * Q ^ (k' * m ^ 2 / 2 : ℝ) := by
      rw [← Real.rpow_add hQ0, ← Real.rpow_natCast]; congr 1; rw [he]; push_cast; ring
    rw [h2, ← mul_assoc, mul_le_mul_iff_left₀ (by positivity)] at h1
    refine le_trans ?_ h1
    rw [← Real.rpow_natCast, ← Real.rpow_mul hQ0.le]
    refine mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hq.le ?_) two_pos.le
    refine mul_le_mul_of_nonneg_left ?_ e0.le
    exact_mod_cast Nat.le_self_pow two_ne_zero m
  obtain ⟨m, hm⟩ := pow_unbounded_of_one_lt (r * (C * S)) (Real.one_lt_rpow hq e0)
  have := key2 m
  have h5 : 0 < (Q ^ e) ^ m := by positivity
  linarith

end MathlibExt.TwoLevel
