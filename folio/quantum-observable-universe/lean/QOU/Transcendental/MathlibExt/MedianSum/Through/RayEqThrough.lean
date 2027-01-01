import QOU.Transcendental.MathlibExt.MedianSum.Through.TendstoFactor

/-!
# The mean of the ray integrals on the two sides of `w`: `ray_eq_through`

A step of `Through`.

Archimedean step: T2 ray_eq_through
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- The one-sided limit of the ray integral. -/
theorem ray_eq_through {G : ℂ → ℂ} (hG : RayDecay G) (a : ℝ) {p : ℝ} (hp : 0 < p) {w : ℂ}
    (hw : 0 < w.im) {σ : ℝ} (hσ : σ = 1 ∨ σ = -1) {β : ℝ} (h0 : 0 < β) (h1 : β < Real.pi)
    (hβ : 0 < σ * (β - w.arg)) :
    ray G a p β w = ∫ x : ℝ, G (exp x * w) * exp (a * (x + log w)) * kern p σ x ∧
      Integrable fun x : ℝ => G (exp x * w) * exp (a * (x + log w)) * kern p σ x := by
  have hw0 : w ≠ 0 := fun h0 => by simp [h0] at hw
  have ha0 : 0 < w.arg := by
    refine lt_of_le_of_ne (arg_nonneg_iff.2 hw.le) fun h0 => ?_
    exact hw.ne' (arg_eq_zero_iff.1 h0.symm).2
  have ha1 : w.arg < Real.pi := arg_lt_pi_iff.2 (.inr hw.ne')
  set d := |β - w.arg| with hd
  have hd0 : 0 < d := abs_pos.2 fun h => by simp [h] at hβ
  have hd1 : β = w.arg + σ * d := by
    rcases hσ with rfl | rfl
    · rw [hd, abs_of_pos (by linarith)]; ring
    · rw [hd, abs_of_neg (by linarith)]; ring
  set F : ℝ → ℝ → ℂ := fun δ x => intg G a p w ((x + Real.log ‖w‖ : ℝ) + (w.arg + σ * δ : ℝ) * I)
  have hF : ∀ δ x, F δ x = G (exp ((x : ℂ) + log w + (σ * δ : ℝ) * I)) *
      exp (a * ((x : ℂ) + log w + (σ * δ : ℝ) * I)) *
      (1 - exp (-((x : ℂ) + (σ * δ : ℝ) * I))) ^ (p : ℂ) := fun δ x => by
    have e1 : ((x + Real.log ‖w‖ : ℝ) : ℂ) + (w.arg + σ * δ : ℝ) * I =
        (x : ℂ) + log w + (σ * δ : ℝ) * I := by
      rw [log]; push_cast; ring
    have e2 : w * exp (-((x : ℂ) + log w + (σ * δ : ℝ) * I)) =
        exp (-((x : ℂ) + (σ * δ : ℝ) * I)) := by
      conv_lhs => rw [← exp_log hw0]
      rw [← exp_add]; congr 1; rw [exp_log hw0]; ring
    simp only [F, intg]
    rw [e1, e2]
  -- the integral does not depend on `δ`
  have hconst : ∀ δ ∈ Ioc 0 d, ∫ x, F δ x = ray G a p β w := fun δ hδ => by
    have e1 : ∫ x, F δ x = ray G a p (w.arg + σ * δ) w := by
      rw [ray]
      exact integral_add_right_eq_self
        (fun x : ℝ => intg G a p w ((x : ℂ) + (w.arg + σ * δ : ℝ) * I)) (Real.log ‖w‖)
    rw [e1]
    rcases hσ with rfl | rfl
    · exact ray_eq hG a p (by linarith [hδ.1]) (by linarith [hδ.2]) h1 hw (.inr (by linarith
          [hδ.1]))
    · exact (ray_eq hG a p h0 (by linarith [hδ.2]) (by linarith [hδ.1]) hw
        (.inl (by linarith [hδ.1]))).symm
  -- a uniform bound
  have hsin : ∀ δ ∈ Icc 0 d, 0 < Real.sin (w.arg + σ * δ) := fun δ hδ => by
    refine Real.sin_pos_of_pos_of_lt_pi ?_ ?_ <;> rcases hσ with rfl | rfl <;>
      linarith [hδ.1, hδ.2]
  obtain ⟨m, hm, hm'⟩ := isCompact_Icc.exists_isMinOn ⟨0, left_mem_Icc.2 hd0.le⟩
    (f := fun δ => Real.sin (w.arg + σ * δ)) (by fun_prop : Continuous _).continuousOn
  obtain ⟨K, -, hK⟩ := intg_bound_nonneg hG a hp.le (hsin m hm) w
  have hbd : ∀ δ ∈ Icc 0 d, ∀ x, ‖F δ x‖ ≤ K * (1 + |x + Real.log ‖w‖|) ^ (-2 : ℝ) :=
    fun δ hδ x => by
      have := hK ((x + Real.log ‖w‖ : ℝ) + (w.arg + σ * δ : ℝ) * I) (by
        simpa using hm' hδ)
      rwa [show ((x + Real.log ‖w‖ : ℝ) + (w.arg + σ * δ : ℝ) * I : ℂ).re = x + Real.log ‖w‖ by
        simp] at this
  have hbi : Integrable fun x : ℝ => K * (1 + |x + Real.log ‖w‖|) ^ (-2 : ℝ) :=
    (integrable_bracket.comp_add_right (Real.log ‖w‖)).const_mul K
  have hev : ∀ᶠ δ : ℝ in 𝓝[>] 0, δ ∈ Ioc 0 d := Ioc_mem_nhdsGT hd0
  have hdpi : d < Real.pi := abs_lt.2 ⟨by linarith, by linarith⟩
  have hmeas : ∀ δ ∈ Ioc 0 d, AEStronglyMeasurable (F δ) volume := fun δ hδ => by
    have e1 : Real.sin (w.arg - (w.arg + σ * δ)) ≠ 0 := by
      have := (Real.sin_pos_of_pos_of_lt_pi hδ.1 (hδ.2.trans_lt hdpi)).ne'
      rcases hσ with rfl | rfl <;> simpa using this
    exact ((continuous_intg hG a p (hsin δ ⟨hδ.1.le, hδ.2⟩) (neg_factor_mem hw0 e1)).comp
      (continuous_id.add (continuous_const (y := Real.log ‖w‖)))).aestronglyMeasurable
  have hlim : ∀ x, Tendsto (fun δ => F δ x) (𝓝[>] 0)
      (𝓝 (G (exp x * w) * exp (a * (x + log w)) * kern p σ x)) := fun x => by
    simp only [hF]
    refine Tendsto.mul ?_ (tendsto_factor hp hσ x)
    have e1 : Tendsto (fun δ : ℝ => (x : ℂ) + log w + (σ * δ : ℝ) * I) (𝓝[>] 0)
        (𝓝 ((x : ℂ) + log w)) := by
      have : Continuous fun δ : ℝ => (x : ℂ) + log w + (σ * δ : ℝ) * I := by fun_prop
      simpa using (this.tendsto 0).mono_left (nhdsWithin_le_nhds (s := Ioi 0))
    have e2 : exp ((x : ℂ) + log w) = exp x * w := by rw [exp_add, exp_log hw0]
    have e3 : ContinuousAt G (exp ((x : ℂ) + log w)) := (hG.holo _ (by
      rw [e2, ← ofReal_exp, im_ofReal_mul]; positivity)).continuousAt
    have e4 := (e3.tendsto).comp ((continuous_exp.tendsto _).comp e1)
    rw [e2] at e4
    exact e4.mul ((continuous_exp.tendsto _).comp (e1.const_mul (a : ℂ)))
  have hT := tendsto_integral_filter_of_dominated_convergence _ (hev.mono hmeas)
    (hev.mono fun δ hδ => .of_forall (hbd δ ⟨hδ.1.le, hδ.2⟩)) hbi (.of_forall hlim)
  refine ⟨tendsto_nhds_unique (tendsto_const_nhds.congr' (hev.mono fun δ hδ => (hconst δ hδ).symm))
    hT, ?_⟩
  have hu : ∀ n : ℕ, d / (n + 1) ∈ Ioc 0 d := fun n =>
    ⟨by positivity, div_le_self hd0.le (by linarith [n.cast_nonneg (α := ℝ)])⟩
  have hu' : Tendsto (fun n : ℕ => d / (n + 1)) atTop (𝓝[>] 0) :=
    tendsto_nhdsWithin_iff.2 ⟨tendsto_const_nhds.div_atTop
      (tendsto_atTop_add_const_right _ _ tendsto_natCast_atTop_atTop), .of_forall fun n => (hu n).1⟩
  refine hbi.mono' (aestronglyMeasurable_of_tendsto_ae atTop (f := fun n : ℕ => F (d / (n + 1)))
    (fun n => hmeas _ (hu n)) (.of_forall fun x => (hlim x).comp hu')) (.of_forall fun x => ?_)
  · exact le_of_tendsto (hlim x).norm (hev.mono fun δ hδ => hbd δ ⟨hδ.1.le, hδ.2⟩ x)

end MathlibExt.MedianSum
