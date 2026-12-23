import QOU.Transcendental.MathlibExt.GaussLinking.CurveDirection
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

/-- The transition function as a complex number. -/
noncomputable def trans (N M r : E3) : ℂ := ⟨transRe N M r, transIm N M r⟩

lemma continuous_trans (N M : E3) : Continuous (trans N M) := by
  have h1 : Continuous (transRe N M) := ((continuous_nrm.mul continuous_const).add
    (continuous_const.dotProduct continuous_id)).add (continuous_const.dotProduct continuous_id)
  have h2 : Continuous (transIm N M) := continuous_const.dotProduct continuous_id
  exact Complex.equivRealProdCLM.symm.continuous.comp (h1.prodMk h2)

lemma trans_ne_zero {N M r : E3} (hN : N ⬝ᵥ N = 1) (hM : M ⬝ᵥ M = 1) (h1 : r ∈ U N) (h2 : r ∈ U M)
    (hNM : 0 < 1 + N ⬝ᵥ M) : trans N M r ≠ 0 := fun e => by
  have h3 := trans_sq hN hM r
  have e1 : transRe N M r = 0 := congrArg Complex.re e
  have e2 : transIm N M r = 0 := congrArg Complex.im e
  rw [e1, e2] at h3
  have h4 : 0 < 2 * (1 + N ⬝ᵥ M) * ((nrm r + N ⬝ᵥ r) * (nrm r + M ⬝ᵥ r)) :=
    mul_pos (by linarith) (mul_pos h1 h2)
  linarith

/-- The derivative of the transition function along a curve. -/
noncomputable def dtrans (N M r a : E3) : ℂ :=
  ⟨r ⬝ᵥ a / nrm r * (1 + N ⬝ᵥ M) + N ⬝ᵥ a + M ⬝ᵥ a, transIm N M a⟩

lemma hasDerivAt_trans (N M : E3) {c : ℝ → E3} {c' : E3} {t : ℝ} (hc : HasDerivAt c c' t)
    (h0 : c t ≠ 0) : HasDerivAt (fun s => trans N M (c s)) (dtrans N M (c t) c') t := by
  have h1 := (((hasDerivAt_nrm hc h0).mul_const (1 + N ⬝ᵥ M)).add (hasDerivAt_dot N hc)).add
    (hasDerivAt_dot M hc)
  have h2 := hasDerivAt_dot (N ⨯₃ M) hc
  exact Complex.equivRealProdCLM.symm.hasFDerivAt.comp_hasDerivAt t (h1.prodMk h2)

lemma im_dtrans_div {N M r : E3} (hN : N ⬝ᵥ N = 1) (hM : M ⬝ᵥ M = 1) (h1 : r ∈ U N) (h2 : r ∈ U M)
    (hNM : 0 < 1 + N ⬝ᵥ M) (a : E3) :
    (dtrans N M r a / trans N M r).im = (monoField N r ⬝ᵥ a - monoField M r ⬝ᵥ a) / 2 := by
  rw [← trans_arg hN hM h1 h2 hNM a, Complex.div_im, Complex.normSq_apply]
  change transIm N M a * transRe N M r / _ - _ * transIm N M r / _ = _
  rw [← sub_div]
  congr 1
  · change _ - (r ⬝ᵥ a / nrm r * (1 + N ⬝ᵥ M) + N ⬝ᵥ a + M ⬝ᵥ a) * _ = _; ring
  · change transRe N M r * transRe N M r + transIm N M r * transIm N M r = _; ring

/-- Two unit vectors with a common point in their domains, up to a third one. -/
lemma one_add_pos {N L : E3} (hL : L ⬝ᵥ L = 1) (h : L ∈ U N) :
    0 < 1 + N ⬝ᵥ L := by
  have h1 : nrm L = 1 := by
    have := nrm_sq L
    rw [hL] at this
    exact (pow_eq_one_iff_of_nonneg (nrm_nonneg L) two_ne_zero).1 this
  have h2 : 0 < nrm L + N ⬝ᵥ L := h
  rwa [h1] at h2

lemma U_cone {N r : E3} (h : r ∈ U N) {c : ℝ} (hc : 0 < c) : c • r ∈ U N := by
  have h1 : nrm (c • r) = c * nrm r := by
    unfold nrm
    rw [WithLp.toLp_smul, norm_smul, Real.norm_of_nonneg hc.le]
  change 0 < nrm (c • r) + N ⬝ᵥ (c • r)
  rw [h1, dotProduct_smul, smul_eq_mul, ← mul_add]
  exact mul_pos hc h

namespace ClosedCurve

variable {a : ℝ} {η : ℝ → E3} (h : ClosedCurve a η)

include h

lemma integrable_mono {N x : E3} (hx : x ∈ V N a η) :
    IntegrableOn (fun t => monoField N (x - η t) ⬝ᵥ deriv η t) (Ioc 0 a) := by
  obtain ⟨ε, hε, Q, hQc, hQU, hQ⟩ := h.exists_ball hx
  obtain ⟨B, hB0, hB⟩ := h.ae_deriv
  have hW : ContinuousOn (monoField N) (U N) := fun r hr =>
    (contDiffAt_monoField hr).continuousAt.continuousWithinAt
  obtain ⟨A', hA'⟩ := hQc.exists_bound_of_continuousOn (hW.mono hQU)
  have hm : AEStronglyMeasurable (fun t => monoField N (x - η t) ⬝ᵥ deriv η t)
      (volume.restrict (Ioc 0 a)) := dotL.continuous₂.comp_aestronglyMeasurable
      ((h.aesm_comp hx hW).prodMk (sm_deriv (η := η)).aestronglyMeasurable)
  haveI : IsFiniteMeasure (volume.restrict (Ioc 0 a)) := inferInstance
  refine Integrable.of_bound hm (‖dotL‖ * A' * B) ?_
  filter_upwards [hB, ae_restrict_mem measurableSet_Ioc] with t ht hta
  have h1 := hA' _ (hQ x (Metric.mem_closedBall_self hε.le) t (Ioc_subset_Icc_self hta))
  have h2 := (dotL (monoField N (x - η t))).le_opNorm (deriv η t)
  refine h2.trans (mul_le_mul ((dotL.le_opNorm _).trans ?_) ht (norm_nonneg _) ?_)
  · exact mul_le_mul_of_nonneg_left h1 (norm_nonneg _)
  · exact mul_nonneg (norm_nonneg dotL) ((norm_nonneg _).trans h1)

/-- The potentials of two directions that are not opposite differ by a multiple of `4π`. -/
lemma cpot_sub_aux {N M x : E3} (hN : N ⬝ᵥ N = 1) (hM : M ⬝ᵥ M = 1) (h1 : x ∈ V N a η)
    (h2 : x ∈ V M a η) (hNM : 0 < 1 + N ⬝ᵥ M) :
    ∃ n : ℤ, cpot N a η x - cpot M a η x = n * (4 * π) := by
  obtain ⟨C, hC, B', hB'⟩ := h.ex
  obtain ⟨B, hB0, hB⟩ := h.ae_deriv
  have hcU : ∀ t ∈ Icc 0 a, trans N M (x - η t) ≠ 0 := fun t ht =>
    trans_ne_zero hN hM (h1 t ht) (h2 t ht) hNM
  have hcc : ContinuousOn (fun t => trans N M (x - η t)) (Icc 0 a) :=
    (continuous_trans N M).comp_continuousOn (continuousOn_const.sub h.cont)
  have hd : ∀ t ∈ Ioo 0 a \ C, HasDerivAt (fun t => trans N M (x - η t))
      (dtrans N M (x - η t) (-deriv η t)) t := fun t ht =>
    hasDerivAt_trans N M (((hB' t ht).1.hasDerivAt).const_sub x)
      (ne_zero_of_mem (h1 t (Ioo_subset_Icc_self ht.1)))
  -- integrability of the logarithmic derivative
  let F : E3 → E3 →L[ℝ] ℂ := fun r => LinearMap.toContinuousLinearMap
    { toFun := fun v => dtrans N M r v / trans N M r
      map_add' := fun v w => by
        rw [← add_div]; congr 1
        apply Complex.ext <;>
          simp only [dtrans, transIm, dotProduct_add, Complex.add_re, Complex.add_im] <;> ring
      map_smul' := fun k v => by
        rw [RingHom.id_apply, Complex.real_smul, ← mul_div_assoc]; congr 1
        apply Complex.ext <;>
          simp only [dtrans, transIm, dotProduct_smul, smul_eq_mul, Complex.re_ofReal_mul,
            Complex.im_ofReal_mul] <;> ring }
  have hFc : ContinuousOn F (U N ∩ U M) := by
    refine continuousOn_clm_apply.2 fun v => ?_
    refine ContinuousOn.div ?_ (continuous_trans N M).continuousOn
      fun r hr => trans_ne_zero hN hM hr.1 hr.2 hNM
    have e1 : ContinuousOn (fun r : E3 => r ⬝ᵥ v / nrm r * (1 + N ⬝ᵥ M) + N ⬝ᵥ v + M ⬝ᵥ v)
        (U N ∩ U M) :=
      ((((continuous_id.dotProduct continuous_const).continuousOn.div continuous_nrm.continuousOn
        fun r hr => (nrm_pos_of_ne (ne_zero_of_mem hr.1)).ne').mul continuousOn_const).add
          continuousOn_const).add continuousOn_const
    exact Complex.equivRealProdCLM.symm.continuous.comp_continuousOn
      (e1.prodMk (continuousOn_const (c := transIm N M v)))
  have hS : IsCompact ((fun t => x - η t) '' Icc 0 a) :=
    isCompact_Icc.image_of_continuousOn (continuousOn_const.sub h.cont)
  have hSU : (fun t => x - η t) '' Icc 0 a ⊆ U N ∩ U M := by
    rintro _ ⟨t, ht, rfl⟩; exact ⟨h1 t ht, h2 t ht⟩
  obtain ⟨A, hA⟩ := hS.exists_bound_of_continuousOn (hFc.mono hSU)
  have hi : IntervalIntegrable
      (fun t => dtrans N M (x - η t) (-deriv η t) / trans N M (x - η t)) volume 0 a := by
    refine (intervalIntegrable_iff_integrableOn_Ioc_of_le h.nonneg).2 ?_
    haveI : IsFiniteMeasure (volume.restrict (Ioc 0 a)) := inferInstance
    have hm : AEStronglyMeasurable (fun t => F (x - η t)) (volume.restrict (Ioc 0 a)) :=
      ContinuousOn.aestronglyMeasurable (hFc.comp
        (continuousOn_const.sub (h.cont.mono Ioc_subset_Icc_self))
        fun t ht => hSU ⟨t, Ioc_subset_Icc_self ht, rfl⟩) measurableSet_Ioc
    refine Integrable.of_bound (C := A * B) ?_ ?_
    · exact (isBoundedBilinearMap_apply (𝕜 := ℝ) (E := E3) (F := ℂ)).continuous.comp_aestronglyMeasurable
        (hm.prodMk (sm_deriv (η := η)).neg.aestronglyMeasurable)
    · filter_upwards [hB, ae_restrict_mem measurableSet_Ioc] with t ht hta
      have h3 := hA _ ⟨t, Ioc_subset_Icc_self hta, rfl⟩
      refine ((F (x - η t)).le_opNorm (-deriv η t)).trans ?_
      rw [norm_neg]
      exact mul_le_mul h3 ht (norm_nonneg _) ((norm_nonneg _).trans h3)
  obtain ⟨n, hn⟩ := exists_int_logDeriv h.nonneg hC hcc hcU hd hi (by rw [h.closed])
  refine ⟨-n, ?_⟩
  rw [intervalIntegral.integral_of_le h.nonneg] at hn
  have h3 := congrArg Complex.im hn
  have h4 := Complex.imCLM.integral_comp_comm
    ((intervalIntegrable_iff_integrableOn_Ioc_of_le h.nonneg).1 hi)
  have h5 : ∫ t in Ioc 0 a, Complex.imCLM
      (dtrans N M (x - η t) (-deriv η t) / trans N M (x - η t)) =
      ∫ t in Ioc 0 a, (-(1 / 2 : ℝ)) * (monoField N (x - η t) ⬝ᵥ deriv η t -
        monoField M (x - η t) ⬝ᵥ deriv η t) := by
    refine setIntegral_congr_fun measurableSet_Ioc fun t ht => ?_
    have ht' := Ioc_subset_Icc_self ht
    refine (im_dtrans_div hN hM (h1 t ht') (h2 t ht') hNM _).trans ?_
    rw [dotProduct_neg, dotProduct_neg]
    ring
  rw [h5, integral_const_mul, integral_sub (h.integrable_mono h1) (h.integrable_mono h2)] at h4
  have h6 : ((n : ℂ) * (2 * π * Complex.I)).im = n * (2 * π) := by
    have e : (n : ℂ) * (2 * π * Complex.I) = ((n * (2 * π) : ℝ) : ℂ) * Complex.I := by
      push_cast; ring
    rw [e, Complex.im_ofReal_mul, Complex.I_im, mul_one]
  rw [h6] at h3
  have h7 := h4.trans h3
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

/-- **Gauss's linking integral of two disjoint closed curves in `ℝ³` is an integer.** -/
theorem exists_int_gaussInt : ∃ n : ℤ, gaussInt a b γ η = n := by
  obtain ⟨C, hC, B', hB'⟩ := hγ.ex
  let g : ℝ → ℝ := fun s => ∫ t in Ioc 0 b, gauss (γ s) (η t) (deriv γ s) (deriv η t)
  have hint := integrable_gauss hγ hη hd
  have hvol : (volume : Measure (ℝ × ℝ)).restrict (Ioc 0 a ×ˢ Ioc 0 b) =
      (volume.restrict (Ioc (0 : ℝ) a)).prod (volume.restrict (Ioc (0 : ℝ) b)) :=
    (Measure.prod_restrict _ _).symm
  have hint' := hint
  rw [IntegrableOn, hvol] at hint'
  have hg : IntegrableOn g (Ioc 0 a) := hint'.integral_prod_left
  have hgI : IntervalIntegrable g volume 0 a :=
    (intervalIntegrable_iff_integrableOn_Ioc_of_le hγ.nonneg).2 hg
  have hG : gaussInt a b γ η = ∫ s in (0 : ℝ)..a, g s := by
    rw [intervalIntegral.integral_of_le hγ.nonneg, gaussInt, hvol]
    exact integral_prod _ hint'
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
      (fun u => 4 * π * g u) hC
      (fun u hu => ((hη.hasFDerivAt_cpot (hVu u hu)).2.continuousAt.comp_continuousWithinAt
        ((hγ.cont u (hsub hu).1).mono (hsub.trans inter_subset_left))))
      (fun u hu => ?_)
      ((hgI.const_mul (4 * π)).mono_set
        (by rw [uIcc_of_le hγ.nonneg]; exact hsub.trans inter_subset_left))
    · beta_reduce at hft
      rw [hη.exp_cpot_eq (hD t ht.1).1 hN (hD t ht.1).2 (hVu t right_mem_uIcc),
        ← Complex.exp_add, intervalIntegral.integral_mul_const, intervalIntegral.integral_ofReal,
        intervalIntegral.integral_const_mul, ← add_mul, ← Complex.ofReal_add]
      rw [intervalIntegral.integral_const_mul] at hft
      congr 3
      linarith
    · have hu' : u ∈ uIcc s t := ⟨hu.1.1.le, hu.1.2.le⟩
      have h2 := (hB' u ⟨⟨(le_min hs.1 ht.1.1).trans_lt hu.1.1,
        hu.1.2.trans_le (max_le hs.2 ht.1.2)⟩, hu.2⟩).1.hasDerivAt
      have h3 := (hη.hasFDerivAt_cpot (hVu u hu')).2.differentiableAt.hasFDerivAt.comp_hasDerivAt
        u h2
      exact h3.congr_deriv (hη.cpot_fderiv_apply hN (hVu u hu') _)

end Pair

end MathlibExt.GaussLinking
