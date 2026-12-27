import QOU.Transcendental.MathlibExt.KhesinClosed.CircleMap.EventuallyFar

/-!
# The circle map of a small loop in a space with a chart onto `ℝ³`: `continuousOn_circleMap`

One step towards `windingNo_const`; see `CircleMap.lean`.

Archimedean step: T2 continuousOn_circleMap
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {M : Type*} [TopologicalSpace M]
variable {k : OpenPartialHomeomorph M E3} {a : ℝ} {η η' : ℝ → E3}

/-- **The circle map is continuous off the curve, also along a straight deformation.** -/
theorem continuousOn_circleMap [T2Space M] (hk : k.target = univ) (h : ClosedCurve a η)
    (h' : ClosedCurve a η') :
    ContinuousOn (fun q : ℝ × M => circleMap k a (seg η η' q.1) q.2)
      {q | q.1 ∈ Icc (0 : ℝ) 1 ∧ ∀ t ∈ Icc 0 a, q.2 ≠ k.symm (seg η η' q.1 t)} := by
  rintro ⟨τ, x⟩ ⟨hτ, hx⟩
  by_cases hxs : x ∈ k.source
  · have hO : ∀ᶠ q : ℝ × M in 𝓝 (τ, x), q.2 ∈ k.source :=
      continuousAt_snd.eventually (k.open_source.mem_nhds hxs)
    have h1 : ContinuousWithinAt (fun q : ℝ × M => phase a (seg η η' q.1) (k q.2))
        ({q | q.1 ∈ Icc (0 : ℝ) 1 ∧ ∀ t ∈ Icc 0 a, q.2 ≠ k.symm (seg η η' q.1 t)} ∩
          {q | q.2 ∈ k.source}) (τ, x) := by
      refine ContinuousWithinAt.comp (g := fun q : ℝ × E3 => phase a (seg η η' q.1) q.2)
        (f := fun q : ℝ × M => (q.1, k q.2)) (continuousOn_phase h h' (τ, k x)
        ⟨hτ, fun t ht => ne_of_ne_symm hxs (hx t ht)⟩) ?_ ?_
      · exact continuousWithinAt_fst.prodMk ((k.continuousAt hxs).comp_continuousWithinAt
          (f := Prod.snd) continuousWithinAt_snd)
      · exact fun q hq => ⟨hq.1.1, fun t ht => ne_of_ne_symm hq.2 (hq.1.2 t ht)⟩
    rw [continuousWithinAt_inter hO] at h1
    refine h1.congr_of_eventuallyEq ?_ (circleMap_of_mem hxs)
    filter_upwards [mem_nhdsWithin_of_mem_nhds hO] with q hq using circleMap_of_mem hq
  · -- a bound for the curves and their velocities
    obtain ⟨C, hC, B, hB0, hB⟩ := h.seg_deriv h'
    obtain ⟨ρ, hρ⟩ := ((isCompact_Icc (a := (0 : ℝ)) (b := 1)).prod
      (isCompact_Icc (a := (0 : ℝ)) (b := a))).exists_bound_of_continuousOn
      (continuous_nrm.comp_continuousOn (h.continuousOn_seg h'))
    obtain ⟨K, hK0, hK⟩ : ∃ K, 0 ≤ K ∧ ∀ v : E3, nrm v ≤ K * ‖v‖ := by
      let e := (PiLp.continuousLinearEquiv 2 ℝ fun _ : Fin 3 => ℝ).symm
      exact ⟨‖(e : E3 →L[ℝ] EuclideanSpace ℝ (Fin 3))‖, norm_nonneg _, fun v =>
        (e : E3 →L[ℝ] EuclideanSpace ℝ (Fin 3)).le_opNorm v⟩
    have hBa : ∀ σ ∈ Icc (0 : ℝ) 1, ∀ᵐ t ∂volume.restrict (Ioc 0 a),
        nrm (deriv (seg η η' σ) t) ≤ K * B := fun σ hσ => by
      rw [ae_restrict_iff' measurableSet_Ioc]
      filter_upwards [(hC.insert a).ae_notMem volume] with t ht hta
      rw [mem_insert_iff, not_or] at ht
      obtain ⟨h1, h2⟩ := hB t ⟨⟨hta.1, lt_of_le_of_ne hta.2 ht.1⟩, ht.2⟩ σ hσ
      rw [h1.deriv]
      exact (hK _).trans (mul_le_mul_of_nonneg_left h2 hK0)
    have ha := h.nonneg
    change Tendsto _ _ (𝓝 (circleMap k a (seg η η' τ) x))
    rw [circleMap_of_notMem hxs]
    have hexp : Tendsto (fun c : ℝ => Circle.exp c) (𝓝 0) (𝓝 1) := by
      have := Circle.exp.continuous.tendsto 0
      rwa [Circle.exp_zero] at this
    refine fun s hs => ?_
    obtain ⟨ε, hε, hεs⟩ := Metric.mem_nhds_iff.1 (hexp hs)
    have hfar := eventually_far hk hxs (ρ + 1 + K * B * a / ε + 1)
    have hKBa : 0 ≤ K * B * a := by positivity
    rw [mem_map]
    filter_upwards [self_mem_nhdsWithin,
      mem_nhdsWithin_of_mem_nhds ((continuous_snd.tendsto (τ, x)).eventually hfar)] with q hq hq'
    by_cases hqs : q.2 ∈ k.source
    · have h2 := hq' hqs
      have h3 : 0 ≤ K * B * a / ε := by positivity
      obtain ⟨c, hc, hce⟩ := phase_far (h.seg_closed h' hq.1) (by positivity : 0 ≤ K * B)
        (fun t ht => (le_abs_self _).trans (hρ (q.1, t) ⟨hq.1, ht⟩)) (hBa q.1 hq.1)
        (x := k q.2) (by linarith)
      change circleMap k a (seg η η' q.1) q.2 ∈ s
      rw [circleMap_of_mem hqs, hce]
      refine hεs ?_
      rw [mem_ball_zero_iff, Real.norm_eq_abs]
      refine hc.trans_lt ?_
      rw [div_lt_iff₀ (by linarith)]
      have h4 : K * B * a = ε * (K * B * a / ε) := by field_simp
      rw [h4]
      exact mul_lt_mul_of_pos_left (by linarith) hε
    · change circleMap k a (seg η η' q.1) q.2 ∈ s
      rw [circleMap_of_notMem hqs]
      exact mem_of_mem_nhds hs

end MathlibExt.KhesinClosed
