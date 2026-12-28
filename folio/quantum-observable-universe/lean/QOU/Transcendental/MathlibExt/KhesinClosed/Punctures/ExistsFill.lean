import QOU.Transcendental.MathlibExt.KhesinClosed.Punctures.ContinuousOnDirRight

/-!
# The winding number on a disc with finitely many punctures: `exists_fill`

One step towards `isVar_punctured`; see `Punctures.lean`.

Archimedean step: T2 exists_fill
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

/-- A puncture with winding number zero can be filled in, with a change of the map only near it. -/
lemma exists_fill {g : ℂ → Circle} {Z : Set ℂ} {z : ℂ} {r : ℝ} (hr : 0 < r)
    (hg : ContinuousOn g (Metric.closedBall 0 1 \ Z))
    (hb : Metric.closedBall z r ⊆ Metric.ball 0 1) (hZ : ∀ w ∈ Metric.closedBall z r, w ∈ Z → w = z)
    (h0 : IsVar (fun s => g (ring z r s)) 0 1 0) :
    ∃ g' : ℂ → Circle, ContinuousOn g' (Metric.closedBall 0 1 \ (Z \ {z})) ∧
      ∀ w, r ≤ ‖w - z‖ → g' w = g w := by
  have hsph : ∀ u : Circle, z + r * (u : ℂ) ∈ Metric.closedBall (0 : ℂ) 1 \ Z := fun u => by
    have h1 : z + r * (u : ℂ) ∈ Metric.closedBall z r := by
      rw [Metric.mem_closedBall, dist_eq_norm, add_sub_cancel_left, norm_mul, Circle.norm_coe,
        mul_one, Complex.norm_real, Real.norm_of_nonneg hr.le]
    refine ⟨Metric.ball_subset_closedBall (hb h1), fun h2 => ?_⟩
    have h3 := hZ _ h1 h2
    simp [hr.ne', u.coe_ne_zero] at h3
  have hc : Continuous fun u : Circle => g (z + r * (u : ℂ)) :=
    hg.comp_continuous (continuous_const.add (continuous_const.mul continuous_subtype_val)) hsph
  obtain ⟨φ, hφc, hφ⟩ := exists_angle hc h0
  obtain ⟨A, hA⟩ := isCompact_univ.exists_bound_of_continuousOn hφc.continuousOn
  let push : ℂ → ℂ := fun w => z + (max ‖w - z‖ r : ℝ) * (dir z w : ℂ)
  let g' : ℂ → Circle := fun w =>
    g (push w) * Circle.exp (-((1 - min (‖w - z‖ / r) 1) * φ (dir z w)))
  have hpush1 : ∀ w, r ≤ ‖w - z‖ → push w = w := fun w hw => by
    change z + (max ‖w - z‖ r : ℝ) * (dir z w : ℂ) = w
    rw [max_eq_left hw]; exact add_dir z w
  have hpush2 : ∀ w, ‖w - z‖ ≤ r → push w = z + r * (dir z w : ℂ) := fun w hw => by
    change z + (max ‖w - z‖ r : ℝ) * (dir z w : ℂ) = _
    rw [max_eq_right hw]
  have hin : ∀ w, ‖w - z‖ ≤ r → g' w = Circle.exp (‖w - z‖ / r * φ (dir z w)) := fun w hw => by
    change g (push w) * Circle.exp _ = _
    rw [hpush2 w hw, hφ, ← Circle.exp_add, min_eq_left ((div_le_one hr).2 hw)]
    congr 1; ring
  refine ⟨g', fun w hw => ?_, fun w hw => ?_⟩
  · rcases eq_or_ne w z with rfl | hne
    · have h1 : Tendsto (fun v : ℂ => ‖v - w‖ / r * φ (dir w v)) (𝓝 w) (𝓝 0) := by
        have h2 : Tendsto (fun v : ℂ => ‖v - w‖ / r * A) (𝓝 w) (𝓝 0) := by
          have h3 : Continuous fun v : ℂ => ‖v - w‖ / r * A := by fun_prop
          have := h3.tendsto w
          simpa using this
        refine squeeze_zero_norm (fun v => ?_) h2
        rw [norm_mul, Real.norm_of_nonneg (by positivity)]
        exact mul_le_mul_of_nonneg_left (hA _ (mem_univ _)) (by positivity)
      have h4 : ContinuousAt g' w := by
        have h5 : g' w = Circle.exp 0 := by rw [hin w (by simpa using hr.le)]; simp
        change Tendsto g' (𝓝 w) (𝓝 (g' w))
        rw [h5]
        refine ((Circle.exp.continuous.tendsto 0).comp h1).congr' ?_
        filter_upwards [Metric.closedBall_mem_nhds w hr] with v hv
        rw [Metric.mem_closedBall, dist_eq_norm] at hv
        exact (hin v hv).symm
      exact h4.continuousWithinAt
    · have hO : {v : ℂ | v ≠ z} ∈ 𝓝 w := isOpen_ne.mem_nhds hne
      rw [← continuousWithinAt_inter hO]
      have hd : ContinuousOn (dir z) ((Metric.closedBall 0 1 \ (Z \ {z})) ∩ {v | v ≠ z}) :=
        (continuousOn_dir_right z).mono inter_subset_right
      have hp : ContinuousOn push ((Metric.closedBall 0 1 \ (Z \ {z})) ∩ {v | v ≠ z}) := by
        refine continuousOn_const.add
            (ContinuousOn.mul ?_ (continuous_subtype_val.comp_continuousOn hd))
        exact (Complex.continuous_ofReal.comp (by fun_prop)).continuousOn
      have hm : MapsTo push ((Metric.closedBall 0 1 \ (Z \ {z})) ∩ {v | v ≠ z})
          (Metric.closedBall 0 1 \ Z) := fun v hv => by
        rcases le_total r ‖v - z‖ with h1 | h1
        · rw [hpush1 v h1]
          exact ⟨hv.1.1, fun h2 => hv.1.2 ⟨h2, hv.2⟩⟩
        · rw [hpush2 v h1]; exact hsph _
      refine ((hg.comp hp hm).mul (Circle.exp.continuous.comp_continuousOn ?_)) w ⟨hw, hne⟩
      exact (ContinuousOn.mul (by fun_prop) (hφc.comp_continuousOn hd)).neg
  · change g (push w) * Circle.exp _ = _
    rw [hpush1 w hw, min_eq_right ((one_le_div hr).2 hw)]
    simp

end MathlibExt.KhesinClosed
