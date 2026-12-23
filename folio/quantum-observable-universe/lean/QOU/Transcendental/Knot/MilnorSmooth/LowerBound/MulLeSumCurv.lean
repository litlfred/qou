import QOU.Transcendental.Knot.MilnorSmooth.LowerBound.AngleSumLe
import QOU.Transcendental.Knot.MilnorSmooth.LowerBound.EventuallyMaxNumLe
import QOU.Transcendental.Knot.MilnorSmooth.LowerBound.Defs
import QOU.Transcendental.Knot.MilnorSmooth.LowerBound.LintegralCnt

/-!
# Milnor's lower bound for smooth closed curves: `mul_le_sum_curv`

Part of `QOU.Transcendental.Knot.MilnorSmooth.LowerBound`.

Archimedean step: T3 `mul_le_sum_curv`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set InnerProductGeometry Filter Topology
open QOU.Transcendental.Knot.MilnorCrofton

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

section Bound

variable [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]

/-- **Milnor's lower bound** for finitely many smooth closed curves: if together they have at least
`b` maxima in almost every direction, their total curvatures add up to at least `2πb`. -/
theorem mul_le_sum_curv {J : Type*} [Fintype J] {v : J → ℝ → V} (hv : ∀ c, ContDiff ℝ 1 (v c))
    (hper : ∀ c, Function.Periodic (v c) 1) (hv0 : ∀ c t, v c t ≠ 0) (b : ℕ)
    (hb : ∀ᵐ u ∂(volume : Measure V), (∀ c, Morse (v c) u) → b ≤ ∑ c, maxNum (v c) u) :
    2 * Real.pi * b ≤ ∑ c, curv (v c) := by
  set W := (volume (ball1 : Set V)).toReal
  have hW : 0 < W := ENNReal.toReal_pos (Metric.measure_ball_pos _ _ one_pos).ne'
    volume_ball1_lt_top.ne
  have hWe : volume (ball1 : Set V) = ENNReal.ofReal W :=
    (ENNReal.ofReal_toReal volume_ball1_lt_top.ne).symm
  have hπ := Real.pi_pos
  choose L hL using fun c => angle_sum_le (hv c) (hv0 c)
  let F : ℕ → V → ENNReal := fun n u => ∑ c, (cnt (v c) n u : ENNReal)
  let G : ℕ → ℝ := fun n => (∑ c, curv (v c) * (1 + (L c / n) ^ 2)) / (2 * Real.pi) * W
  have hcm : ∀ c n, Measurable fun u => (cnt (v c) n u : ENNReal) := by
    intro c n
    have h1 : (fun u => (cnt (v c) n u : ENNReal)) = fun u => ∑ i ∈ Finset.range n,
        (lune (v c ((i : ℝ) / n)) (v c (((i + 1 : ℕ) : ℝ) / n))).indicator (1 : V → ENNReal) u := by
      funext u
      simp only [cnt, Set.indicator_apply, Pi.one_apply]
      rw [Finset.sum_boole]
    rw [h1]
    exact Finset.measurable_sum _ fun i _ =>
      measurable_one.indicator (isOpen_lune _ _).measurableSet
  have hFm : ∀ n, Measurable (F n) := fun n => Finset.measurable_sum _ fun c _ => hcm c n
  have hFG : ∀ n, 0 < n → ∫⁻ u in (ball1 : Set V), F n u ≤ ENNReal.ofReal (G n) := by
    intro n hn
    rw [lintegral_finset_sum' _ fun c _ => (hcm c n).aemeasurable]
    · simp only [lintegral_cnt (hv0 _)]
      rw [← ENNReal.ofReal_sum_of_nonneg]
      · refine ENNReal.ofReal_le_ofReal ?_
        simp only [G, Finset.sum_div, Finset.sum_mul]
        refine Finset.sum_le_sum fun c _ => ?_
        rw [← Finset.sum_mul, ← Finset.sum_div]
        have := hL c n hn
        gcongr
      · intro c _
        have : 0 ≤ ∑ i ∈ Finset.range n,
          angle (v c ((i : ℝ) / n)) (v c (((i + 1 : ℕ) : ℝ) / n)) :=
            Finset.sum_nonneg fun _ _ => angle_nonneg _ _
        positivity
  have hG : Tendsto (fun n => ENNReal.ofReal (G n)) atTop
      (𝓝 (ENNReal.ofReal ((∑ c, curv (v c)) / (2 * Real.pi) * W))) := by
    refine (ENNReal.continuous_ofReal.tendsto _).comp ?_
    refine Tendsto.mul_const _ (Tendsto.div_const (tendsto_finset_sum _ fun c _ => ?_) _)
    have h1 : Tendsto (fun n : ℕ => (L c / n) ^ 2) atTop (𝓝 (0 ^ 2)) :=
      (tendsto_const_div_atTop_nhds_zero_nat (L c)).pow 2
    have h2 := (h1.const_add 1).const_mul (curv (v c))
    simpa using h2
  have hae : ∀ᵐ u ∂(volume : Measure V), (b : ENNReal) ≤ liminf (fun n => F n u) atTop := by
    have hM : ∀ᵐ u ∂(volume : Measure V), ∀ c, Morse (v c) u :=
      ae_all_iff.2 fun c => ae_morse (hv c) (hper c) (hv0 c)
    have hQ : ∀ᵐ u ∂(volume : Measure V), ∀ c, ∀ q : ℚ, ⟪u, v c q⟫ ≠ 0 :=
      ae_all_iff.2 fun c => ae_all_iff.2 fun q => by
        rw [ae_iff]
        simpa only [not_not] using volume_hyperplane (hv0 c q)
    filter_upwards [hM, hQ, hb] with u h1 h2 h3
    refine le_liminf_of_le (by isBoundedDefault) ?_
    have h4 : ∀ᶠ n : ℕ in atTop, ∀ c, maxNum (v c) u ≤ cnt (v c) n u :=
      eventually_all.2 fun c => eventually_maxNum_le (hv c) (h1 c) (h2 c)
    filter_upwards [h4] with n hn
    calc (b : ENNReal) ≤ ((∑ c, maxNum (v c) u : ℕ) : ENNReal) := by exact_mod_cast h3 h1
      _ ≤ F n u := by
        push_cast
        exact Finset.sum_le_sum fun c _ => by exact_mod_cast hn c
  have hfinal : ENNReal.ofReal (b * W) ≤ ENNReal.ofReal ((∑ c, curv (v c)) / (2 * Real.pi) * W) := by
    calc ENNReal.ofReal (b * W) = b * volume (ball1 : Set V) := by
          rw [ENNReal.ofReal_mul (Nat.cast_nonneg b), ENNReal.ofReal_natCast, hWe]
      _ = ∫⁻ _ in (ball1 : Set V), (b : ENNReal) := (setLIntegral_const _ _).symm
      _ ≤ ∫⁻ u in (ball1 : Set V), liminf (fun n => F n u) atTop :=
          lintegral_mono_ae (ae_restrict_of_ae hae)
      _ ≤ liminf (fun n => ∫⁻ u in (ball1 : Set V), F n u) atTop := lintegral_liminf_le hFm
      _ ≤ liminf (fun n => ENNReal.ofReal (G n)) atTop :=
          liminf_le_liminf ((eventually_gt_atTop 0).mono hFG)
      _ = _ := hG.liminf_eq
  have hκ : 0 ≤ ∑ c, curv (v c) := Finset.sum_nonneg fun c _ =>
    intervalIntegral.integral_nonneg zero_le_one fun _ _ => norm_nonneg _
  rw [ENNReal.ofReal_le_ofReal_iff (by positivity)] at hfinal
  have h := le_of_mul_le_mul_right hfinal hW
  rw [le_div_iff₀ (by positivity)] at h
  linarith

end Bound

end QOU.Transcendental.Knot.MilnorSmooth
