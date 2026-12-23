import QOU.Transcendental.MathlibExt.GaussLinking.CurveDirection

/-!
# The transition function along a part of a closed curve

For a compact set `T` of parameters with `x - η t ∈ U N` for `t ∈ T`, the part of the potential
over a measurable subset of `T` is integrable and continuous in `x` (`ClosedCurve.part_data`).
The difference of the parts for two directions is the integral of the logarithmic derivative of the
transition function (`ClosedCurve.dlog_data`).

Archimedean step: T2 parts of the potential of a closed curve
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

/-- The part of the potential over `T'`, near a point `x` with `x - η t ∈ U N` on the compact set
`T ⊇ T'`. -/
lemma part_data {N x : E3} {T T' : Set ℝ} (hT : IsCompact T) (hTa : T ⊆ Icc 0 a)
    (hx : ∀ t ∈ T, x - η t ∈ U N) (hm : MeasurableSet T') (hT' : T' ⊆ T) (hT'a : T' ⊆ Ioc 0 a) :
    (∀ᶠ y in 𝓝 x, IntegrableOn (fun t => monoField N (y - η t) ⬝ᵥ deriv η t) T') ∧
    ContinuousAt (fun y => ∫ t in T', monoField N (y - η t) ⬝ᵥ deriv η t) x := by
  let S : Set E3 := (fun t => x - η t) '' T
  have hS : IsCompact S := hT.image_of_continuousOn (continuousOn_const.sub (h.cont.mono hTa))
  have hSU : S ⊆ U N := by rintro _ ⟨t, ht, rfl⟩; exact hx t ht
  obtain ⟨ε, hε, hεU⟩ := hS.exists_cthickening_subset_open (isOpen_U N) hSU
  have hQ : ∀ y ∈ Metric.ball x ε, ∀ t ∈ T, y - η t ∈ Metric.cthickening ε S := fun y hy t ht => by
    refine Metric.mem_cthickening_of_dist_le _ (x - η t) ε S ⟨t, ht, rfl⟩ ?_
    rw [dist_sub_right]; exact (Metric.mem_ball.1 hy).le
  obtain ⟨B, hB0, hB⟩ := h.ae_deriv
  have hB' : ∀ᵐ t ∂volume.restrict T', ‖deriv η t‖ ≤ B := ae_restrict_of_ae_restrict_of_subset hT'a hB
  have hW : ContinuousOn (monoField N) (U N) := fun r hr =>
    (contDiffAt_monoField hr).continuousAt.continuousWithinAt
  obtain ⟨A, hA⟩ := hS.cthickening.exists_bound_of_continuousOn (hW.mono hεU)
  haveI : IsFiniteMeasure (volume.restrict T') :=
    ⟨by rw [Measure.restrict_apply_univ]; exact (measure_mono hT'a).trans_lt measure_Ioc_lt_top⟩
  have hmeas : ∀ y ∈ Metric.ball x ε, AEStronglyMeasurable
      (fun t => monoField N (y - η t) ⬝ᵥ deriv η t) (volume.restrict T') := fun y hy => by
    have h1 : ContinuousOn (fun t => monoField N (y - η t)) T' :=
      hW.comp (continuousOn_const.sub (h.cont.mono (hT'.trans hTa)))
        fun t ht => hεU (hQ y hy t (hT' ht))
    exact dotL.continuous₂.comp_aestronglyMeasurable
      ((h1.aestronglyMeasurable hm).prodMk (sm_deriv (η := η)).aestronglyMeasurable)
  have hbd : ∀ y ∈ Metric.ball x ε, ∀ᵐ t ∂volume.restrict T',
      ‖monoField N (y - η t) ⬝ᵥ deriv η t‖ ≤ ‖dotL‖ * A * B := fun y hy => by
    filter_upwards [hB', ae_restrict_mem hm] with t ht hta
    have h1 := hA _ (hQ y hy t (hT' hta))
    have h2 := (dotL (monoField N (y - η t))).le_opNorm (deriv η t)
    refine h2.trans (mul_le_mul ((dotL.le_opNorm _).trans ?_) ht (norm_nonneg _) ?_)
    · exact mul_le_mul_of_nonneg_left h1 (norm_nonneg _)
    · exact mul_nonneg (norm_nonneg dotL) ((norm_nonneg _).trans h1)
  have hball := Metric.ball_mem_nhds x hε
  refine ⟨?_, continuousAt_of_dominated (bound := fun _ => ‖dotL‖ * A * B) ?_ ?_
    (integrable_const _) ?_⟩
  · filter_upwards [hball] with y hy using Integrable.of_bound (hmeas y hy) _ (hbd y hy)
  · filter_upwards [hball] with y hy using hmeas y hy
  · filter_upwards [hball] with y hy using hbd y hy
  · filter_upwards [ae_restrict_mem hm] with t ht
    have h1 : ContinuousAt (fun y => monoField N (y - η t)) x :=
      ContinuousAt.comp (g := monoField N) (f := fun y => y - η t)
        (contDiffAt_monoField (hx t (hT' ht))).continuousAt (by fun_prop)
    have h2 : Continuous fun z : E3 => z ⬝ᵥ deriv η t := continuous_id.dotProduct continuous_const
    exact h2.continuousAt.comp h1

/-- The logarithmic derivative of the transition function along a part of the curve. -/
lemma dlog_data {N M x : E3} (hN : N ⬝ᵥ N = 1) (hM : M ⬝ᵥ M = 1) (hNM : 0 < 1 + N ⬝ᵥ M)
    {T T' : Set ℝ} (hT : IsCompact T) (hTa : T ⊆ Icc 0 a) (h1 : ∀ t ∈ T, x - η t ∈ U N)
    (h2 : ∀ t ∈ T, x - η t ∈ U M) (hm : MeasurableSet T') (hT' : T' ⊆ T) (hT'a : T' ⊆ Ioc 0 a) :
    IntegrableOn (fun t => dtrans N M (x - η t) (-deriv η t) / trans N M (x - η t)) T' ∧
    (∫ t in T', dtrans N M (x - η t) (-deriv η t) / trans N M (x - η t)).im =
      -(1 / 2) * ((∫ t in T', monoField N (x - η t) ⬝ᵥ deriv η t) -
        ∫ t in T', monoField M (x - η t) ⬝ᵥ deriv η t) := by
  obtain ⟨B, hB0, hB⟩ := h.ae_deriv
  have hB' : ∀ᵐ t ∂volume.restrict T', ‖deriv η t‖ ≤ B := ae_restrict_of_ae_restrict_of_subset hT'a hB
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
  have hS : IsCompact ((fun t => x - η t) '' T) :=
    hT.image_of_continuousOn (continuousOn_const.sub (h.cont.mono hTa))
  have hSU : (fun t => x - η t) '' T ⊆ U N ∩ U M := by
    rintro _ ⟨t, ht, rfl⟩; exact ⟨h1 t ht, h2 t ht⟩
  obtain ⟨A, hA⟩ := hS.exists_bound_of_continuousOn (hFc.mono hSU)
  haveI : IsFiniteMeasure (volume.restrict T') :=
    ⟨by rw [Measure.restrict_apply_univ]; exact (measure_mono hT'a).trans_lt measure_Ioc_lt_top⟩
  have hi : IntegrableOn
      (fun t => dtrans N M (x - η t) (-deriv η t) / trans N M (x - η t)) T' := by
    have hm' : AEStronglyMeasurable (fun t => F (x - η t)) (volume.restrict T') :=
      ContinuousOn.aestronglyMeasurable (hFc.comp
        (continuousOn_const.sub (h.cont.mono (hT'.trans hTa)))
        fun t ht => hSU ⟨t, hT' ht, rfl⟩) hm
    refine Integrable.of_bound (C := A * B) ?_ ?_
    · exact (isBoundedBilinearMap_apply (𝕜 := ℝ) (E := E3) (F := ℂ)).continuous.comp_aestronglyMeasurable
        (hm'.prodMk (sm_deriv (η := η)).neg.aestronglyMeasurable)
    · filter_upwards [hB', ae_restrict_mem hm] with t ht hta
      have h3 := hA _ ⟨t, hT' hta, rfl⟩
      refine ((F (x - η t)).le_opNorm (-deriv η t)).trans ?_
      rw [norm_neg]
      exact mul_le_mul h3 ht (norm_nonneg _) ((norm_nonneg _).trans h3)
  refine ⟨hi, ?_⟩
  have h4 := Complex.imCLM.integral_comp_comm hi
  have h5 : ∫ t in T', Complex.imCLM
      (dtrans N M (x - η t) (-deriv η t) / trans N M (x - η t)) =
      ∫ t in T', (-(1 / 2 : ℝ)) * (monoField N (x - η t) ⬝ᵥ deriv η t -
        monoField M (x - η t) ⬝ᵥ deriv η t) := by
    refine setIntegral_congr_fun hm fun t ht => ?_
    refine (im_dtrans_div hN hM (h1 t (hT' ht)) (h2 t (hT' ht)) hNM _).trans ?_
    rw [dotProduct_neg, dotProduct_neg]
    ring
  rw [h5, integral_const_mul,
    integral_sub (h.part_data hT hTa h1 hm hT' hT'a).1.self_of_nhds
      (h.part_data hT hTa h2 hm hT' hT'a).1.self_of_nhds] at h4
  exact h4.symm

end ClosedCurve

end MathlibExt.GaussLinking
