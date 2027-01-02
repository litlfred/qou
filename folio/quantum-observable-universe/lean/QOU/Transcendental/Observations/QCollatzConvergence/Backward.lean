import QOU.Transcendental.Observations.QCollatzConvergence.Region
import Mathlib.Analysis.Complex.AbsMax
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Analytic.Uniqueness

/-!
# The backward series of a `q`-Collatz orbit

Solving each step for the earlier polynomial expresses `F 0` as a series in the later parities plus
a remainder that contains `F n`. Near `q = -1` the remainder tends to `0`, because the maximum
principle bounds `F n` by `K · 8 ^ n` there (`growth`). So `F 0` equals the series near `q = -1`.
Both sides are holomorphic on the inner region, which is connected, so they agree on all of it. The
series is dominated by a geometric one, which bounds `F 0` (`backward`).

Archimedean step: T2 `backward`.
-/

open Complex Filter Topology

namespace QOU.Transcendental.Observations.QCollatz

/-- One backward multiplier. -/
noncomputable def g (w : ℕ → Bool) (i : ℕ) (q : ℂ) : ℂ :=
  if w i then (q + 1) / (q ^ 2 + q + 1) else q + 1

/-- One term of the backward series. -/
noncomputable def term (w : ℕ → Bool) (S : ℂ → ℂ) (k : ℕ) (q : ℂ) : ℂ :=
  (if w k then -S q / (q ^ 2 + q + 1) else 0) * ∏ i ∈ Finset.range k, g w i q

/-- `[3]_q` does not vanish on the inner region. -/
lemma three_ne {q : ℂ} (h : q ∈ U) : q ^ 2 + q + 1 ≠ 0 := by
  intro h0; have := h.2; rw [h0, norm_zero] at this
  exact absurd this (not_lt.2 (norm_nonneg _))

/-- The orbit read backwards for `n` steps. -/
lemma unroll (F : ℕ → ℂ) (w : ℕ → Bool) (S : ℂ → ℂ) {q : ℂ} (hq : q ^ 2 + q + 1 ≠ 0)
    (h : ∀ j, if w j then (q + 1) * F (j + 1) = (q ^ 2 + q + 1) * F j + S q
      else (q + 1) * F (j + 1) = F j) (n : ℕ) :
    F 0 = ∑ k ∈ Finset.range n, term w S k q + (∏ i ∈ Finset.range n, g w i q) * F n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, Finset.prod_range_succ, ih, term, add_assoc]
    congr 1
    have := h n
    cases hw : w n <;> simp only [g, hw, ite_true, ite_false, Bool.false_eq_true] at this ⊢
    · rw [← this]; ring
    · have e : F n = ((q + 1) * F (n + 1) - S q) / (q ^ 2 + q + 1) := by
        rw [eq_div_iff hq, this]; ring
      rw [e]; ring

/-- A backward multiplier is at most the ratio `ρ`. -/
lemma norm_g_le {w : ℕ → Bool} {i : ℕ} {q : ℂ} {ρ : ℝ} (h0 : 0 < ‖q ^ 2 + q + 1‖)
    (h1 : ‖q + 1‖ ≤ ρ) (h2 : ‖q + 1‖ ≤ ρ * ‖q ^ 2 + q + 1‖) : ‖g w i q‖ ≤ ρ := by
  unfold g; split_ifs
  · rw [norm_div]; exact (div_le_iff₀ h0).2 h2
  · exact h1

/-- The series is dominated by a geometric one. -/
lemma norm_term_le {w : ℕ → Bool} {S : ℂ → ℂ} {k : ℕ} {q : ℂ} {ρ B : ℝ} (_hρ : 0 ≤ ρ)
    (hB : 0 ≤ B) (h0 : 0 < ‖q ^ 2 + q + 1‖)
    (h1 : ‖q + 1‖ ≤ ρ) (h2 : ‖q + 1‖ ≤ ρ * ‖q ^ 2 + q + 1‖)
    (h3 : ‖S q‖ ≤ B * ‖q ^ 2 + q + 1‖) : ‖term w S k q‖ ≤ B * ρ ^ k := by
  unfold term
  rw [norm_mul, norm_prod]
  refine mul_le_mul ?_ ?_ (Finset.prod_nonneg fun _ _ => norm_nonneg _) hB
  · split_ifs
    · rw [norm_div, norm_neg]; exact (div_le_iff₀ h0).2 h3
    · simpa using hB
  · calc _ ≤ ∏ _i ∈ Finset.range k, ρ :=
        Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) fun _ _ => norm_g_le h0 h1 h2
      _ = ρ ^ k := by simp

/-- Each point of the inner region has a ratio below one. -/
lemma exists_ratio {q : ℂ} (h : q ∈ U) :
    ∃ ρ : ℝ, 0 ≤ ρ ∧ ρ < 1 ∧ ‖q + 1‖ < ρ ∧ ‖q + 1‖ < ρ * ‖q ^ 2 + q + 1‖ := by
  obtain ⟨h1, h2⟩ := h
  have h0 : 0 < ‖q ^ 2 + q + 1‖ := (norm_nonneg _).trans_lt h2
  have hm : max ‖q + 1‖ (‖q + 1‖ / ‖q ^ 2 + q + 1‖) < 1 :=
    max_lt h1 ((div_lt_one h0).2 h2)
  obtain ⟨ρ, hρ, hρ1⟩ := exists_between hm
  have a := (le_max_left _ _).trans_lt hρ
  have b := (le_max_right _ _).trans_lt hρ
  exact ⟨ρ, (norm_nonneg _).trans a.le, hρ1, a, (div_lt_iff₀ h0).1 b⟩

/-- The backward series is holomorphic on the inner region. -/
lemma differentiableOn_series (w : ℕ → Bool) {S : ℂ → ℂ} (hS : Differentiable ℂ S) :
    DifferentiableOn ℂ (fun q => ∑' k, term w S k q) U := by
  intro q hq
  obtain ⟨ρ, hρ0, hρ1, h1, h2⟩ := exists_ratio hq
  have h0 : 0 < ‖q ^ 2 + q + 1‖ := (norm_nonneg _).trans_lt hq.2
  obtain ⟨B, hB⟩ := exists_gt (‖S q‖ / ‖q ^ 2 + q + 1‖)
  have hB0 : 0 ≤ B := (div_nonneg (norm_nonneg _) (norm_nonneg _)).trans hB.le
  have hSc := hS.continuous
  let V : Set ℂ := U ∩ ({z | ‖z + 1‖ < ρ} ∩ ({z | ‖z + 1‖ < ρ * ‖z ^ 2 + z + 1‖} ∩
    {z | ‖S z‖ < B * ‖z ^ 2 + z + 1‖}))
  have hV : IsOpen V := isOpen_U.inter ((isOpen_lt (by fun_prop) (by fun_prop)).inter
    ((isOpen_lt (by fun_prop) (by fun_prop)).inter (isOpen_lt (by fun_prop) (by fun_prop))))
  have hqV : q ∈ V := ⟨hq, h1, h2, (div_lt_iff₀ h0).1 hB⟩
  have := differentiableOn_tsum_of_summable_norm (F := fun k q => term w S k q)
    (u := fun k => B * ρ ^ k) (U := V)
    ((summable_geometric_of_lt_one hρ0 hρ1).mul_left B) (fun k => ?_) hV
    (fun k z hz => norm_term_le hρ0 hB0 ((norm_nonneg _).trans_lt hz.1.2) hz.2.1.le hz.2.2.1.le
      hz.2.2.2.le)
  · exact (this.differentiableAt (hV.mem_nhds hqV)).differentiableWithinAt
  · have hne : ∀ z ∈ V, z ^ 2 + z + 1 ≠ 0 := fun z hz => three_ne hz.1
    have hg : ∀ i, DifferentiableOn ℂ (fun z => g w i z) V := by
      intro i; unfold g; split_ifs
      · exact DifferentiableOn.div (by fun_prop) (by fun_prop) hne
      · fun_prop
    unfold term
    refine DifferentiableOn.mul ?_ (DifferentiableOn.fun_finsetProd fun i _ => hg i)
    split_ifs
    · exact DifferentiableOn.div hS.neg.differentiableOn (by fun_prop) hne
    · fun_prop

/-- Growth near `q = -1`, by the maximum principle. -/
lemma growth (F : ℕ → ℂ → ℂ) (hF : ∀ j, Differentiable ℂ (F j)) (w : ℕ → Bool) {S : ℂ → ℂ}
    (hS : Differentiable ℂ S)
    (h : ∀ j q, if w j then (q + 1) * F (j + 1) q = (q ^ 2 + q + 1) * F j q + S q
      else (q + 1) * F (j + 1) q = F j q) :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ j, ∀ q ∈ Metric.closedBall (-1 : ℂ) (1 / 2), ‖F j q‖ ≤ K * 8 ^ j := by
  have hc := isCompact_closedBall (-1 : ℂ) (1 / 2)
  obtain ⟨K1, h1⟩ := hc.exists_bound_of_continuousOn (hF 0).continuous.continuousOn
  obtain ⟨K2, h2⟩ := hc.exists_bound_of_continuousOn hS.continuous.continuousOn
  have hm : (-1 : ℂ) ∈ Metric.closedBall (-1 : ℂ) (1 / 2) := by simp
  have k1 := (norm_nonneg _).trans (h1 _ hm)
  have k2 := (norm_nonneg _).trans (h2 _ hm)
  refine ⟨K1 + K2, by linarith, fun j => ?_⟩
  induction j with
  | zero => intro q hq; simpa using (h1 q hq).trans (by linarith)
  | succ j ih =>
    intro q hq
    refine Complex.norm_le_of_forall_mem_frontier_norm_le (U := Metric.ball (-1 : ℂ) (1 / 2))
      Metric.isBounded_ball (hF (j + 1)).diffContOnCl (fun z hz => ?_)
      (by rwa [closure_ball _ (by norm_num)])
    rw [frontier_ball _ (by norm_num)] at hz
    have hz' : ‖z + 1‖ = 1 / 2 := by simpa [dist_eq_norm] using hz
    have hzb := Metric.sphere_subset_closedBall hz
    have i1 := ih z hzb
    have i2 := h2 z hzb
    have h8 : (1 : ℝ) ≤ 8 ^ j := one_le_pow₀ (by norm_num)
    have i3 : ‖z ^ 2 + z + 1‖ ≤ 7 / 4 := by
      have e : z ^ 2 + z + 1 = (z + 1) ^ 2 - (z + 1) + 1 := by ring
      rw [e]
      calc _ ≤ ‖(z + 1) ^ 2‖ + ‖z + 1‖ + ‖(1 : ℂ)‖ :=
            (norm_add_le _ _).trans (by gcongr; exact norm_sub_le _ _)
        _ = 7 / 4 := by rw [norm_pow, hz', norm_one]; norm_num
    have hK : 0 ≤ (K1 + K2) * 8 ^ j := by positivity
    have hK2 : K2 ≤ (K1 + K2) * 8 ^ j := by nlinarith
    have key : ‖z + 1‖ * ‖F (j + 1) z‖ ≤ 7 / 4 * ((K1 + K2) * 8 ^ j) + K2 := by
      have := h j z
      cases hw : w j <;> simp only [hw, ite_true, ite_false, Bool.false_eq_true] at this
      · rw [← norm_mul, this]; linarith
      · rw [← norm_mul, this]
        refine (norm_add_le _ _).trans (add_le_add ?_ i2)
        rw [norm_mul]; exact mul_le_mul i3 i1 (norm_nonneg _) (by norm_num)
    rw [hz'] at key
    rw [pow_succ]; nlinarith

/-- **Backward contraction.** On the inner region the value of the orbit at its start is bounded
by a constant that does not depend on the orbit. -/
lemma backward (F : ℕ → ℂ → ℂ) (hF : ∀ j, Differentiable ℂ (F j)) (w : ℕ → Bool) {S : ℂ → ℂ}
    (hS : Differentiable ℂ S)
    (h : ∀ j q, if w j then (q + 1) * F (j + 1) q = (q ^ 2 + q + 1) * F j q + S q
      else (q + 1) * F (j + 1) q = F j q)
    {q : ℂ} (hq : q ∈ U) {κ B : ℝ} (hκ : 0 < κ) (hκ1 : κ ≤ 1)
    (h1 : ‖q + 1‖ ≤ 1 - κ) (h2 : ‖q + 1‖ ≤ (1 - κ) * ‖q ^ 2 + q + 1‖)
    (hB : 0 ≤ B) (h3 : ‖S q‖ ≤ B * ‖q ^ 2 + q + 1‖) : κ * ‖F 0 q‖ ≤ B := by
  have heq : Set.EqOn (F 0) (fun q => ∑' k, term w S k q) U := by
    refine AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq (z₀ := -1)
      ((hF 0).differentiableOn.analyticOnNhd isOpen_U)
      ((differentiableOn_series w hS).analyticOnNhd isOpen_U)
      (star_U.isPathConnected neg_one_mem_U).isConnected.isPreconnected neg_one_mem_U ?_
    obtain ⟨K, hK0, hK⟩ := growth F hF w hS h
    filter_upwards [Metric.ball_mem_nhds (-1 : ℂ) (by norm_num : (0 : ℝ) < 1 / 64)] with z hz
    have hz' : ‖z + 1‖ < 1 / 64 := by simpa [dist_eq_norm] using hz
    have hs : 1 / 2 ≤ ‖z ^ 2 + z + 1‖ := by
      have e : (1 : ℂ) = (z ^ 2 + z + 1) + ((z + 1) - (z + 1) ^ 2) := by ring
      have := norm_add_le (z ^ 2 + z + 1) ((z + 1) - (z + 1) ^ 2)
      rw [← e, norm_one] at this
      have h4 := norm_sub_le (z + 1) ((z + 1) ^ 2)
      rw [norm_pow] at h4
      nlinarith [norm_nonneg (z + 1)]
    have hs0 : 0 < ‖z ^ 2 + z + 1‖ := by linarith
    have r1 : ‖z + 1‖ ≤ 1 / 32 := by linarith
    have r2 : ‖z + 1‖ ≤ 1 / 32 * ‖z ^ 2 + z + 1‖ := by linarith
    have hsum : Summable fun k => term w S k z := by
      refine Summable.of_norm_bounded (g := fun k => (2 * ‖S z‖) * (1 / 32 : ℝ) ^ k)
        ((summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _) fun k => ?_
      exact norm_term_le (by norm_num) (by positivity) hs0 r1 r2
        (by nlinarith [norm_nonneg (S z)])
    have hlim := hsum.hasSum.tendsto_sum_nat
    have hlim0 : Tendsto (fun n => (∏ i ∈ Finset.range n, g w i z) * F n z) atTop (𝓝 0) := by
      refine squeeze_zero_norm (a := fun n => K * (1 / 4 : ℝ) ^ n) (fun n => ?_) ?_
      · rw [norm_mul, norm_prod]
        have a1 : ∏ i ∈ Finset.range n, ‖g w i z‖ ≤ (1 / 32 : ℝ) ^ n := by
          calc _ ≤ ∏ _i ∈ Finset.range n, (1 / 32 : ℝ) :=
              Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) fun _ _ => norm_g_le hs0 r1 r2
            _ = _ := by simp
        have a2 := hK n z (by simp only [Metric.mem_closedBall, dist_eq_norm]; simp; linarith)
        calc _ ≤ (1 / 32 : ℝ) ^ n * (K * 8 ^ n) :=
              mul_le_mul a1 a2 (norm_nonneg _) (by positivity)
          _ = K * (1 / 4 : ℝ) ^ n := by
              rw [show (1 / 4 : ℝ) = 1 / 32 * 8 by norm_num, mul_pow]; ring
      · simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 4)
          (by norm_num)).const_mul K
    have hz3 : z ^ 2 + z + 1 ≠ 0 := norm_pos_iff.1 hs0
    have hc : Tendsto (fun _ : ℕ => F 0 z) atTop (𝓝 (∑' k, term w S k z + 0)) := by
      refine (hlim.add hlim0).congr fun n => ?_
      exact (unroll (fun j => F j z) w S hz3 (fun j => h j z) n).symm
    simpa using tendsto_nhds_unique tendsto_const_nhds hc
  have h0 : 0 < ‖q ^ 2 + q + 1‖ := (norm_nonneg _).trans_lt hq.2
  have hs := (summable_geometric_of_lt_one (by linarith : 0 ≤ 1 - κ) (by linarith)).mul_left B
  have := tsum_of_norm_bounded hs.hasSum
    (fun k => norm_term_le (w := w) (S := S) (k := k) (by linarith) hB h0 h1 h2 h3)
  rw [heq hq]
  rw [tsum_mul_left, tsum_geometric_of_lt_one (by linarith) (by linarith), sub_sub_cancel] at this
  calc _ ≤ κ * (B * κ⁻¹) := by gcongr
    _ = B := by field_simp

end QOU.Transcendental.Observations.QCollatz
