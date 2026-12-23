import QOU.Transcendental.MathlibExt.GaussLinking.CurvePartial
import QOU.Transcendental.MathlibExt.GaussLinking.ExpIntegral
import QOU.Transcendental.MathlibExt.AsymptoticLinking.LoopIntegral

/-!
# Gauss's linking integral of two disjoint closed curves is an integer

The potential `cpot N a η x` depends on the unit vector `N` only up to a multiple of `4π`
(`ClosedCurve.exp_cpot_eq`), because the difference of two potentials is `-2` times the variation of
the argument of the transition function along the closed curve `x - η`. So `exp (i · cpot / 2)` a
well-defined function on the complement of `η`, and along a second closed curve `γ` it is multiplied by
`exp (2πi · gaussInt)`. As `γ` is closed, the integral is an integer
(`exists_int_gaussInt`).

Archimedean step: T2 integrality of Gauss's linking integral
-/

open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.GaussLinking

local infixl:74 " ⨯₃ " => crossProduct

namespace ClosedCurve

variable {a : ℝ} {η : ℝ → E3} (h : ClosedCurve a η)

include h

/-- The potentials of two directions that are not opposite differ by a multiple of `4π`. -/
lemma cpot_sub_aux {N M x : E3} (hN : N ⬝ᵥ N = 1) (hM : M ⬝ᵥ M = 1) (h1 : x ∈ V N a η)
    (h2 : x ∈ V M a η) (hNM : 0 < 1 + N ⬝ᵥ M) :
    ∃ n : ℤ, cpot N a η x - cpot M a η x = n * (4 * π) := by
  obtain ⟨C, hC, B', hB'⟩ := h.ex
  have hcU : ∀ t ∈ Icc 0 a, trans N M (x - η t) ≠ 0 := fun t ht =>
    trans_ne_zero hN hM (h1 t ht) (h2 t ht) hNM
  have hcc : ContinuousOn (fun t => trans N M (x - η t)) (Icc 0 a) :=
    (continuous_trans N M).comp_continuousOn (continuousOn_const.sub h.cont)
  have hd : ∀ t ∈ Ioo 0 a \ C, HasDerivAt (fun t => trans N M (x - η t))
      (dtrans N M (x - η t) (-deriv η t)) t := fun t ht =>
    hasDerivAt_trans N M (((hB' t ht).1.hasDerivAt).const_sub x)
      (ne_zero_of_mem (h1 t (Ioo_subset_Icc_self ht.1)))
  obtain ⟨hi, him⟩ := h.dlog_data hN hM hNM isCompact_Icc subset_rfl h1 h2 measurableSet_Ioc
    Ioc_subset_Icc_self subset_rfl
  obtain ⟨n, hn⟩ := exists_int_logDeriv h.nonneg hC hcc hcU hd
    ((intervalIntegrable_iff_integrableOn_Ioc_of_le h.nonneg).2 hi) (by rw [h.closed])
  refine ⟨-n, ?_⟩
  rw [intervalIntegral.integral_of_le h.nonneg] at hn
  have h3 := congrArg Complex.im hn
  have h6 : ((n : ℂ) * (2 * π * Complex.I)).im = n * (2 * π) := by
    have e : (n : ℂ) * (2 * π * Complex.I) = ((n * (2 * π) : ℝ) : ℂ) * Complex.I := by
      push_cast; ring
    rw [e, Complex.im_ofReal_mul, Complex.I_im, mul_one]
  rw [h6] at h3
  have h7 := him.symm.trans h3
  change cpot N a η x - cpot M a η x = _
  unfold cpot
  push_cast
  linarith

/-- The potentials of two directions differ by a multiple of `4π`. -/
lemma cpot_sub {N M x : E3} (hN : N ⬝ᵥ N = 1) (hM : M ⬝ᵥ M = 1) (h1 : x ∈ V N a η)
    (h2 : x ∈ V M a η) : ∃ n : ℤ, cpot N a η x - cpot M a η x = n * (4 * π) := by
  have h0 : (0 : ℝ) ∈ Icc 0 a := ⟨le_rfl, h.nonneg⟩
  obtain ⟨L, hL, hL1, hLV⟩ := h.exists_dir (x := x)
    (fun t ht => sub_ne_zero.1 (ne_zero_of_mem (h1 t ht))) ((isOpen_U N).inter (isOpen_U M))
    ⟨x - η 0, h1 0 h0, h2 0 h0⟩ fun r hr c hc => ⟨U_cone hr.1 hc, U_cone hr.2 hc⟩
  obtain ⟨n, hn⟩ := h.cpot_sub_aux hN hL1 h1 hLV (one_add_pos hL1 hL.1)
  obtain ⟨m, hm⟩ := h.cpot_sub_aux hM hL1 h2 hLV (one_add_pos hL1 hL.2)
  exact ⟨n - m, by push_cast; linarith⟩

end ClosedCurve

/-- The phase `exp (i · cpot / 2)` does not depend on the direction. -/
lemma ClosedCurve.exp_cpot_eq {a : ℝ} {η : ℝ → E3} (h : ClosedCurve a η) {N M x : E3}
    (hN : N ⬝ᵥ N = 1) (hM : M ⬝ᵥ M = 1) (h1 : x ∈ V N a η) (h2 : x ∈ V M a η) :
    Complex.exp ((cpot N a η x / 2 : ℝ) * Complex.I) =
      Complex.exp ((cpot M a η x / 2 : ℝ) * Complex.I) := by
  obtain ⟨n, hn⟩ := h.cpot_sub hN hM h1 h2
  refine Complex.exp_eq_exp_iff_exists_int.2 ⟨n, ?_⟩
  rw [sub_eq_iff_eq_add] at hn
  rw [hn]
  push_cast
  ring

lemma continuousOn_bsK : ContinuousOn bsK {z : E3 | z ≠ 0} := by
  unfold bsK
  exact (continuousOn_const.mul ((continuous_nrm.continuousOn.inv₀
    fun z hz => (nrm_pos_of_ne hz).ne').pow 3)).smul continuousOn_id

lemma continuous_dot_cross : Continuous fun p : E3 × E3 × E3 => p.1 ⬝ᵥ (p.2.1 ⨯₃ p.2.2) := by
  simp only [cross_apply, dotProduct, Fin.sum_univ_three, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val]
  fun_prop

/-- The inner integral of Gauss's linking integral. -/
noncomputable def lineDens (b : ℝ) (γ η : ℝ → E3) (s : ℝ) : ℝ :=
  ∫ t in Ioc 0 b, gauss (γ s) (η t) (deriv γ s) (deriv η t)

section Pair

variable {a b : ℝ} {γ η : ℝ → E3} (hγ : ClosedCurve a γ) (hη : ClosedCurve b η)
  (hd : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t)

include hγ hη hd

/-- Gauss's density of two disjoint curves is integrable. -/
lemma integrable_gauss : IntegrableOn
    (fun p : ℝ × ℝ => gauss (γ p.1) (η p.2) (deriv γ p.1) (deriv η p.2))
    (Ioc 0 a ×ˢ Ioc 0 b) := by
  obtain ⟨B, hB0, hB⟩ := hγ.ae_deriv
  obtain ⟨B', hB0', hB'⟩ := hη.ae_deriv
  have hc : ContinuousOn (fun p : ℝ × ℝ => bsK (γ p.1 - η p.2)) (Icc 0 a ×ˢ Icc 0 b) :=
    continuousOn_bsK.comp ((hγ.cont.comp continuousOn_fst fun p hp => hp.1).sub
      (hη.cont.comp continuousOn_snd fun p hp => hp.2))
      fun p hp => sub_ne_zero.2 (hd p.1 hp.1 p.2 hp.2)
  obtain ⟨A, hA⟩ := (isCompact_Icc.prod isCompact_Icc).exists_bound_of_continuousOn hc
  -- the trilinear form is bounded on bounded sets
  obtain ⟨K, hK⟩ := ((isCompact_closedBall (0 : E3) A).prod ((isCompact_closedBall (0 : E3) B).prod
    (isCompact_closedBall (0 : E3) B'))).exists_bound_of_continuousOn
      continuous_dot_cross.continuousOn
  have hsub : Ioc 0 a ×ˢ Ioc 0 b ⊆ Icc 0 a ×ˢ Icc 0 b :=
    prod_mono Ioc_subset_Icc_self Ioc_subset_Icc_self
  have hms : MeasurableSet (Ioc (0 : ℝ) a ×ˢ Ioc (0 : ℝ) b) := measurableSet_Ioc.prod measurableSet_Ioc
  have hfin : volume (Ioc (0 : ℝ) a ×ˢ Ioc (0 : ℝ) b) ≠ ⊤ :=
    ((measure_mono hsub).trans_lt (isCompact_Icc.prod isCompact_Icc).measure_lt_top).ne
  haveI : IsFiniteMeasure (volume.restrict (Ioc (0 : ℝ) a ×ˢ Ioc (0 : ℝ) b)) :=
    ⟨by rw [Measure.restrict_apply_univ]; exact hfin.lt_top⟩
  have hprod : (volume.restrict (Ioc (0 : ℝ) a ×ˢ Ioc (0 : ℝ) b)) =
      (volume.restrict (Ioc (0 : ℝ) a)).prod (volume.restrict (Ioc (0 : ℝ) b)) :=
    (Measure.prod_restrict _ _).symm
  refine Integrable.of_bound (C := K) ?_ ?_
  · have m1 := (hc.mono hsub).aestronglyMeasurable hms (μ := volume)
    have m2 : AEStronglyMeasurable (fun p : ℝ × ℝ => deriv γ p.1)
        (volume.restrict (Ioc (0 : ℝ) a ×ˢ Ioc (0 : ℝ) b)) :=
      (StronglyMeasurable.comp_measurable (ClosedCurve.sm_deriv (η := γ))
        measurable_fst).aestronglyMeasurable
    have m3 : AEStronglyMeasurable (fun p : ℝ × ℝ => deriv η p.2)
        (volume.restrict (Ioc (0 : ℝ) a ×ˢ Ioc (0 : ℝ) b)) :=
      (StronglyMeasurable.comp_measurable (ClosedCurve.sm_deriv (η := η))
        measurable_snd).aestronglyMeasurable
    exact continuous_dot_cross.comp_aestronglyMeasurable (m1.prodMk (m2.prodMk m3))
  · have e1 : ∀ᵐ p ∂volume.restrict (Ioc (0 : ℝ) a ×ˢ Ioc (0 : ℝ) b), ‖deriv γ p.1‖ ≤ B := by
      rw [hprod]; exact Measure.quasiMeasurePreserving_fst.ae hB
    have e2 : ∀ᵐ p ∂volume.restrict (Ioc (0 : ℝ) a ×ˢ Ioc (0 : ℝ) b), ‖deriv η p.2‖ ≤ B' := by
      rw [hprod]; exact Measure.quasiMeasurePreserving_snd.ae hB'
    filter_upwards [e1, e2, ae_restrict_mem hms] with p h1 h2 hp
    exact hK (bsK (γ p.1 - η p.2), deriv γ p.1, deriv η p.2)
      (mk_mem_prod (mem_closedBall_zero_iff.2 (hA p (hsub hp)))
        (mk_mem_prod (mem_closedBall_zero_iff.2 h1) (mem_closedBall_zero_iff.2 h2)))

/-- The density of Gauss's integral along `γ` is integrable, and its integral is Gauss's integral. -/
lemma lineDens_data : IntervalIntegrable (lineDens b γ η) volume 0 a ∧
    gaussInt a b γ η = ∫ s in (0 : ℝ)..a, lineDens b γ η s := by
  have hvol : (volume : Measure (ℝ × ℝ)).restrict (Ioc 0 a ×ˢ Ioc 0 b) =
      (volume.restrict (Ioc (0 : ℝ) a)).prod (volume.restrict (Ioc (0 : ℝ) b)) :=
    (Measure.prod_restrict _ _).symm
  have hint' := integrable_gauss hγ hη hd
  rw [IntegrableOn, hvol] at hint'
  have hg : IntegrableOn (lineDens b γ η) (Ioc 0 a) := hint'.integral_prod_left
  refine ⟨(intervalIntegrable_iff_integrableOn_Ioc_of_le hγ.nonneg).2 hg, ?_⟩
  rw [intervalIntegral.integral_of_le hγ.nonneg, gaussInt, hvol]
  exact integral_prod _ hint'

/-- Along `γ` the potential of `η` changes by `4π` times the integral of the density, as long as the
direction is admissible. -/
lemma cpot_along {N : E3} (hN : N ⬝ᵥ N = 1) {s : ℝ} (hs : s ∈ Icc 0 a) (hV : γ s ∈ V N b η) :
    ∀ᶠ t in 𝓝[Icc 0 a] s, γ t ∈ V N b η ∧
      cpot N b η (γ t) - cpot N b η (γ s) = 4 * π * ∫ u in s..t, lineDens b γ η u := by
  obtain ⟨C, hC, B', hB'⟩ := hγ.ex
  have hgI := (lineDens_data hγ hη hd).1
  obtain ⟨ε, hε, hεV⟩ := Metric.mem_nhdsWithin_iff.1
    ((hγ.cont s hs).preimage_mem_nhdsWithin ((hη.isOpen_V N).mem_nhds hV))
  have h1 : ∀ᶠ t in 𝓝[Icc 0 a] s, t ∈ Icc 0 a ∩ Metric.ball s ε :=
    inter_mem self_mem_nhdsWithin (mem_nhdsWithin_of_mem_nhds (Metric.ball_mem_nhds s hε))
  filter_upwards [h1] with t ht
  have hsub : uIcc s t ⊆ Icc 0 a ∩ Metric.ball s ε :=
    OrdConnected.uIcc_subset (ordConnected_Icc.inter
      (by rw [Real.ball_eq_Ioo]; exact ordConnected_Ioo))
      (show s ∈ Icc 0 a ∩ Metric.ball s ε from ⟨hs, Metric.mem_ball_self hε⟩) ht
  have hVu : ∀ u ∈ uIcc s t, γ u ∈ V N b η := fun u hu =>
    hεV ⟨(hsub hu).2, (hsub hu).1⟩
  have hft := integral_eq_of_hasDerivAt_off_countable (fun u => cpot N b η (γ u))
    (fun u => 4 * π * lineDens b γ η u) hC
    (fun u hu => ((hη.hasFDerivAt_cpot (hVu u hu)).2.continuousAt.comp_continuousWithinAt
      ((hγ.cont u (hsub hu).1).mono (hsub.trans inter_subset_left))))
    (fun u hu => ?_)
    ((hgI.const_mul (4 * π)).mono_set
      (by rw [uIcc_of_le hγ.nonneg]; exact hsub.trans inter_subset_left))
  · rw [intervalIntegral.integral_const_mul] at hft
    exact ⟨hVu t right_mem_uIcc, hft.symm⟩
  · have hu' : u ∈ uIcc s t := ⟨hu.1.1.le, hu.1.2.le⟩
    have h2 := (hB' u ⟨⟨(le_min hs.1 ht.1.1).trans_lt hu.1.1,
      hu.1.2.trans_le (max_le hs.2 ht.1.2)⟩, hu.2⟩).1.hasDerivAt
    have h3 := (hη.hasFDerivAt_cpot (hVu u hu')).2.differentiableAt.hasFDerivAt.comp_hasDerivAt
      u h2
    exact h3.congr_deriv (hη.cpot_fderiv_apply hN (hVu u hu') _)

/-- **Gauss's linking integral of two disjoint closed curves in `ℝ³` is an integer.** -/
theorem exists_int_gaussInt : ∃ n : ℤ, gaussInt a b γ η = n := by
  obtain ⟨hgI, hG⟩ := lineDens_data hγ hη hd
  set g := lineDens b γ η
  have hex : ∀ s : ℝ, ∃ N : E3, s ∈ Icc 0 a → N ⬝ᵥ N = 1 ∧ γ s ∈ V N b η := fun s => by
    by_cases hs : s ∈ Icc 0 a
    · obtain ⟨N, hN⟩ := hη.exists_dir' (hd s hs)
      exact ⟨N, fun _ => hN⟩
    · exact ⟨0, fun h => absurd h hs⟩
  choose D hD using hex
  have h0 : (0 : ℝ) ∈ Icc 0 a := ⟨le_rfl, hγ.nonneg⟩
  have ha : a ∈ Icc 0 a := ⟨hγ.nonneg, le_rfl⟩
  have key := exp_integral_of_local
    (c := fun s => Complex.exp ((cpot (D s) b η (γ s) / 2 : ℝ) * Complex.I))
    (f := fun s => ((2 * π * g s : ℝ) : ℂ) * Complex.I) hγ.nonneg
    (IntervalIntegrable.mul_const (f := fun s => ((2 * π * g s : ℝ) : ℂ))
      ⟨(hgI.const_mul (2 * π)).1.ofReal, (hgI.const_mul (2 * π)).2.ofReal⟩ _) fun s hs => ?_
  · beta_reduce at key
    rw [hη.exp_cpot_eq (hD a ha).1 (hD 0 h0).1 (hD a ha).2 (hγ.closed ▸ (hD 0 h0).2),
      hγ.closed] at key
    obtain ⟨n, hn⟩ := Complex.exp_eq_one_iff.1
      (mul_left_cancel₀ (Complex.exp_ne_zero _) (key.symm.trans (mul_one _).symm))
    refine ⟨n, ?_⟩
    rw [intervalIntegral.integral_mul_const, intervalIntegral.integral_ofReal,
      intervalIntegral.integral_const_mul, ← hG] at hn
    have h1 : ((2 * π * gaussInt a b γ η : ℝ) : ℂ) = ((n * (2 * π) : ℝ) : ℂ) := by
      refine mul_right_cancel₀ Complex.I_ne_zero (hn.trans ?_)
      push_cast; ring
    have h2 := Complex.ofReal_injective h1
    have := Real.pi_pos
    have h3 : 2 * π * (gaussInt a b γ η - n) = 0 := by linarith
    rcases mul_eq_zero.1 h3 with h4 | h4
    · linarith
    · linarith
  · obtain ⟨hN, hV⟩ := hD s hs
    set N := D s
    filter_upwards [cpot_along hγ hη hd hN hs hV, self_mem_nhdsWithin] with t ht htI
    rw [hη.exp_cpot_eq (hD t htI).1 hN (hD t htI).2 ht.1, ← Complex.exp_add,
      intervalIntegral.integral_mul_const, intervalIntegral.integral_ofReal,
      intervalIntegral.integral_const_mul, ← add_mul, ← Complex.ofReal_add]
    congr 3
    linarith [ht.2]

end Pair

end MathlibExt.GaussLinking
