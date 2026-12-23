import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra

/-!
# The linking integrals on the 3-sphere

`link_parInt` and `link_leftInt`: the formula with parallel transport and the formula with left translation. The pairs of antipodal points
of the two curves, where the integrands have arbitrary values, do not matter: for almost all of them the velocity of the first
curve is `0` (`ae_vel_zero`). The two integrands differ by a mixed second derivative, whose integral over two closed curves vanishes
(`integral_mixed`).

Archimedean step: T2 the linking integrals on the 3-sphere

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 1.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology

namespace QOU.FluidDynamics.S3

/-- A curve takes a given value with a nonzero velocity only at countably many times. -/
lemma countable_level (x : ℝ → E4) (e : E4) : {s | x s = e ∧ HasDerivAt x (deriv x s) s ∧ deriv x s ≠ 0}.Countable := by
  have h0 := countable_setOf_isolated_right_within (s := {s | x s = e})
  refine h0.mono fun s hs => ?_
  refine ⟨hs.1, ?_⟩
  have h1 : ∀ᶠ z in 𝓝[≠] s, x z ≠ e := hs.2.1.eventually_ne hs.2.2
  rw [← Filter.empty_mem_iff_bot]
  have h2 : {s | x s = e} ∩ Ioi s ⊆ {s}ᶜ := fun z hz => (ne_of_gt hz.2 : z ≠ s)
  filter_upwards [nhdsWithin_mono s h2 h1, self_mem_nhdsWithin] with z hz hz'
  exact hz hz'.1

/-- At almost every pair of parameters with `x s = -y t` the velocity `x' s` is `0`. -/
lemma ae_vel_zero {a b : ℝ} {x y : ℝ → E4} (hx : Closed4 a x) (hy : Closed4 b y) :
    ∀ᵐ c ∂volume.restrict (Ioc 0 a ×ˢ Ioc 0 b), y c.2 = -x c.1 → deriv x c.1 = 0 := by
  obtain ⟨B, hB⟩ := ae_reg_pair hx hy
  let K : Set (ℝ × ℝ) := (Icc 0 a ×ˢ Icc 0 b) ∩ (fun c => x c.1 + y c.2) ⁻¹' {0}
  have hK : IsClosed K := by
    refine ContinuousOn.preimage_isClosed_of_isClosed ?_ (isClosed_Icc.prod isClosed_Icc) isClosed_singleton
    exact (hx.cont.comp (by fun_prop) fun c hc => hc.1).add (hy.cont.comp (by fun_prop) fun c hc => hc.2)
  let S : Set (ℝ × ℝ) := K ∩ {c | HasDerivAt x (deriv x c.1) c.1 ∧ deriv x c.1 ≠ 0}
  have hS : MeasurableSet S := by
    refine hK.measurableSet.inter (MeasurableSet.inter ?_ ?_)
    · have : {c : ℝ × ℝ | HasDerivAt x (deriv x c.1) c.1} = Prod.fst ⁻¹' {s | DifferentiableAt ℝ x s} := by
        ext c; exact ⟨fun h => h.differentiableAt, fun h => h.hasDerivAt⟩
      change MeasurableSet {c : ℝ × ℝ | HasDerivAt x (deriv x c.1) c.1}
      rw [this]; exact measurable_fst (measurableSet_of_differentiableAt ℝ x)
    · exact ((measurable_deriv x).comp measurable_fst) (measurableSet_singleton 0).compl
  have h0 : (volume : Measure (ℝ × ℝ)) S = 0 := by
    rw [Measure.volume_eq_prod, Measure.prod_apply_symm hS]
    refine lintegral_eq_zero_of_ae_eq_zero (Filter.Eventually.of_forall fun t => ?_)
    refine ((countable_level x (-y t)).mono fun s hs => ?_).measure_zero volume
    exact ⟨eq_neg_of_add_eq_zero_left hs.1.2, hs.2⟩
  filter_upwards [hB, ae_restrict_of_ae (measure_eq_zero_iff_ae_notMem.1 h0)] with c h1 h2 h3
  by_contra h4
  exact h2 ⟨⟨h1.1, by change x c.1 + y c.2 = 0; rw [h3, add_neg_cancel]⟩, h1.2.1.1, h4⟩

lemma quad_ne {c : ℝ} (hc : c < 1) {ρ : ℝ} (hρ : ρ ∈ Icc (0 : ℝ) 1) : quad c ρ ≠ 0 := by
  have h1 : 0 ≤ ρ * (1 - ρ) := mul_nonneg hρ.1 (sub_nonneg.2 hρ.2)
  have h2 : 0 ≤ ρ * (1 - ρ) * (1 - c) := mul_nonneg h1 (by linarith)
  have h3 : quad c ρ = (2 * ρ - 1) ^ 2 + 2 * (ρ * (1 - ρ) * (1 - c)) := by unfold quad; ring
  intro h
  have h4 : (2 * ρ - 1) ^ 2 = 0 := by nlinarith [sq_nonneg (2 * ρ - 1)]
  have h5 : ρ = 1 / 2 := by have := pow_eq_zero_iff two_ne_zero |>.1 h4; linarith
  rw [h3, h5] at h; norm_num at h; linarith

lemma dot4_lt_one {x y : S3} (h : x ≠ y) : dot4 x.v y.v < 1 := by
  have := one_sub_pos (dot4_v x) (dot4_v y) (v_ne h.symm); linarith

section Curves

variable {a b : ℝ} {γ η : ℝ → S3} (hγ : ClosedCurve a γ) (hη : ClosedCurve b η) (hd : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t)

/-- The mixed second derivative of `(π - α)²/2`, `α` the distance of the two points. -/
noncomputable def mixed (γ η : ℝ → S3) (c : ℝ × ℝ) : ℝ :=
  2 * quadInt₂ (dot4 (γ c.1).v (η c.2).v) *
      (dot4 (deriv (fun s => (γ s).v) c.1) (η c.2).v * dot4 (γ c.1).v (deriv (fun t => (η t).v) c.2)) +
    quadInt (dot4 (γ c.1).v (η c.2).v) * dot4 (deriv (fun s => (γ s).v) c.1) (deriv (fun t => (η t).v) c.2)

/-- The same before the integration over `ρ`, as a function of the points and the velocities. -/
noncomputable def mixedF (γ η : ℝ → S3) (m : (ℝ × ℝ × ℝ) × E4 × E4) : ℝ :=
  2 * (m.1.1 * (1 - m.1.1)) * (dot4 m.2.1 (η m.1.2.2).v * dot4 (γ m.1.2.1).v m.2.2) / quad (dot4 (γ m.1.2.1).v (η m.1.2.2).v) m.1.1 ^ 2 +
    dot4 m.2.1 m.2.2 / quad (dot4 (γ m.1.2.1).v (η m.1.2.2).v) m.1.1

include hγ hη hd

lemma integrable_mixedF : Integrable (fun q : ℝ × ℝ × ℝ => mixedF γ η (q, deriv (fun s => (γ s).v) q.2.1, deriv (fun t => (η t).v) q.2.2))
    (coneMeas a b) := by
  have hx := hγ.closed4
  have hy := hη.closed4
  obtain ⟨B₁, h1⟩ := hx.ae_reg
  obtain ⟨B₂, h2⟩ := hy.ae_reg
  have hm := fun c : ℝ => ae_restrict_mem (μ := volume) (measurableSet_Ioc (a := (0 : ℝ)) (b := c))
  have q1 := Measure.quasiMeasurePreserving_fst (μ := volume.restrict (Ioc (0 : ℝ) 1))
    (ν := (volume.restrict (Ioc 0 a)).prod (volume.restrict (Ioc 0 b)))
  have q2 := Measure.quasiMeasurePreserving_snd (μ := volume.restrict (Ioc (0 : ℝ) 1))
    (ν := (volume.restrict (Ioc 0 a)).prod (volume.restrict (Ioc 0 b)))
  have q3 := Measure.quasiMeasurePreserving_fst (μ := volume.restrict (Ioc (0 : ℝ) a)) (ν := volume.restrict (Ioc 0 b))
  have q4 := Measure.quasiMeasurePreserving_snd (μ := volume.restrict (Ioc (0 : ℝ) a)) (ν := volume.restrict (Ioc 0 b))
  have hK : IsCompact (Icc (0 : ℝ) 1 ×ˢ Icc 0 a ×ˢ Icc 0 b) := isCompact_Icc.prod (isCompact_Icc.prod isCompact_Icc)
  refine integrable_vel (μ := coneMeas a b) hK ?_ (U := fun q => deriv (fun s => (γ s).v) q.2.1) (V := fun q => deriv (fun t => (η t).v) q.2.2)
    ((measurable_deriv _).comp (by fun_prop)) ((measurable_deriv _).comp (by fun_prop)) (B := max B₁ B₂) ?_ ?_
  · filter_upwards [q1.ae (hm 1), q2.ae (q3.ae (hm a)), q2.ae (q4.ae (hm b))] with q h3 h4 h5
    exact ⟨Ioc_subset_Icc_self h3, Ioc_subset_Icc_self h4, Ioc_subset_Icc_self h5⟩
  · filter_upwards [q2.ae (q3.ae h1), q2.ae (q4.ae h2)] with q h3 h4
    exact ⟨h3.2.trans (le_max_left _ _), h4.2.trans (le_max_right _ _)⟩
  · have cx : ContinuousOn (fun m : (ℝ × ℝ × ℝ) × E4 × E4 => (γ m.1.2.1).v) ((Icc (0 : ℝ) 1 ×ˢ Icc 0 a ×ˢ Icc 0 b) ×ˢ univ) :=
      hx.cont.comp (by fun_prop) fun m hm => hm.1.2.1
    have cy : ContinuousOn (fun m : (ℝ × ℝ × ℝ) × E4 × E4 => (η m.1.2.2).v) ((Icc (0 : ℝ) 1 ×ˢ Icc 0 a ×ˢ Icc 0 b) ×ˢ univ) :=
      hy.cont.comp (by fun_prop) fun m hm => hm.1.2.2
    have cd := fun {f g : (ℝ × ℝ × ℝ) × E4 × E4 → E4} (hf : ContinuousOn f ((Icc (0 : ℝ) 1 ×ˢ Icc 0 a ×ˢ Icc 0 b) ×ˢ univ))
        (hg : ContinuousOn g ((Icc (0 : ℝ) 1 ×ˢ Icc 0 a ×ˢ Icc 0 b) ×ˢ univ)) =>
      continuous_dot4.comp_continuousOn (f := fun m => (f m, g m)) (hf.prodMk hg)
    have cq : ContinuousOn (fun m : (ℝ × ℝ × ℝ) × E4 × E4 => quad (dot4 (γ m.1.2.1).v (η m.1.2.2).v) m.1.1)
        ((Icc (0 : ℝ) 1 ×ˢ Icc 0 a ×ˢ Icc 0 b) ×ˢ univ) := by
      unfold quad
      exact ContinuousOn.sub (by fun_prop) (ContinuousOn.mul (by fun_prop) (cd cx cy))
    have n : ∀ m ∈ (Icc (0 : ℝ) 1 ×ˢ Icc 0 a ×ˢ Icc 0 b) ×ˢ (univ : Set (E4 × E4)), quad (dot4 (γ m.1.2.1).v (η m.1.2.2).v) m.1.1 ≠ 0 :=
      fun m hm => quad_ne (dot4_lt_one (hd _ hm.1.2.1 _ hm.1.2.2)) hm.1.1
    have c1 : ContinuousOn (fun m : (ℝ × ℝ × ℝ) × E4 × E4 => m.2.1) ((Icc (0 : ℝ) 1 ×ˢ Icc 0 a ×ˢ Icc 0 b) ×ˢ univ) := by fun_prop
    have c2 : ContinuousOn (fun m : (ℝ × ℝ × ℝ) × E4 × E4 => m.2.2) ((Icc (0 : ℝ) 1 ×ˢ Icc 0 a ×ˢ Icc 0 b) ×ˢ univ) := by fun_prop
    exact (((ContinuousOn.mul (by fun_prop) ((cd c1 cy).mul (cd cx c2)))).div (cq.pow 2) fun m hm => pow_ne_zero 2 (n m hm)).add
      ((cd c1 c2).div cq n)

omit hγ hη in
lemma mixedF_eq {c : ℝ × ℝ} (hc : c.1 ∈ Icc 0 a ∧ c.2 ∈ Icc 0 b) :
    ∫ ρ in (0 : ℝ)..1, mixedF γ η ((ρ, c), deriv (fun s => (γ s).v) c.1, deriv (fun t => (η t).v) c.2) = mixed γ η c := by
  have hq : ∀ ρ ∈ uIcc (0 : ℝ) 1, quad (dot4 (γ c.1).v (η c.2).v) ρ ≠ 0 := fun ρ hρ =>
    quad_ne (dot4_lt_one (hd _ hc.1 _ hc.2)) (by rwa [uIcc_of_le zero_le_one] at hρ)
  have cq : ContinuousOn (quad (dot4 (γ c.1).v (η c.2).v)) (uIcc 0 1) := by unfold quad; fun_prop
  have e : ∀ ρ, mixedF γ η ((ρ, c), deriv (fun s => (γ s).v) c.1, deriv (fun t => (η t).v) c.2) =
      ρ * (1 - ρ) / quad (dot4 (γ c.1).v (η c.2).v) ρ ^ 2 *
          (2 * (dot4 (deriv (fun s => (γ s).v) c.1) (η c.2).v * dot4 (γ c.1).v (deriv (fun t => (η t).v) c.2))) +
        (quad (dot4 (γ c.1).v (η c.2).v) ρ)⁻¹ * dot4 (deriv (fun s => (γ s).v) c.1) (deriv (fun t => (η t).v) c.2) := fun ρ => by
    simp only [mixedF]; ring
  simp only [e]
  rw [intervalIntegral.integral_add, intervalIntegral.integral_mul_const, intervalIntegral.integral_mul_const, mixed, quadInt, quadInt₂]
  · ring
  · exact (ContinuousOn.mul (ContinuousOn.div (by fun_prop) (cq.pow 2) fun ρ hρ => pow_ne_zero 2 (hq ρ hρ)) continuousOn_const).intervalIntegrable
  · exact (ContinuousOn.mul (cq.inv₀ hq) continuousOn_const).intervalIntegrable

/-- The integral of the mixed derivative over two closed curves vanishes. -/
lemma integral_mixed : IntegrableOn (mixed γ η) (Ioc 0 a ×ˢ Ioc 0 b) ∧ ∫ c in Ioc 0 a ×ˢ Ioc 0 b, mixed γ η c = 0 := by
  have hi := integrable_mixedF hγ hη hd
  have hms : MeasurableSet (Ioc (0 : ℝ) a ×ˢ Ioc (0 : ℝ) b) := measurableSet_Ioc.prod measurableSet_Ioc
  have e : ∀ᵐ c ∂volume.restrict (Ioc 0 a ×ˢ Ioc 0 b),
      ∫ ρ in (0 : ℝ)..1, mixedF γ η ((ρ, c), deriv (fun s => (γ s).v) c.1, deriv (fun t => (η t).v) c.2) = mixed γ η c := by
    filter_upwards [ae_restrict_mem hms] with c hc using mixedF_eq hd ⟨Ioc_subset_Icc_self hc.1, Ioc_subset_Icc_self hc.2⟩
  refine ⟨(integrable_rho hi).congr e, ?_⟩
  rw [← integral_congr_ae e]
  refine (integral_cone hi).symm.trans ?_
  refine integral_zero_snd hi ?_
  filter_upwards [ae_restrict_mem measurableSet_Ioc] with ρ hρ hi
  refine integral_zero_fst hi ?_
  filter_upwards [ae_restrict_mem measurableSet_Ioc] with t ht hi
  replace hρ := Ioc_subset_Icc_self hρ
  replace ht := Ioc_subset_Icc_self ht
  have hx := hγ.closed4
  have cd : ∀ w : E4, ContinuousOn (fun s => dot4 (γ s).v w) (Icc 0 a) := fun w =>
    continuous_dot4.comp_continuousOn (f := fun s => ((γ s).v, w)) (hx.cont.prodMk continuousOn_const)
  have n : ∀ s ∈ Icc 0 a, quad (dot4 (γ s).v (η t).v) ρ ≠ 0 := fun s hs => quad_ne (dot4_lt_one (hd _ hs _ ht)) hρ
  refine hx.integral_deriv (F := fun s => dot4 (γ s).v (deriv (fun t => (η t).v) t) / quad (dot4 (γ s).v (η t).v) ρ) ?_ ?_ (fun s hs h1 => ?_) hi
  · exact (cd _).div (continuousOn_const.sub (continuousOn_const.mul (cd _))) n
  · simp only [hγ.closed]
  · have dd : ∀ w : E4, HasDerivAt (fun s => dot4 (γ s).v w) (dot4 (deriv (fun s => (γ s).v) s) w) s := fun w =>
      (hasDerivAt_dot4 h1 (hasDerivAt_const s w)).congr_deriv (by simp [dot4])
    have n1 := n s (Ioo_subset_Icc_self hs)
    refine ((dd _).div (((dd (η t).v).const_mul (2 * ρ * (1 - ρ))).const_sub (ρ ^ 2 + (1 - ρ) ^ 2)) n1).congr_deriv ?_
    simp only [mixedF]
    change _ / quad _ ρ ^ 2 = _
    change (_ * quad _ ρ - _) / _ = _
    field_simp
    ring

omit hd in
/-- Almost everywhere the velocities in `ℝ⁴` are the frame velocities. -/
lemma ae_frame : ∀ᵐ c ∂volume.restrict (Ioc 0 a ×ˢ Ioc 0 b), (c.1 ∈ Icc 0 a ∧ c.2 ∈ Icc 0 b) ∧
    frame (γ c.1).v (vel γ c.1) = deriv (fun s => (γ s).v) c.1 ∧ frame (η c.2).v (vel η c.2) = deriv (fun t => (η t).v) c.2 ∧
    ((η c.2).v = -(γ c.1).v → vel γ c.1 = 0) := by
  obtain ⟨B, hB⟩ := ae_reg_pair hγ.closed4 hη.closed4
  have tang : ∀ (δ : ℝ → S3) (s : ℝ), HasDerivAt (fun r => (δ r).v) (deriv (fun r => (δ r).v) s) s →
      frame (δ s).v (vel δ s) = deriv (fun r => (δ r).v) s := fun δ s h => by
    have h1 := hasDerivAt_dot4 h h
    simp only [dot4_v] at h1
    have h2 := h1.unique (hasDerivAt_const s 1)
    have h3 : dot4 (δ s).v (deriv (fun r => (δ r).v) s) = 0 := by
      have : dot4 (deriv (fun r => (δ r).v) s) (δ s).v = dot4 (δ s).v (deriv (fun r => (δ r).v) s) := by unfold dot4; ring
      linarith
    rw [vel, frame_comp (δ s).norm_v, ← dot4_eq, h3, zero_smul, sub_zero]
  filter_upwards [hB, ae_vel_zero hγ.closed4 hη.closed4] with c h1 h2
  exact ⟨h1.1, tang γ _ h1.2.1.1, tang η _ h1.2.1.2, fun h => by rw [vel, h2 h, map_zero]⟩

variable {p : S3} (hpγ : ∀ s ∈ Icc 0 a, γ s ≠ p) (hpη : ∀ t ∈ Icc 0 b, η t ≠ p)

include hpγ hpη

/-- **The linking integral on `S³` with parallel transport.** -/
theorem link_parInt : link p a b γ η = 1 / (4 * π ^ 2) * parInt (fun α => (π - α) * (sin α)⁻¹) a b γ η := by
  have h1 : parInt (fun α => (π - α) * (sin α)⁻¹) a b γ η = 2 * (2 * π ^ 2 * link p a b γ η) := by
    rw [link_eq hγ hη hd hpγ hpη, parInt, ← integral_const_mul]
    refine integral_congr_ae ?_
    filter_upwards [ae_frame hγ hη] with c hc
    obtain ⟨⟨hs, ht⟩, e1, e2, e3⟩ := hc
    rw [coneK_eq, ← e1, ← e2]
    by_cases h : (η c.2).v = -(γ c.1).v
    · rw [e3 h, map_zero, map_zero]; simp [triple, det4]
    · exact parIntegrand_eq (hd _ hs _ ht) h _ _
  rw [h1]
  field_simp
  ring

/-- **The linking integral on `S³` with left translation.** -/
theorem link_leftInt : link p a b γ η =
    1 / (4 * π ^ 2) * leftInt (fun α => (π - α) * cot α) a b γ η - 1 / (4 * π ^ 2) * leftDot a b γ η := by
  obtain ⟨i1, e1⟩ := integral_mixed hγ hη hd
  have i2 := (integrable_coneK hγ hη hd hpγ hpη).const_mul 2
  have i3 : IntegrableOn (fun c : ℝ × ℝ => (inner ℝ (vel γ c.1) (vel η c.2) : ℝ)) (Ioc 0 a ×ˢ Ioc 0 b) := by
    obtain ⟨B, hB⟩ := ae_reg_pair hγ.closed4 hη.closed4
    have c0 : Continuous fun q : E4 × E4 × E4 × E4 => (inner ℝ (comp q.1 q.2.2.1) (comp q.2.1 q.2.2.2) : ℝ) := by
      simp only [inner3]; simp only [comp, LinearMap.coe_mk, AddHom.coe_mk]; simp; fun_prop
    haveI : IsFiniteMeasure (volume.restrict (Ioc 0 a ×ˢ Ioc 0 b)) := by
      rw [Measure.volume_eq_prod, ← Measure.prod_restrict]; infer_instance
    refine integrable_vel (isCompact_Icc.prod isCompact_Icc) (hB.mono fun c h => h.1) (U := fun c => deriv (fun s => (γ s).v) c.1)
      (V := fun c => deriv (fun t => (η t).v) c.2) ((measurable_deriv _).comp measurable_fst) ((measurable_deriv _).comp measurable_snd)
      (hB.mono fun c h => h.2.2) (G := fun m => inner ℝ (comp (γ m.1.1).v m.2.1) (comp (η m.1.2).v m.2.2)) ?_
    refine c0.comp_continuousOn (f := fun m : (ℝ × ℝ) × E4 × E4 => ((γ m.1.1).v, (η m.1.2).v, m.2.1, m.2.2)) ?_
    exact (hγ.cont.comp (by fun_prop) fun m hm => hm.1.1).prodMk ((hη.cont.comp (by fun_prop) fun m hm => hm.1.2).prodMk (by fun_prop))
  have h1 : leftInt (fun α => (π - α) * cot α) a b γ η = leftDot a b γ η + 2 * (2 * π ^ 2 * link p a b γ η) := by
    have k1 := integral_add (i3.add i2) i1
    have k2 := integral_add i3 i2
    rw [e1, add_zero] at k1
    rw [link_eq hγ hη hd hpγ hpη, leftDot, ← integral_const_mul]
    refine Eq.trans ?_ (k1.trans k2)
    rw [leftInt]
    refine integral_congr_ae ?_
    filter_upwards [ae_frame hγ hη] with c hc
    obtain ⟨⟨hs, ht⟩, e1, e2, e3⟩ := hc
    simp only [Pi.add_apply]
    rw [coneK_eq, mixed, ← e1, ← e2]
    by_cases h : (η c.2).v = -(γ c.1).v
    · rw [e3 h, map_zero]; simp [triple, det4, dot4]
    · exact leftIntegrand_eq (hd _ hs _ ht) h _ _
  rw [h1]
  field_simp
  ring

end Curves

end QOU.FluidDynamics.S3
