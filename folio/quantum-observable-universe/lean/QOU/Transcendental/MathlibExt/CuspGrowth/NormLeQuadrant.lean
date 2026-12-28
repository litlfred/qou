import QOU.Transcendental.MathlibExt.CuspGrowth.ReCubeGe

/-!
# A maximum principle in a punctured quarter disc

One step of the chain in `CuspGrowth.lean`.

This is the theorem of Phragmén and Lindelöf for a quarter plane, with the cusp at `0`. The growth
`e^{C/|z|}` is of order `1`, less than the critical order `2`. The factor `exp(−ε((1+I)/z)^{3/2})` tends to
`0` faster than the growth, and `ε → 0` at the end.

Archimedean step: T3 norm_le_quadrant
-/

set_option autoImplicit false

namespace Complex.CuspGrowth

open Set Filter Topology Metric

/-- **Phragmén–Lindelöf in a punctured quarter disc.** -/
theorem norm_le_quadrant {f : ℂ → ℂ} {r C M : ℝ} (hM : 0 ≤ M)
    (df : ∀ z : ℂ, z ≠ 0 → 0 ≤ z.re → 0 ≤ z.im → ‖z‖ ≤ r → DifferentiableAt ℂ f z)
    (h1 : ∀ z : ℂ, z ≠ 0 → 0 ≤ z.re → 0 ≤ z.im → ‖z‖ ≤ r → (z.re = 0 ∨ z.im = 0 ∨ ‖z‖ = r) → ‖f z‖ ≤ M)
    (h2 : ∀ z : ℂ, z ≠ 0 → 0 ≤ z.re → 0 ≤ z.im → ‖z‖ ≤ r → ‖f z‖ ≤ Real.exp (C / ‖z‖))
    {z : ℂ} (z0 : z ≠ 0) (zr : 0 ≤ z.re) (zi : 0 ≤ z.im) (zn : ‖z‖ ≤ r) : ‖f z‖ ≤ M := by
  let g : ℂ → ℂ := fun z => (((1 + I) / z) ^ (1 / 2 : ℂ)) ^ 3
  have g0 : ∀ z : ℂ, z ≠ 0 → 0 ≤ z.re → 0 ≤ z.im → 0 ≤ (g z).re := fun z a b c =>
    le_trans (by positivity) (re_cube_ge a b c).2
  have main : ∀ ε : ℝ, 0 < ε → ‖f z‖ * Real.exp (-(ε * (g z).re)) ≤ M := by
    intro ε hε
    let F : ℂ → ℂ := fun z => if z = 0 then 0 else f z * exp (-(ε * g z))
    have F1 : ∀ z, z ≠ 0 → F z = f z * exp (-(ε * g z)) := fun z h => if_neg h
    have n1 : ∀ z, z ≠ 0 → ‖F z‖ = ‖f z‖ * Real.exp (-(ε * (g z).re)) := fun z h => by
      rw [F1 z h, norm_mul, norm_exp, neg_re, re_ofReal_mul]
    let U : Set ℂ := ({z | 0 < z.re} ∩ {z | 0 < z.im}) ∩ ball 0 r
    have oU : IsOpen U := ((isOpen_lt continuous_const continuous_re).inter
      (isOpen_lt continuous_const continuous_im)).inter isOpen_ball
    have cU : closure U ⊆ ({z | 0 ≤ z.re} ∩ {z | 0 ≤ z.im}) ∩ closedBall 0 r :=
      closure_minimal (fun z hz => ⟨⟨le_of_lt (show 0 < z.re from hz.1.1), le_of_lt (show 0 < z.im from hz.1.2)⟩, ball_subset_closedBall hz.2⟩)
        (((isClosed_le continuous_const continuous_re).inter
          (isClosed_le continuous_const continuous_im)).inter isClosed_closedBall)
    have dF : ∀ z : ℂ, z ≠ 0 → 0 ≤ z.re → 0 ≤ z.im → ‖z‖ ≤ r → DifferentiableAt ℂ F z := by
      intro z a b c d
      have : F =ᶠ[𝓝 z] fun z => f z * exp (-(ε * g z)) := by
        filter_upwards [isOpen_ne.mem_nhds a] with w hw using F1 w hw
      refine DifferentiableAt.congr_of_eventuallyEq ?_ this
      have q : DifferentiableAt ℂ (fun z : ℂ => (1 + I) / z) z := (differentiableAt_const _).div differentiableAt_id a
      exact (df z a b c d).mul ((((q.cpow_const (re_cube_ge a b c).1).pow 3).const_mul _).neg.cexp)
    have t0 : ContinuousWithinAt F (closure U) 0 := by
      have F0 : F 0 = 0 := if_pos rfl
      rw [ContinuousWithinAt, F0]
      have t1 : Tendsto (fun s : ℝ => Real.exp (s ^ 2 * (C - ε / 32 * s))) atTop (𝓝 0) := by
        refine Real.tendsto_exp_atBot.comp ?_
        refine Tendsto.atTop_mul_atBot₀ (tendsto_pow_atTop two_ne_zero) ?_
        exact tendsto_atBot_add_const_left _ C (tendsto_neg_atTop_atBot.comp (tendsto_id.const_mul_atTop (by positivity : 0 < ε / 32)))
      have t2 : Tendsto (fun z : ℂ => (√‖z‖)⁻¹) (𝓝[≠] 0) atTop := by
        refine tendsto_inv_nhdsGT_zero.comp (tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩)
        · have : Continuous fun z : ℂ => √‖z‖ := by fun_prop
          simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
        · filter_upwards [self_mem_nhdsWithin] with w hw using Real.sqrt_pos.2 (norm_pos_iff.2 hw)
      refine squeeze_zero_norm' (a := fun z => if z = 0 then 0 else
        Real.exp ((√‖z‖)⁻¹ ^ 2 * (C - ε / 32 * (√‖z‖)⁻¹))) ?_ ?_
      · filter_upwards [self_mem_nhdsWithin] with w hw
        obtain ⟨⟨a, b⟩, c⟩ := cU hw
        rw [mem_closedBall_zero_iff] at c
        split_ifs with e
        · rw [e, F0, norm_zero]
        · rw [n1 w e]
          refine (mul_le_mul_of_nonneg_right (h2 w e a b c) (Real.exp_pos _).le).trans ?_
          rw [← Real.exp_add]
          refine Real.exp_le_exp.2 ?_
          have k := mul_le_mul_of_nonneg_left (re_cube_ge e a b).2 hε.le
          have s2 : (√‖w‖)⁻¹ ^ 2 = ‖w‖⁻¹ := by rw [inv_pow, Real.sq_sqrt (norm_nonneg _)]
          have : (√‖w‖)⁻¹ ^ 2 * (C - ε / 32 * (√‖w‖)⁻¹) = C / ‖w‖ - ε * ((√‖w‖)⁻¹ ^ 3 / 32) := by
            rw [div_eq_mul_inv C, ← s2]; ring
          rw [this]
          simp only [g]
          linarith
      · refine Tendsto.mono_left ?_ nhdsWithin_le_nhds
        rw [← nhdsNE_sup_pure, tendsto_sup]
        refine ⟨(t1.comp t2).congr' ?_, ?_⟩
        · filter_upwards [self_mem_nhdsWithin] with z hz using (if_neg hz).symm
        · rw [tendsto_pure_left]; intro s hs; simpa using mem_of_mem_nhds hs
    have dc : DiffContOnCl ℂ F U := by
      constructor
      · intro w hw
        have a : 0 < w.re := hw.1.1
        have b : 0 < w.im := hw.1.2
        exact (dF w (fun h => by rw [h] at a; simp at a) a.le b.le (mem_ball_zero_iff.1 hw.2).le).differentiableWithinAt
      · intro w hw
        obtain ⟨⟨a, b⟩, c⟩ := cU hw
        rcases eq_or_ne w 0 with rfl | e
        · exact t0
        · exact (dF w e a b (mem_closedBall_zero_iff.1 c)).continuousAt.continuousWithinAt
    have fr : ∀ w : ℂ, w ≠ 0 → 0 ≤ w.re → 0 ≤ w.im → ‖w‖ ≤ r → (w.re = 0 ∨ w.im = 0 ∨ ‖w‖ = r) → ‖F w‖ ≤ M := by
      intro w a b c d e
      rw [n1 w a]
      calc _ ≤ M * 1 := mul_le_mul (h1 w a b c d e) (Real.exp_le_one_iff.2 (by have := g0 w a b c; nlinarith))
            (Real.exp_pos _).le hM
        _ = M := mul_one M
    rw [← n1 z z0]
    by_cases hz : z.re = 0 ∨ z.im = 0 ∨ ‖z‖ = r
    · exact fr z z0 zr zi zn hz
    push_neg at hz
    have zU : z ∈ U := ⟨⟨lt_of_le_of_ne zr (Ne.symm hz.1), lt_of_le_of_ne zi (Ne.symm hz.2.1)⟩,
      mem_ball_zero_iff.2 (lt_of_le_of_ne zn hz.2.2)⟩
    refine norm_le_of_forall_mem_frontier_norm_le (isBounded_ball.subset inter_subset_right) dc (fun w hw => ?_)
      (subset_closure zU)
    obtain ⟨⟨a, b⟩, c⟩ := cU (frontier_subset_closure hw)
    have wU : w ∉ U := by rw [frontier, oU.interior_eq] at hw; exact hw.2
    rw [mem_closedBall_zero_iff] at c
    rcases eq_or_ne w 0 with rfl | e
    · have : F 0 = 0 := if_pos rfl
      rw [this, norm_zero]; exact hM
    refine fr w e a b c ?_
    by_contra hc
    push_neg at hc
    exact wU ⟨⟨lt_of_le_of_ne a (Ne.symm hc.1), lt_of_le_of_ne b (Ne.symm hc.2.1)⟩,
      mem_ball_zero_iff.2 (lt_of_le_of_ne c hc.2.2)⟩
  have lim : Tendsto (fun ε : ℝ => ‖f z‖ * Real.exp (-(ε * (g z).re))) (𝓝[>] 0) (𝓝 ‖f z‖) := by
    have c : Continuous fun ε : ℝ => ‖f z‖ * Real.exp (-(ε * (g z).re)) := by fun_prop
    simpa using (c.tendsto 0).mono_left nhdsWithin_le_nhds
  exact le_of_tendsto lim (by filter_upwards [self_mem_nhdsWithin] with ε hε using main ε hε)

end Complex.CuspGrowth
