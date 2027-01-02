import QOU.Transcendental.MassTheory.RootHalfTurn.Homotopy
import QOU.Transcendental.MassTheory.RootHalfTurn.LocalRoot

/-!
# Around a branch point the three roots of the colour cubic make a half turn

Let `Δ(z₀) = 0`. For every small `ε > 0`, the roots of `P(·, z)` along the counterclockwise circle
`z = z₀ + ε² e^{2πi t}` are the three points `cfg (r t)` of a path `r` in the parameters `Near` from
some `p` to `p + πi` (`exists_root_path`). By `turn_homotopic` this motion is a half turn of the two
roots that meet at `z₀`, and the third root stays away.

With `w = ε e^{πi t}` the two roots are `x₀ ± w y(±w)`, so their difference is
`w (y(w) + y(-w))`, of size at most `C ε`. The bracket is close to `2 y(0) ≠ 0`, so all logarithms can be taken near `1`.

Archimedean step: T1 exists_root_path
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open QOU.Mass.ColourCubicRoots QOU.Brings.ColourCubicMorse Filter Topology Complex Set

theorem exists_root_path {z₀ : ℂ} (hz : Δ z₀ = 0) :
    ∃ C : ℝ, ∃ ε₀ > 0, ∀ ε : ℝ, 0 < ε → ε < ε₀ → ∃ (p : Near) (r : Path p (shift p)),
      ‖cfg p 1 - cfg p 0‖ ≤ C * ε ∧ ∀ (t : unitInterval) (X : ℂ),
        P X (z₀ + ε ^ 2 * exp (2 * Real.pi * I * (t : ℝ))) =
          (X - cfg (r t) 0) * (X - cfg (r t) 1) * (X - cfg (r t) 2) := by
  obtain ⟨x₀, h₀, h₁⟩ := exists_critical (fun p _ hp => IsAlgClosed.exists_root p hp) hz
  obtain ⟨y, R, hR, hy0, hyc, hyP⟩ := exists_local_root h₀ h₁
  have ha : -(3 * x₀ + z₀ + 1) ≠ 0 := by
    have := (morse_branch_point x₀ z₀ h₀ h₁).1
    exact fun h => this (by unfold PXX; linear_combination -2 * h)
  -- centre, distance to the third root, and the divided difference, as functions of `w`
  let s : ℂ → ℂ := fun w => (y w + y (-w)) / (2 * y 0)
  let m : ℂ → ℂ := fun w => x₀ + w * (y w - y (-w)) / 2
  let ρ : ℂ → ℂ := fun w => (-(z₀ + w ^ 2 + 1) - 3 * m w) / (-(3 * x₀ + z₀ + 1))
  have hneg : ∀ w ∈ Metric.ball (0 : ℂ) R, -w ∈ Metric.ball (0 : ℂ) R := fun w hw => by
    simpa using hw
  have hyn : ContinuousOn (fun w => y (-w)) (Metric.ball 0 R) :=
    hyc.comp continuous_neg.continuousOn hneg
  have hsc : ContinuousOn s (Metric.ball 0 R) := (hyc.add hyn).div_const _
  have hmc : ContinuousOn m (Metric.ball 0 R) :=
    continuousOn_const.add ((continuousOn_id.mul (hyc.sub hyn)).div_const _)
  have hρc : ContinuousOn ρ (Metric.ball 0 R) := by
    refine ContinuousOn.div_const (ContinuousOn.sub ?_ (continuousOn_const.mul hmc)) _
    fun_prop
  have hB : Metric.ball (0 : ℂ) R ∈ 𝓝 (0 : ℂ) := Metric.ball_mem_nhds 0 hR
  have hs0 : s 0 = 1 := by simp only [s, neg_zero]; field_simp; ring
  have hρ0 : ρ 0 = 1 := by
    simp only [ρ, m]; rw [div_eq_one_iff_eq ha]; ring
  have es : ∀ᶠ w in 𝓝 (0 : ℂ), ‖s w - 1‖ < 1 / 2 := by
    have : Tendsto (fun w => ‖s w - 1‖) (𝓝 0) (𝓝 ‖s 0 - 1‖) :=
      ((hsc.continuousAt hB).sub continuousAt_const).norm
    rw [hs0, sub_self, norm_zero] at this
    exact this.eventually_lt_const (by norm_num)
  have eρ : ∀ᶠ w in 𝓝 (0 : ℂ), ‖ρ w - 1‖ < 1 / 2 := by
    have : Tendsto (fun w => ‖ρ w - 1‖) (𝓝 0) (𝓝 ‖ρ 0 - 1‖) :=
      ((hρc.continuousAt hB).sub continuousAt_const).norm
    rw [hρ0, sub_self, norm_zero] at this
    exact this.eventually_lt_const (by norm_num)
  obtain ⟨R', hR', hb⟩ := Metric.eventually_nhds_iff_ball.mp (es.and eρ)
  set A := ‖(2 * y 0) / (-(3 * x₀ + z₀ + 1))‖ with hA
  have hApos : 0 < A := norm_pos_iff.mpr (div_ne_zero (mul_ne_zero two_ne_zero hy0) ha)
  refine ⟨3 * ‖y 0‖, min (min R R') (1 / (2 * A)), by positivity, fun ε hε hlt => ?_⟩
  have hε1 : ε < R := hlt.trans_le ((min_le_left _ _).trans (min_le_left _ _))
  have hε2 : ε < R' := hlt.trans_le ((min_le_left _ _).trans (min_le_right _ _))
  have hε3 : ε * A < 1 / 2 := by
    have := hlt.trans_le (min_le_right _ _)
    rw [lt_div_iff₀ (by positivity)] at this; linarith
  let w : ℝ → ℂ := fun t => ε * exp (Real.pi * I * t)
  have hwc : Continuous w := by unfold w; fun_prop
  have hwn : ∀ t, ‖w t‖ = ε := fun t => by
    simp only [w]
    rw [norm_mul, show (Real.pi * I * t : ℂ) = ((Real.pi * t : ℝ) : ℂ) * I by push_cast; ring,
      norm_exp_ofReal_mul_I, mul_one, norm_real, Real.norm_of_nonneg hε.le]
  have hwR : ∀ t, w t ∈ Metric.ball (0 : ℂ) R := fun t => by simpa [hwn t] using hε1
  have hwR' : ∀ t, w t ∈ Metric.ball (0 : ℂ) R' := fun t => by simpa [hwn t] using hε2
  have hw1 : w 1 = -w 0 := by simp [w, exp_pi_mul_I]
  have hs1 : s (w 1) = s (w 0) := by rw [hw1]; simp only [s, neg_neg]; rw [add_comm]
  have hm1 : m (w 1) = m (w 0) := by rw [hw1]; simp only [m, neg_neg]; ring
  have hρ1 : ρ (w 1) = ρ (w 0) := by
    have : (w 1) ^ 2 = (w 0) ^ 2 := by rw [hw1]; ring
    simp only [ρ, hm1, this]
  have slit : ∀ {c : ℂ}, ‖c - 1‖ < 1 / 2 → c ∈ slitPlane := fun {c} hc => by
    left
    have := (abs_re_le_norm (c - 1)).trans_lt hc
    rw [abs_lt] at this; simp at this; linarith [this.1]
  -- the parameters
  let v : ℝ → ℂ := fun t => log (ρ (w t)) + log (-(3 * x₀ + z₀ + 1))
  let u : ℝ → ℂ := fun t => t * (Real.pi * I) +
    (log (s (w t)) + log (ε * (2 * y 0)) - v t)
  have hεy : (ε : ℂ) * (2 * y 0) ≠ 0 :=
    mul_ne_zero (ofReal_ne_zero.mpr hε.ne') (mul_ne_zero two_ne_zero hy0)
  have hsc' : Continuous fun t => s (w t) := hsc.comp_continuous hwc hwR
  have hρc' : Continuous fun t => ρ (w t) := hρc.comp_continuous hwc hwR
  have hmc' : Continuous fun t => m (w t) := hmc.comp_continuous hwc hwR
  have hvc : Continuous v :=
    (hρc'.clog fun t => slit (hb _ (hwR' t)).2).add continuous_const
  have huc : Continuous u := by
    have := hsc'.clog fun t => slit (hb _ (hwR' t)).1
    unfold u; fun_prop
  have hsne : ∀ t, s (w t) ≠ 0 := fun t => slitPlane_ne_zero (slit (hb _ (hwR' t)).1)
  have hρne : ∀ t, ρ (w t) ≠ 0 := fun t => slitPlane_ne_zero (slit (hb _ (hwR' t)).2)
  have hev : ∀ t, exp (v t) = -(z₀ + w t ^ 2 + 1) - 3 * m (w t) := fun t => by
    simp only [v]; rw [exp_add, exp_log (hρne t), exp_log ha]
    simp only [ρ]; rw [div_mul_cancel₀ _ ha]
  have heu : ∀ t, exp (v t + u t) = w t * (y (w t) + y (-w t)) := fun t => by
    have : v t + u t = Real.pi * I * t + (log (s (w t)) + log (ε * (2 * y 0))) := by
      simp only [u]; ring
    rw [this, exp_add, exp_add, exp_log (hsne t), exp_log hεy]
    simp only [s, w]; field_simp
  have hnear : ∀ t : ℝ, (m (w t), v t, u t) ∈ Near := fun t => by
    show (u t).re < Real.log 2
    have e1 : exp (u t) = w t * (y (w t) + y (-w t)) / exp (v t) :=
      eq_div_of_mul_eq (exp_ne_zero _) (by rw [← heu, exp_add (v t) (u t), mul_comm])
    have hS := (hb _ (hwR' t)).1
    have hρ' := (hb _ (hwR' t)).2
    have e2 : exp (u t) = w t * ((2 * y 0) / (-(3 * x₀ + z₀ + 1))) * (s (w t) / ρ (w t)) := by
      rw [e1, show exp (v t) = ρ (w t) * (-(3 * x₀ + z₀ + 1)) by
        simp only [v]; rw [exp_add, exp_log (hρne t), exp_log ha]]
      have := hρne t
      simp only [s]; field_simp
    have e3 : ‖exp (u t)‖ < 2 := by
      rw [e2, norm_mul, norm_mul, hwn t, ← hA, norm_div]
      have n1 : ‖s (w t)‖ ≤ 3 / 2 := by
        have := norm_add_le (s (w t) - 1) 1
        rw [sub_add_cancel, norm_one] at this; linarith
      have n2 : 1 / 2 ≤ ‖ρ (w t)‖ := by
        have := norm_sub_norm_le 1 (1 - ρ (w t))
        rw [sub_sub_cancel, norm_one, norm_sub_rev] at this; linarith
      have n3 : ‖s (w t)‖ / ‖ρ (w t)‖ ≤ 3 := by
        rw [div_le_iff₀ (by linarith)]; linarith
      have n4 : 0 ≤ ‖s (w t)‖ / ‖ρ (w t)‖ := by positivity
      have n5 : 0 < ε * A := by positivity
      nlinarith
    rw [norm_exp] at e3
    exact (Real.lt_log_iff_exp_lt two_pos).mpr e3
  have hm01 : (⟨(m (w 1), v 1, u 1), hnear 1⟩ : Near) = shift ⟨(m (w 0), v 0, u 0), hnear 0⟩ := by
    have hv1 : v 1 = v 0 := by simp only [v, hρ1]
    apply Subtype.ext
    simp only [shift, hm1, hv1, Prod.mk.injEq, true_and]
    simp only [u, hs1, hv1]; push_cast; ring
  refine ⟨⟨(m (w 0), v 0, u 0), hnear 0⟩,
    { toFun := fun t => ⟨(m (w t), v t, u t), hnear t⟩
      continuous_toFun := Continuous.subtype_mk
        ((hmc'.prodMk (hvc.prodMk huc)).comp continuous_subtype_val) _
      source' := by simp
      target' := by simpa using hm01 }, ?_, fun t X => ?_⟩
  · have e : cfg (m (w 0), v 0, u 0) 1 - cfg (m (w 0), v 0, u 0) 0 = w 0 * (2 * y 0 * s (w 0)) := by
      have : cfg (m (w 0), v 0, u 0) 1 - cfg (m (w 0), v 0, u 0) 0 = exp (v 0 + u 0) := by
        simp [cfg]
      rw [this, heu]; simp only [s]; field_simp
    have n1 : ‖s (w 0)‖ ≤ 3 / 2 := by
      have h1 := norm_add_le (s (w 0) - 1) 1
      have h2 := (hb _ (hwR' 0)).1
      rw [sub_add_cancel, norm_one] at h1; linarith
    show ‖cfg (m (w 0), v 0, u 0) 1 - cfg (m (w 0), v 0, u 0) 0‖ ≤ _
    rw [e, norm_mul (w 0), hwn 0, norm_mul (2 * y 0), norm_mul 2 (y 0), Complex.norm_ofNat]
    nlinarith [mul_le_mul_of_nonneg_left n1 (mul_nonneg hε.le (norm_nonneg (y 0)))]
  have hzt : z₀ + ε ^ 2 * exp (2 * Real.pi * I * (t : ℝ)) = z₀ + w t ^ 2 := by
    simp only [w]; rw [mul_pow, ← exp_nat_mul]; congr 3; push_cast; ring
  show _ = (X - cfg (m (w t), v t, u t) 0) * (X - cfg (m (w t), v t, u t) 1) *
    (X - cfg (m (w t), v t, u t) 2)
  have c0 : cfg (m (w t), v t, u t) 0 = x₀ + -w t * y (-w t) := by
    show m (w t) - exp (v t + u t) / 2 = _
    rw [heu]; simp only [m]; ring
  have c1 : cfg (m (w t), v t, u t) 1 = x₀ + w t * y (w t) := by
    show m (w t) + exp (v t + u t) / 2 = _
    rw [heu]; simp only [m]; ring
  have c2 : cfg (m (w t), v t, u t) 2 = -(z₀ + w t ^ 2 + 1) - (x₀ + -w t * y (-w t)) -
      (x₀ + w t * y (w t)) := by
    show m (w t) + exp (v t) = _
    rw [hev]; simp only [m]; ring
  have r0 := hyP _ (hneg _ (hwR t))
  have r1 := hyP _ (hwR t)
  rw [neg_sq] at r0
  have hne : x₀ + -w t * y (-w t) ≠ x₀ + w t * y (w t) := fun h => by
    have : exp (v t + u t) = 0 := by rw [heu]; linear_combination -h
    exact exp_ne_zero _ this
  rw [hzt, c0, c1, c2]
  exact P_eq_prod r0 r1 hne X

end QOU.Mass.RootHalfTurn
