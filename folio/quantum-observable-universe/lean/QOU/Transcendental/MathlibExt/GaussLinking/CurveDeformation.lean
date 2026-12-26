import QOU.Transcendental.MathlibExt.GaussLinking.CurveInteger

/-!
# Gauss's linking integral is invariant under deformations

Two pairs of closed curves that are uniformly closer to each other than the distance between the
two curves of a pair have the same linking integral (`gaussInt_eq_of_close`): along the straight
deformation the integral is a continuous function with integer values. Hence the integral is constant
along every continuous deformation through disjoint closed curves (`gaussInt_deform`). The
deformation is only assumed continuous; no derivative in the deformation parameter and no
continuity of the velocities is needed.

Archimedean step: T2 deformation invariance of Gauss's linking integral
-/

open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.GaussLinking

local infixl:74 " ⨯₃ " => crossProduct

/-- A continuous function on `[0, 1]` with integer values is constant. -/
lemma eq_of_int_valued {F : ℝ → ℝ} (hc : ContinuousOn F (Icc 0 1))
    (hZ : ∀ τ ∈ Icc (0 : ℝ) 1, ∃ n : ℤ, F τ = n) : F 0 = F 1 := by
  haveI : PreconnectedSpace (Icc (0 : ℝ) 1) := Subtype.preconnectedSpace isPreconnected_Icc
  have hG : IsLocallyConstant (fun τ : Icc (0 : ℝ) 1 => F τ) := by
    refine (IsLocallyConstant.iff_eventually_eq _).2 fun s => ?_
    have h1 := Metric.tendsto_nhds.1 (hc.restrict.continuousAt (x := s)) 1 one_pos
    filter_upwards [h1] with t ht
    obtain ⟨n, hn⟩ := hZ s s.2
    obtain ⟨m, hm⟩ := hZ t t.2
    change dist (F t) (F s) < 1 at ht
    rw [hn, hm, Real.dist_eq, ← Int.cast_sub, ← Int.cast_abs, ← Int.cast_one, Int.cast_lt,
      Int.abs_lt_one_iff, sub_eq_zero] at ht
    rw [hn, hm, ht]
  exact hG.apply_eq_of_preconnectedSpace ⟨0, le_rfl, zero_le_one⟩ ⟨1, zero_le_one, le_rfl⟩

/-- The straight deformation of `γ` into `γ'`. -/
def seg (γ γ' : ℝ → E3) (τ s : ℝ) : E3 := γ s + τ • (γ' s - γ s)

lemma seg_zero (γ γ' : ℝ → E3) : seg γ γ' 0 = γ := funext fun s => by simp [seg]

lemma seg_one (γ γ' : ℝ → E3) : seg γ γ' 1 = γ' := funext fun s => by simp [seg]

namespace ClosedCurve

variable {a : ℝ} {γ γ' : ℝ → E3} (h : ClosedCurve a γ) (h' : ClosedCurve a γ')

include h h'

/-- The curves of the straight deformation are closed curves; the velocity is that of the
deformation outside one countable set, with one bound. -/
lemma seg_deriv : ∃ C : Set ℝ, C.Countable ∧ ∃ B : ℝ, 0 ≤ B ∧ ∀ t ∈ Ioo 0 a \ C, ∀ τ ∈ Icc (0 : ℝ) 1,
    HasDerivAt (seg γ γ' τ) (deriv γ t + τ • (deriv γ' t - deriv γ t)) t ∧
      ‖deriv γ t + τ • (deriv γ' t - deriv γ t)‖ ≤ B := by
  obtain ⟨C, hC, B, hB⟩ := h.ex
  obtain ⟨C', hC', B', hB'⟩ := h'.ex
  refine ⟨C ∪ C', hC.union hC', |B| + |B'|, by positivity, fun t ht τ hτ => ?_⟩
  obtain ⟨d1, b1⟩ := hB t ⟨ht.1, fun hc => ht.2 (Or.inl hc)⟩
  obtain ⟨d2, b2⟩ := hB' t ⟨ht.1, fun hc => ht.2 (Or.inr hc)⟩
  refine ⟨d1.hasDerivAt.add ((d2.hasDerivAt.sub d1.hasDerivAt).const_smul τ), ?_⟩
  have e : deriv γ t + τ • (deriv γ' t - deriv γ t) = (1 - τ) • deriv γ t + τ • deriv γ' t := by
    module
  rw [e]
  refine (norm_add_le _ _).trans (add_le_add ?_ ?_)
  · rw [norm_smul, Real.norm_of_nonneg (sub_nonneg.2 hτ.2)]
    exact (mul_le_of_le_one_left (norm_nonneg _) (by linarith [hτ.1])).trans
      (b1.trans (le_abs_self _))
  · rw [norm_smul, Real.norm_of_nonneg hτ.1]
    exact (mul_le_of_le_one_left (norm_nonneg _) hτ.2).trans (b2.trans (le_abs_self _))

lemma seg_closed {τ : ℝ} (hτ : τ ∈ Icc (0 : ℝ) 1) : ClosedCurve a (seg γ γ' τ) where
  nonneg := h.nonneg
  cont := h.cont.fun_add (continuousOn_const.fun_smul (h'.cont.fun_sub h.cont))
  closed := by unfold seg; rw [h.closed, h'.closed]
  ex := by
    obtain ⟨C, hC, B, _, hB⟩ := h.seg_deriv h'
    refine ⟨C, hC, B, fun t ht => ?_⟩
    obtain ⟨h1, h2⟩ := hB t ht τ hτ
    exact ⟨h1.differentiableAt, h1.deriv ▸ h2⟩

lemma continuousOn_seg :
    ContinuousOn (fun p : ℝ × ℝ => seg γ γ' p.1 p.2) (Icc 0 1 ×ˢ Icc 0 a) := by
  have h1 : ContinuousOn (fun p : ℝ × ℝ => γ p.2) (Icc 0 1 ×ˢ Icc 0 a) :=
    h.cont.comp continuousOn_snd fun p hp => hp.2
  have h2 : ContinuousOn (fun p : ℝ × ℝ => γ' p.2) (Icc 0 1 ×ˢ Icc 0 a) :=
    h'.cont.comp continuousOn_snd fun p hp => hp.2
  exact h1.add (continuousOn_fst.smul (h2.sub h1))

end ClosedCurve

section Pair

variable {a b : ℝ} {γ γ' η η' : ℝ → E3} (hγ : ClosedCurve a γ) (hγ' : ClosedCurve a γ')
  (hη : ClosedCurve b η) (hη' : ClosedCurve b η')
  (hd : ∀ τ ∈ Icc (0 : ℝ) 1, ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, seg γ γ' τ s ≠ seg η η' τ t)

include hγ hγ' hη hη' hd

lemma continuousOn_gaussInt_seg :
    ContinuousOn (fun τ => gaussInt a b (seg γ γ' τ) (seg η η' τ)) (Icc 0 1) := by
  obtain ⟨C, hC, B, _, hB⟩ := hγ.seg_deriv hγ'
  obtain ⟨C', hC', B', _, hB'⟩ := hη.seg_deriv hη'
  have hc : ContinuousOn (fun p : ℝ × ℝ × ℝ => bsK (seg γ γ' p.1 p.2.1 - seg η η' p.1 p.2.2))
      (Icc 0 1 ×ˢ Icc 0 a ×ˢ Icc 0 b) := by
    refine continuousOn_bsK.comp (ContinuousOn.sub ?_ ?_)
      fun p hp => sub_ne_zero.2 (hd p.1 hp.1 p.2.1 hp.2.1 p.2.2 hp.2.2)
    · exact (hγ.continuousOn_seg hγ').comp
        (f := fun p : ℝ × ℝ × ℝ => (p.1, p.2.1)) (by fun_prop) fun p hp => ⟨hp.1, hp.2.1⟩
    · exact (hη.continuousOn_seg hη').comp
        (f := fun p : ℝ × ℝ × ℝ => (p.1, p.2.2)) (by fun_prop) fun p hp => ⟨hp.1, hp.2.2⟩
  obtain ⟨A, hA⟩ :=
    (isCompact_Icc.prod (isCompact_Icc.prod isCompact_Icc)).exists_bound_of_continuousOn hc
  obtain ⟨K, hK⟩ := ((isCompact_closedBall (0 : E3) A).prod ((isCompact_closedBall (0 : E3) B).prod
    (isCompact_closedBall (0 : E3) B'))).exists_bound_of_continuousOn
      continuous_dot_cross.continuousOn
  have hsub : Ioc 0 a ×ˢ Ioc 0 b ⊆ Icc 0 a ×ˢ Icc 0 b :=
    prod_mono Ioc_subset_Icc_self Ioc_subset_Icc_self
  have hms : MeasurableSet (Ioc (0 : ℝ) a ×ˢ Ioc (0 : ℝ) b) :=
    measurableSet_Ioc.prod measurableSet_Ioc
  have hfin : volume (Ioc (0 : ℝ) a ×ˢ Ioc (0 : ℝ) b) ≠ ⊤ :=
    ((measure_mono hsub).trans_lt (isCompact_Icc.prod isCompact_Icc).measure_lt_top).ne
  haveI : IsFiniteMeasure (volume.restrict (Ioc (0 : ℝ) a ×ˢ Ioc (0 : ℝ) b)) :=
    ⟨by rw [Measure.restrict_apply_univ]; exact hfin.lt_top⟩
  -- almost every pair of parameters is regular
  have hreg : ∀ᵐ p ∂volume.restrict (Ioc (0 : ℝ) a ×ˢ Ioc (0 : ℝ) b),
      p.1 ∈ Ioo 0 a \ C ∧ p.2 ∈ Ioo 0 b \ C' := by
    have e1 : ∀ᵐ s ∂volume.restrict (Ioc (0 : ℝ) a), s ∈ Ioo 0 a \ C := by
      filter_upwards [ae_restrict_mem measurableSet_Ioc, ae_restrict_of_ae
        (measure_eq_zero_iff_ae_notMem.1 ((hC.union (countable_singleton a)).measure_zero volume))]
        with s h1 h2
      exact ⟨⟨h1.1, h1.2.lt_of_ne fun e => h2 (Or.inr e)⟩, fun e => h2 (Or.inl e)⟩
    have e2 : ∀ᵐ s ∂volume.restrict (Ioc (0 : ℝ) b), s ∈ Ioo 0 b \ C' := by
      filter_upwards [ae_restrict_mem measurableSet_Ioc, ae_restrict_of_ae
        (measure_eq_zero_iff_ae_notMem.1 ((hC'.union (countable_singleton b)).measure_zero volume))]
        with s h1 h2
      exact ⟨⟨h1.1, h1.2.lt_of_ne fun e => h2 (Or.inr e)⟩, fun e => h2 (Or.inl e)⟩
    have hprod : (volume.restrict (Ioc (0 : ℝ) a ×ˢ Ioc (0 : ℝ) b)) =
        (volume.restrict (Ioc (0 : ℝ) a)).prod (volume.restrict (Ioc (0 : ℝ) b)) :=
      (Measure.prod_restrict _ _).symm
    rw [hprod]
    exact (Measure.quasiMeasurePreserving_fst.ae e1).and (Measure.quasiMeasurePreserving_snd.ae e2)
  refine continuousOn_of_dominated (bound := fun _ => K) (fun τ hτ => ?_) (fun τ hτ => ?_)
    (integrable_const _) ?_
  · exact (integrable_gauss (hγ.seg_closed hγ' hτ) (hη.seg_closed hη' hτ)
      (hd τ hτ)).aestronglyMeasurable
  · filter_upwards [hreg, ae_restrict_mem hms] with p hp hpm
    obtain ⟨h1, h2⟩ := hB p.1 hp.1 τ hτ
    obtain ⟨h3, h4⟩ := hB' p.2 hp.2 τ hτ
    rw [← h1.deriv] at h2
    rw [← h3.deriv] at h4
    exact hK (bsK (seg γ γ' τ p.1 - seg η η' τ p.2), deriv (seg γ γ' τ) p.1, deriv (seg η η' τ) p.2)
      (mk_mem_prod (mem_closedBall_zero_iff.2 (hA (τ, p) ⟨hτ, hsub hpm⟩))
        (mk_mem_prod (mem_closedBall_zero_iff.2 h2) (mem_closedBall_zero_iff.2 h4)))
  · filter_upwards [hreg, ae_restrict_mem hms] with p hp hpm
    have h1 : ContinuousOn (fun τ : ℝ => bsK (seg γ γ' τ p.1 - seg η η' τ p.2)) (Icc 0 1) :=
      hc.comp (f := fun τ : ℝ => (τ, p)) (by fun_prop) fun τ hτ => ⟨hτ, hsub hpm⟩
    have h2 : Continuous fun τ : ℝ => deriv γ p.1 + τ • (deriv γ' p.1 - deriv γ p.1) := by fun_prop
    have h3 : Continuous fun τ : ℝ => deriv η p.2 + τ • (deriv η' p.2 - deriv η p.2) := by fun_prop
    refine (continuous_dot_cross.comp_continuousOn
      (h1.prodMk (h2.continuousOn.prodMk h3.continuousOn))).congr fun τ hτ => ?_
    change gauss _ _ _ _ = _
    rw [(hB p.1 hp.1 τ hτ).1.deriv, (hB' p.2 hp.2 τ hτ).1.deriv]
    rfl

/-- The linking integral does not change along a straight deformation of disjoint curves. -/
lemma gaussInt_seg : gaussInt a b γ η = gaussInt a b γ' η' := by
  have h1 := eq_of_int_valued (continuousOn_gaussInt_seg hγ hγ' hη hη' hd)
    fun τ hτ => exists_int_gaussInt (hγ.seg_closed hγ' hτ) (hη.seg_closed hη' hτ) (hd τ hτ)
  rwa [seg_zero, seg_zero, seg_one, seg_one] at h1

omit hd in
/-- Uniformly close pairs of curves have the same linking integral. -/
theorem gaussInt_eq_of_close {δ : ℝ} (hδ : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, δ ≤ ‖γ s - η t‖)
    (h1 : ∀ s ∈ Icc 0 a, ‖γ' s - γ s‖ < δ / 2) (h2 : ∀ t ∈ Icc 0 b, ‖η' t - η t‖ < δ / 2) :
    gaussInt a b γ η = gaussInt a b γ' η' := by
  refine gaussInt_seg hγ hγ' hη hη' fun τ hτ s hs t ht e => ?_
  have e1 : γ s - η t = τ • (η' t - η t) - τ • (γ' s - γ s) := by
    unfold seg at e
    rw [sub_eq_sub_iff_add_eq_add, e, add_comm]
  have e2 : ∀ z : E3, ‖τ • z‖ ≤ ‖z‖ := fun z => by
    rw [norm_smul, Real.norm_of_nonneg hτ.1]
    exact mul_le_of_le_one_left (norm_nonneg _) hτ.2
  have e3 := hδ s hs t ht
  rw [e1] at e3
  have e4 := norm_sub_le (τ • (η' t - η t)) (τ • (γ' s - γ s))
  linarith [e2 (η' t - η t), e2 (γ' s - γ s), h1 s hs, h2 t ht]

end Pair

/-- A continuous deformation is uniformly continuous in the deformation parameter. -/
lemma eventually_close {a : ℝ} {Γ : ℝ → ℝ → E3}
    (hc : ContinuousOn (fun p : ℝ × ℝ => Γ p.1 p.2) (Icc 0 1 ×ˢ Icc 0 a)) {ε : ℝ} (hε : 0 < ε)
    {τ : ℝ} (hτ : τ ∈ Icc (0 : ℝ) 1) :
    ∀ᶠ σ in 𝓝[Icc 0 1] τ, ∀ s ∈ Icc 0 a, ‖Γ σ s - Γ τ s‖ < ε := by
  obtain ⟨ρ, hρ, h1⟩ := Metric.uniformContinuousOn_iff.1
    ((isCompact_Icc.prod isCompact_Icc).uniformContinuousOn_of_continuous hc) ε hε
  filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (Metric.ball_mem_nhds τ hρ)]
    with σ h2 h3 s hs
  have h4 := h1 (σ, s) ⟨h2, hs⟩ (τ, s) ⟨hτ, hs⟩ (by
    rw [Prod.dist_eq, dist_self]; exact max_lt h3 hρ)
  rwa [dist_eq_norm] at h4

/-- **Gauss's linking integral is constant along every continuous deformation through disjoint
closed curves.** -/
theorem gaussInt_deform {a b : ℝ} {Γ H : ℝ → ℝ → E3}
    (hΓc : ContinuousOn (fun p : ℝ × ℝ => Γ p.1 p.2) (Icc 0 1 ×ˢ Icc 0 a))
    (hHc : ContinuousOn (fun p : ℝ × ℝ => H p.1 p.2) (Icc 0 1 ×ˢ Icc 0 b))
    (hΓ : ∀ τ ∈ Icc (0 : ℝ) 1, ClosedCurve a (Γ τ)) (hH : ∀ τ ∈ Icc (0 : ℝ) 1, ClosedCurve b (H τ))
    (hd : ∀ τ ∈ Icc (0 : ℝ) 1, ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, Γ τ s ≠ H τ t) :
    gaussInt a b (Γ 0) (H 0) = gaussInt a b (Γ 1) (H 1) := by
  haveI : PreconnectedSpace (Icc (0 : ℝ) 1) := Subtype.preconnectedSpace isPreconnected_Icc
  have hG : IsLocallyConstant (fun τ : Icc (0 : ℝ) 1 => gaussInt a b (Γ τ) (H τ)) := by
    refine (IsLocallyConstant.iff_eventually_eq _).2 fun τ => ?_
    have hne : (Icc 0 a ×ˢ Icc 0 b).Nonempty :=
      ⟨(0, 0), ⟨le_rfl, (hΓ τ τ.2).nonneg⟩, ⟨le_rfl, (hH τ τ.2).nonneg⟩⟩
    have hcn : ContinuousOn (fun p : ℝ × ℝ => ‖Γ τ p.1 - H τ p.2‖) (Icc 0 a ×ˢ Icc 0 b) :=
      (((hΓ τ τ.2).cont.comp continuousOn_fst fun p hp => hp.1).sub
        ((hH τ τ.2).cont.comp continuousOn_snd fun p hp => hp.2)).norm
    obtain ⟨p, hp, hmin⟩ := (isCompact_Icc.prod isCompact_Icc).exists_isMinOn hne hcn
    have hpos : 0 < ‖Γ τ p.1 - H τ p.2‖ :=
      norm_pos_iff.2 (sub_ne_zero.2 (hd τ τ.2 p.1 hp.1 p.2 hp.2))
    have h1 := (eventually_close hΓc (half_pos hpos) τ.2).and
      (eventually_close hHc (half_pos hpos) τ.2)
    rw [← map_nhds_subtype_val, eventually_map] at h1
    filter_upwards [h1] with σ hσ
    exact (gaussInt_eq_of_close (hΓ τ τ.2) (hΓ σ σ.2) (hH τ τ.2) (hH σ σ.2)
      (fun s hs t ht => isMinOn_iff.1 hmin (s, t) ⟨hs, ht⟩) hσ.1 hσ.2).symm
  exact hG.apply_eq_of_preconnectedSpace ⟨0, le_rfl, zero_le_one⟩ ⟨1, zero_le_one, le_rfl⟩

end MathlibExt.GaussLinking
