import QOU.Transcendental.MathlibExt.KhesinClosed.Phase
import Mathlib.Topology.OpenPartialHomeomorph

/-!
# The circle map of a small loop in a space with a chart onto `ℝ³`

Let `k` be a homeomorphism of an open set `O` of a Hausdorff space `M` onto `ℝ³`, and `η` a closed
curve in `ℝ³`. The circle map of `η` is extended by `1` from `O` to `M` (`circleMap`). It is
continuous off the curve, because it tends to `1` at infinity (`continuousOn_circleMap`).

`windingNo k a η b L` is the winding number of the circle map of `η` along the curve `b` in `M`,
the linking number of the small loop `η` with `b`. It is an integer for a loop `b`, it does not
change when `b` or `η` are deformed without meeting each other, and in the chart it is Gauss's
linking integral.

Archimedean step: T2 winding number of the solid angle
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

/-! ### The turn of a curve in the circle -/

lemma exists_turn (f : ℝ → Circle) (s t : ℝ) :
    ∃ w, s ≤ t → ContinuousOn f (Icc s t) → IsVar f s t w := by
  by_cases h : s ≤ t ∧ ContinuousOn f (Icc s t)
  · obtain ⟨w, hw⟩ := exists_isVar h.1 h.2
    exact ⟨w, fun _ _ => hw⟩
  · exact ⟨0, fun h1 h2 => absurd ⟨h1, h2⟩ h⟩

/-- The variation of the angle along `f` from `s` to `t`. -/
noncomputable def turn (f : ℝ → Circle) (s t : ℝ) : ℝ := (exists_turn f s t).choose

lemma isVar_turn {f : ℝ → Circle} {s t : ℝ} (hst : s ≤ t) (hf : ContinuousOn f (Icc s t)) :
    IsVar f s t (turn f s t) := (exists_turn f s t).choose_spec hst hf

lemma IsVar.continuousOn {f : ℝ → Circle} {s t w : ℝ} (h : IsVar f s t w) :
    ContinuousOn f (Icc s t) := by
  obtain ⟨θ, h1, h2, -⟩ := h
  exact (Circle.exp.continuous.comp_continuousOn h1).congr h2

lemma IsVar.turn_eq {f : ℝ → Circle} {s t w : ℝ} (hst : s ≤ t) (h : IsVar f s t w) :
    turn f s t = w := (isVar_turn hst h.continuousOn).unique hst h

/-! ### The circle map -/

variable {M : Type*} [TopologicalSpace M]

/-- The circle map of the curve `η` in the chart `k`, extended by `1`. -/
noncomputable def circleMap (k : OpenPartialHomeomorph M E3) (a : ℝ) (η : ℝ → E3) : M → Circle :=
  k.source.mulIndicator fun x => phase a η (k x)

variable {k : OpenPartialHomeomorph M E3} {a : ℝ} {η η' : ℝ → E3}

lemma circleMap_of_mem {x : M} (hx : x ∈ k.source) : circleMap k a η x = phase a η (k x) :=
  mulIndicator_of_mem hx _

lemma circleMap_of_notMem {x : M} (hx : x ∉ k.source) : circleMap k a η x = 1 :=
  mulIndicator_of_notMem hx _

lemma ne_of_ne_symm {x : M} (hx : x ∈ k.source) {z : E3}
    (h : x ≠ k.symm z) : k x ≠ z := fun e => h (by rw [← e, k.left_inv hx])

/-- Near a point off the chart domain, the coordinates are large. -/
lemma eventually_far [T2Space M] (hk : k.target = univ) {x : M} (hx : x ∉ k.source) (R : ℝ) :
    ∀ᶠ y in 𝓝 x, y ∈ k.source → R < nrm (k y) := by
  have h1 : IsCompact {z : E3 | nrm z ≤ R} := by
    refine Metric.isCompact_of_isClosed_isBounded
      (isClosed_le continuous_nrm continuous_const) ?_
    refine (Metric.isBounded_closedBall (x := (0 : E3)) (r := max R 0)).subset fun z hz => ?_
    rw [mem_closedBall_zero_iff, pi_norm_le_iff_of_nonneg (le_max_right _ _)]
    exact fun i => (abs_apply_le_nrm z i).trans (le_trans hz (le_max_left _ _))
  have h2 : IsCompact (k.symm '' {z : E3 | nrm z ≤ R}) :=
    h1.image_of_continuousOn (k.continuousOn_symm.mono (by rw [hk]; exact subset_univ _))
  have h3 : x ∉ k.symm '' {z : E3 | nrm z ≤ R} := by
    rintro ⟨z, -, rfl⟩
    exact hx (k.map_target (by rw [hk]; exact mem_univ _))
  filter_upwards [h2.isClosed.isOpen_compl.mem_nhds h3] with y hy hys
  by_contra h
  exact hy ⟨k y, not_lt.1 h, k.left_inv hys⟩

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

lemma continuousOn_circleMap_single [T2Space M] (hk : k.target = univ) (h : ClosedCurve a η) :
    ContinuousOn (circleMap k a η) {x | ∀ t ∈ Icc 0 a, x ≠ k.symm (η t)} := by
  have h1 := (continuousOn_circleMap hk h h).comp (f := fun x : M => ((0 : ℝ), x))
    (s := {x | ∀ t ∈ Icc 0 a, x ≠ k.symm (η t)}) (by fun_prop)
    fun x hx => ⟨⟨le_rfl, zero_le_one⟩, by rw [seg_zero]; exact hx⟩
  simpa only [Function.comp_def, seg_zero] using h1

/-! ### The winding number -/

/-- The winding number of the circle map of `η` along `b : [0, L] → M`. -/
noncomputable def windingNo (k : OpenPartialHomeomorph M E3) (a : ℝ) (η : ℝ → E3) (b : ℝ → M)
    (L : ℝ) : ℝ := turn (fun s => circleMap k a η (b s)) 0 L / (2 * π)

section

variable [T2Space M] (hk : k.target = univ) (h : ClosedCurve a η) (h' : ClosedCurve a η')
  {b : ℝ → M} {L : ℝ} (hL : 0 ≤ L)

include hk h in
lemma continuousOn_circleMap_comp (hb : ContinuousOn b (Icc 0 L))
    (hd : ∀ s ∈ Icc 0 L, ∀ t ∈ Icc 0 a, b s ≠ k.symm (η t)) :
    ContinuousOn (fun s => circleMap k a η (b s)) (Icc 0 L) :=
  (continuousOn_circleMap_single hk h).comp hb hd

include hk h hL in
/-- The winding number along a loop is an integer. -/
lemma exists_int_windingNo (hb : ContinuousOn b (Icc 0 L)) (hbc : b L = b 0)
    (hd : ∀ s ∈ Icc 0 L, ∀ t ∈ Icc 0 a, b s ≠ k.symm (η t)) :
    ∃ n : ℤ, windingNo k a η b L = n := by
  obtain ⟨n, hn⟩ := (isVar_turn hL (continuousOn_circleMap_comp hk h hb hd)).exists_int hL
    (by rw [hbc])
  have := two_pi_pos.ne'
  exact ⟨n, by rw [windingNo, hn]; field_simp⟩

include hk h hL in
/-- The winding number does not change when the loop `b` is deformed off the curve. -/
theorem windingNo_deform {H : ℝ → ℝ → M}
    (hH : ContinuousOn (fun p : ℝ × ℝ => H p.1 p.2) (Icc 0 1 ×ˢ Icc 0 L))
    (hc : ∀ τ ∈ Icc (0 : ℝ) 1, H τ L = H τ 0)
    (hd : ∀ τ ∈ Icc (0 : ℝ) 1, ∀ s ∈ Icc 0 L, ∀ t ∈ Icc 0 a, H τ s ≠ k.symm (η t)) :
    windingNo k a η (H 0) L = windingNo k a η (H 1) L := by
  have h1 : ContinuousOn (fun p : ℝ × ℝ => circleMap k a η (H p.1 p.2)) (Icc 0 1 ×ˢ Icc 0 L) :=
    (continuousOn_circleMap_single hk h).comp hH fun p hp => hd p.1 hp.1 p.2 hp.2
  have h2 : ∀ τ ∈ Icc (0 : ℝ) 1, IsVar (fun s => circleMap k a η (H τ s)) 0 L
      (turn (fun s => circleMap k a η (H τ s)) 0 L) := fun τ hτ =>
    isVar_turn hL (h1.comp (f := fun s => (τ, s)) (by fun_prop) fun s hs => ⟨hτ, hs⟩)
  exact congrArg (· / (2 * π)) (IsVar.deform hL
    (H := fun τ s => circleMap k a η (H τ s)) h1 (fun τ hτ => by beta_reduce; rw [hc τ hτ])
    (h2 0 ⟨le_rfl, zero_le_one⟩) (h2 1 ⟨zero_le_one, le_rfl⟩))

include hk h h' hL in
/-- The winding number does not change when `η` moves straight to `η'` in the chart, off `b`. -/
theorem windingNo_seg (hb : ContinuousOn b (Icc 0 L)) (hbc : b L = b 0)
    (hd : ∀ τ ∈ Icc (0 : ℝ) 1, ∀ s ∈ Icc 0 L, ∀ t ∈ Icc 0 a, b s ≠ k.symm (seg η η' τ t)) :
    windingNo k a η b L = windingNo k a η' b L := by
  have h1 : ContinuousOn (fun p : ℝ × ℝ => circleMap k a (seg η η' p.1) (b p.2))
      (Icc 0 1 ×ˢ Icc 0 L) :=
    (continuousOn_circleMap hk h h').comp (f := fun p : ℝ × ℝ => (p.1, b p.2))
      (continuousOn_fst.prodMk (hb.comp continuousOn_snd fun p hp => hp.2))
      fun p hp => ⟨hp.1, hd p.1 hp.1 p.2 hp.2⟩
  have h2 : ∀ τ ∈ Icc (0 : ℝ) 1, IsVar (fun s => circleMap k a (seg η η' τ) (b s)) 0 L
      (turn (fun s => circleMap k a (seg η η' τ) (b s)) 0 L) := fun τ hτ =>
    isVar_turn hL (h1.comp (f := fun s => (τ, s)) (by fun_prop) fun s hs => ⟨hτ, hs⟩)
  have h3 := congrArg (· / (2 * π)) (IsVar.deform hL
    (H := fun τ s => circleMap k a (seg η η' τ) (b s)) h1
    (fun τ _ => by beta_reduce; rw [hbc]) (h2 0 ⟨le_rfl, zero_le_one⟩) (h2 1 ⟨zero_le_one, le_rfl⟩))
  simpa only [seg_zero, seg_one, windingNo] using h3

omit [T2Space M] in
/-- A constant curve has no winding number. -/
lemma windingNo_const (ha : 0 ≤ a) (hL : 0 ≤ L) {c : E3} (hd : ∀ s ∈ Icc 0 L, b s ≠ k.symm c) :
    windingNo k a (fun _ => c) b L = 0 := by
  have h1 : IsVar (fun s => circleMap k a (fun _ => c) (b s)) 0 L 0 := by
    refine (IsVar.const 1 0 L).congr fun s hs => ?_
    by_cases h : b s ∈ k.source
    · rw [circleMap_of_mem h, phase_const a ha (ne_of_ne_symm h (hd s hs))]
    · exact circleMap_of_notMem h
  rw [windingNo, h1.turn_eq hL, zero_div]

end

end MathlibExt.KhesinClosed
