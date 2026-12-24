/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# The q-hypergeometric series as a function of all its arguments

`hyp u v q t = Σ_k t^k Π_{s=1}^{k} Π_i (1 − u_i q^s)/(1 − v_i q^s)` converges for `|q| < 1`, `|t| < 1`, and is analytic
in any parameter on which `u, v, q, t` depend analytically.

*Why.* Near a given point the denominators are bounded away from `0` for all `s` at once, so the products are
bounded and the terms are at most `C rᵏ`.

Archimedean step: T3 `analyticAt_hyp`
-/

set_option autoImplicit false

open Set Filter Topology

namespace Complex.QHyp

variable {ι : Type*} [Fintype ι]

/-- The `k`-th term. -/
noncomputable def term (u v : ι → ℂ) (q t : ℂ) (k : ℕ) : ℂ :=
  t ^ k * ∏ s ∈ Finset.range k, ∏ i, (1 - u i * q ^ (s + 1)) / (1 - v i * q ^ (s + 1))

/-- The series. -/
noncomputable def hyp (u v : ι → ℂ) (q t : ℂ) : ℂ := ∑' k, term u v q t k

variable {E : Type*} [TopologicalSpace E] {x₀ : E}

/-- The denominators stay away from `0`, uniformly in `s` and near `x₀`. -/
theorem eventually_le_norm {v q : E → ℂ} (hv : ContinuousAt v x₀) (hq : ContinuousAt q x₀) (h1 : ‖q x₀‖ < 1)
    (h : ∀ s : ℕ, 1 - v x₀ * q x₀ ^ (s + 1) ≠ 0) :
    ∃ δ > 0, ∀ᶠ x in 𝓝 x₀, ∀ s : ℕ, δ ≤ ‖1 - v x * q x ^ (s + 1)‖ := by
  have fin : ∀ k : ℕ, ∃ δ > 0, ∀ᶠ x in 𝓝 x₀, ∀ s < k, δ ≤ ‖1 - v x * q x ^ (s + 1)‖ := fun k => by
    induction k with
    | zero => exact ⟨1, one_pos, by simp⟩
    | succ k ih =>
      obtain ⟨δ, hδ, hs⟩ := ih
      have hc : ContinuousAt (fun x => ‖1 - v x * q x ^ (k + 1)‖) x₀ := (continuousAt_const.sub (hv.mul (hq.pow _))).norm
      have hpos := norm_pos_iff.2 (h k)
      refine ⟨min δ (‖1 - v x₀ * q x₀ ^ (k + 1)‖ / 2), lt_min hδ (half_pos hpos), ?_⟩
      filter_upwards [hs, hc.eventually (lt_mem_nhds (half_lt_self hpos))] with x h1 h2 s hs
      rcases Nat.lt_succ_iff_lt_or_eq.1 hs with h' | rfl
      exacts [(min_le_left _ _).trans (h1 s h'), (min_le_right _ _).trans h2.le]
  obtain ⟨ρ, hρ, hρ1⟩ := exists_between h1
  have hρ0 : 0 ≤ ρ := (norm_nonneg _).trans hρ.le
  have ht : Tendsto (fun k : ℕ => (‖v x₀‖ + 1) * ρ ^ k) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one hρ0 hρ1).const_mul (‖v x₀‖ + 1)
  obtain ⟨k, hk⟩ := (ht.eventually (gt_mem_nhds (show (0 : ℝ) < 1 / 2 by norm_num))).exists_forall_of_atTop
  obtain ⟨δ, hδ, hs⟩ := fin k
  refine ⟨min δ (1 / 2), lt_min hδ (by norm_num), ?_⟩
  filter_upwards [hs, hq.norm.eventually (gt_mem_nhds hρ), hv.norm.eventually (gt_mem_nhds (lt_add_one _))] with x h1 h2 h3 s
  rcases lt_or_ge s k with h' | h'
  · exact (min_le_left _ _).trans (h1 s h')
  · refine (min_le_right _ _).trans ?_
    have h4 : ‖v x * q x ^ (s + 1)‖ ≤ 1 / 2 := by
      rw [norm_mul, norm_pow]
      calc _ ≤ (‖v x₀‖ + 1) * ρ ^ (s + 1) := by gcongr
        _ ≤ _ := (hk (s + 1) (by omega)).le
    have := norm_sub_norm_le (1 : ℂ) (v x * q x ^ (s + 1))
    rw [norm_one] at this
    linarith

/-- **The terms are at most `C rᵏ`** near `x₀`. -/
theorem eventually_term_le {u v : ι → E → ℂ} {q t : E → ℂ} (hu : ∀ i, ContinuousAt (u i) x₀) (hv : ∀ i, ContinuousAt (v i) x₀)
    (hq : ContinuousAt q x₀) (ht : ContinuousAt t x₀) (h1 : ‖q x₀‖ < 1) (h2 : ‖t x₀‖ < 1)
    (h : ∀ i, ∀ s : ℕ, 1 - v i x₀ * q x₀ ^ (s + 1) ≠ 0) : ∃ C r : ℝ, 0 ≤ r ∧ r < 1 ∧ ∀ᶠ x in 𝓝 x₀, ∀ k,
      ‖term (fun i => u i x) (fun i => v i x) (q x) (t x) k‖ ≤ C * r ^ k := by
  choose δ hδ hd using fun i => eventually_le_norm (hv i) hq h1 (h i)
  obtain ⟨ρ, hρ, hρ1⟩ := exists_between h1
  obtain ⟨r, hr, hr1⟩ := exists_between h2
  have hρ0 : 0 ≤ ρ := (norm_nonneg _).trans hρ.le
  let M : ι → ℝ := fun i => (‖v i x₀ - u i x₀‖ + 1) / δ i
  have hM : ∀ i, 0 ≤ M i := fun i => div_nonneg (by positivity) (hδ i).le
  have hsum := summable_geometric_of_lt_one hρ0 hρ1
  refine ⟨Real.exp ((∑ i, M i) * ∑' s : ℕ, ρ ^ s), r, (norm_nonneg _).trans hr.le, hr1, ?_⟩
  filter_upwards [eventually_all.2 hd, hq.norm.eventually (gt_mem_nhds hρ), ht.norm.eventually (gt_mem_nhds hr),
    eventually_all.2 fun i => ((hv i).sub (hu i)).norm.eventually (gt_mem_nhds (lt_add_one _))] with x e1 e2 e3 e4 k
  have fac : ∀ s : ℕ, ∀ i, ‖(1 - u i x * q x ^ (s + 1)) / (1 - v i x * q x ^ (s + 1))‖ ≤ Real.exp (M i * ρ ^ s) := by
    intro s i
    have hne : 1 - v i x * q x ^ (s + 1) ≠ 0 := norm_pos_iff.1 ((hδ i).trans_le (e1 i s))
    rw [show (1 - u i x * q x ^ (s + 1)) / (1 - v i x * q x ^ (s + 1)) =
      1 + (v i x - u i x) * q x ^ (s + 1) / (1 - v i x * q x ^ (s + 1)) by
        rw [div_eq_iff hne, add_mul, div_mul_cancel₀ _ hne]; ring]
    refine (norm_add_le _ _).trans ?_
    rw [norm_one, add_comm]
    refine le_trans ?_ (Real.add_one_le_exp _)
    gcongr
    rw [norm_div, norm_mul, norm_pow, div_mul_eq_mul_div]
    refine div_le_div₀ (by positivity) ?_ (hδ i) (e1 i s)
    refine mul_le_mul (e4 i).le ?_ (by positivity) (by positivity)
    calc _ ≤ ρ ^ (s + 1) := by gcongr
      _ ≤ ρ ^ s := pow_le_pow_of_le_one hρ0 hρ1.le (Nat.le_succ s)
  rw [term, norm_mul, norm_pow, mul_comm]
  refine mul_le_mul ?_ (by gcongr) (by positivity) (Real.exp_pos _).le
  calc _ ≤ ∏ s ∈ Finset.range k, ∏ i, Real.exp (M i * ρ ^ s) := by
        rw [norm_prod]
        refine Finset.prod_le_prod (fun _ _ => norm_nonneg _) fun s _ => ?_
        rw [norm_prod]
        exact Finset.prod_le_prod (fun _ _ => norm_nonneg _) fun i _ => fac s i
    _ = Real.exp ((∑ i, M i) * ∑ s ∈ Finset.range k, ρ ^ s) := by
        simp only [← Real.exp_sum, ← Finset.sum_mul, ← Finset.mul_sum]
    _ ≤ _ := by
        have := Finset.sum_nonneg fun i (_ : i ∈ Finset.univ) => hM i
        gcongr
        exact hsum.sum_le_tsum _ fun _ _ => by positivity

theorem summable_norm_term {u v : ι → ℂ} {q t : ℂ} (h1 : ‖q‖ < 1) (h2 : ‖t‖ < 1)
    (h : ∀ i, ∀ s : ℕ, 1 - v i * q ^ (s + 1) ≠ 0) : Summable fun k => ‖term u v q t k‖ := by
  obtain ⟨C, r, h0, hr, hle⟩ := eventually_term_le (x₀ := ()) (u := fun i _ => u i) (v := fun i _ => v i) (q := fun _ => q)
    (t := fun _ => t) (fun _ => continuousAt_const) (fun _ => continuousAt_const) continuousAt_const continuousAt_const h1 h2 h
  exact Summable.of_nonneg_of_le (fun _ => norm_nonneg _) hle.self_of_nhds ((summable_geometric_of_lt_one h0 hr).mul_left C)

/-- **Analyticity.** -/
theorem analyticAt_hyp {x₀ : ℂ} {u v : ι → ℂ → ℂ} {q t : ℂ → ℂ} (hu : ∀ i, AnalyticAt ℂ (u i) x₀)
    (hv : ∀ i, AnalyticAt ℂ (v i) x₀) (hq : AnalyticAt ℂ q x₀) (ht : AnalyticAt ℂ t x₀) (h1 : ‖q x₀‖ < 1) (h2 : ‖t x₀‖ < 1)
    (h : ∀ i, ∀ s : ℕ, 1 - v i x₀ * q x₀ ^ (s + 1) ≠ 0) :
    AnalyticAt ℂ (fun x => hyp (fun i => u i x) (fun i => v i x) (q x) (t x)) x₀ := by
  obtain ⟨C, r, h0, hr, hle⟩ := eventually_term_le (fun i => (hu i).continuousAt) (fun i => (hv i).continuousAt)
    hq.continuousAt ht.continuousAt h1 h2 h
  choose δ hδ hd using fun i => eventually_le_norm (hv i).continuousAt hq.continuousAt h1 (h i)
  obtain ⟨V, hV, hVo, hxV⟩ := eventually_nhds_iff.1 (hle.and ((eventually_all.2 hd).and
    ((eventually_all.2 fun i => (hu i).eventually_analyticAt).and ((eventually_all.2 fun i => (hv i).eventually_analyticAt).and
      (hq.eventually_analyticAt.and ht.eventually_analyticAt)))))
  refine DifferentiableOn.analyticAt (s := V) ?_ (hVo.mem_nhds hxV)
  refine differentiableOn_tsum_of_summable_norm ((summable_geometric_of_lt_one h0 hr).mul_left C) (fun k x hx => ?_) hVo
    fun k x hx => (hV x hx).1 k
  obtain ⟨-, e1, e2, e3, e4, e5⟩ := hV x hx
  refine AnalyticAt.differentiableWithinAt ?_
  refine (e5.pow k).mul (Finset.analyticAt_fun_prod _ fun s _ => Finset.analyticAt_fun_prod _ fun i _ => ?_)
  exact (analyticAt_const.sub ((e2 i).mul (e4.pow _))).div (analyticAt_const.sub ((e3 i).mul (e4.pow _)))
    (norm_pos_iff.1 ((hδ i).trans_le (e1 i s)))

end Complex.QHyp
