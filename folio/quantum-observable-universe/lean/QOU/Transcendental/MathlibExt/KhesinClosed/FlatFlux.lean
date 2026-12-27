import QOU.Transcendental.MathlibExt.KhesinClosed.FlatPotential
import QOU.Transcendental.MathlibExt.KhesinClosed.DivCurl
import QOU.Transcendental.MathlibExt.KhesinClosed.ChartSign
import QOU.Transcendental.MathlibExt.KhesinClosed.AbsGauss

/-!
# The flux of a curl against the flat angle is a line integral

Let `A` be a field of class `C¹` on `ℝ³` with compact support, and let its curl be of class `C¹`.
The integral of `curl A` against the derivative of the flat angle of a closed curve `η` is the
integral of `A` along `η` (`integral_flat_curl`). This is the Biot–Savart law: the part with
Gauss's field gives the line integral of a potential of `curl A`, and the defect gives zero,
because a curl has no divergence.

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Matrix ENNReal
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

/-- The curl of a `C¹` field has no divergence. -/
lemma div_curl_zero {A : R3 → R3} (hA : ContDiff ℝ 1 A) (hJ : ContDiff ℝ 1 (curl A)) (y : R3) :
    div (curl A) y = 0 := by
  let L := toR3
  let a : KhesinCorrected.E3 → KhesinCorrected.E3 := fun x => L.symm (A (L x))
  have ha : ContDiff ℝ 1 a := L.symm.contDiff.comp (hA.comp L.contDiff)
  have key : ∀ (B : R3 → R3) (hB : Differentiable ℝ B) (x v : KhesinCorrected.E3),
      fderiv ℝ (fun x => L.symm (B (L x))) x v = L.symm (fderiv ℝ B (L x) (L v)) :=
          fun B hB x v => by
    have h := (L.symm.toContinuousLinearMap.hasFDerivAt (x := B (L x))).comp x
      ((hB (L x)).hasFDerivAt.comp x L.toContinuousLinearMap.hasFDerivAt)
    exact congrArg (fun T => T v) h.fderiv
  have h1 : curlE a = fun x => L.symm (curl A (L x)) := by
    funext x
    rw [curl_eq_classical (hA.differentiable le_rfl _)]
    have h2 := key A (hA.differentiable le_rfl) x
    ext i
    fin_cases i <;> · simp only [curlE, pd, a, h2]; rfl
  have h3 := divE_curlE ha (by rw [h1]; exact L.symm.contDiff.comp (hJ.comp L.contDiff)) (L.symm y)
  rw [h1] at h3
  simp only [ArnoldSphere.divE, key _ (hJ.differentiable le_rfl), L.apply_symm_apply] at h3
  exact h3

/-- `v · BS(ξ)` as an integral of Gauss's density. -/
lemma dot_bs' {ξ : R3 → R3} (hξ : Continuous ξ) (hs : HasCompactSupport ξ) (v y : R3) :
    bs ξ y ⬝ᵥ v = ∫ x, gauss x y (ξ x) v := by
  have hi : ∀ i k, Integrable fun x => bsK (y - x) i * ξ x k := fun i k =>
    integrable_pot' ((continuous_apply k).comp hξ) (comp_supp hs k) i y
  simp_rw [gauss_symm _ y]
  simp only [gauss, dotProduct, Fin.sum_univ_three, bs, cross_apply, pot_swap,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  rw [← integral_sub (hi _ _) (hi _ _), ← integral_sub (hi _ _) (hi _ _),
    ← integral_sub (hi _ _) (hi _ _), ← integral_mul_const, ← integral_mul_const,
    ← integral_mul_const, ← integral_add, ← integral_add]
  · congr 1; funext x; ring
  · exact (((hi 2 1).sub (hi 1 2)).mul_const _).add (((hi 0 2).sub (hi 2 0)).mul_const _)
  · exact ((hi 1 0).sub (hi 0 1)).mul_const _
  · exact ((hi 2 1).sub (hi 1 2)).mul_const _
  · exact ((hi 0 2).sub (hi 2 0)).mul_const _

lemma measurable_gauss : Measurable fun p : (R3 × R3) × (R3 × R3) =>
    gauss p.1.1 p.1.2 p.2.1 p.2.2 :=
  continuous_dot_cross.measurable.comp ((measurable_bsK.comp
    (measurable_fst.fst.sub measurable_fst.snd)).prodMk measurable_snd)

variable {η : ℝ → R3}

/-- Gauss's density is integrable over space and curve. -/
lemma integrable_gauss_prod (hη : ClosedCurve 1 η) {J : R3 → R3} (hJ : Continuous J)
    (hs : HasCompactSupport J) : Integrable
        (fun p : R3 × ℝ => gauss p.1 (η p.2) (J p.1) (deriv η p.2))
      (volume.prod (volume.restrict (Ioc 0 1))) := by
  obtain ⟨B, hB0, hB⟩ := hη.ae_deriv
  obtain ⟨C, hC⟩ := hs.exists_bound_of_continuous hJ
  have hC0 : 0 ≤ C := (norm_nonneg _).trans (hC 0)
  have hm : AEStronglyMeasurable (fun p : R3 × ℝ => gauss p.1 (η p.2) (J p.1) (deriv η p.2))
      (volume.prod (volume.restrict (Ioc 0 1))) := by
    have h1 : AEMeasurable (fun p : R3 × ℝ => η p.2) (volume.prod (volume.restrict (Ioc 0 1))) :=
      hη.aesm.aemeasurable.comp_snd
    have h2 : AEMeasurable (fun p : R3 × ℝ => ((p.1, η p.2), (J p.1, deriv η p.2)))
        (volume.prod (volume.restrict (Ioc 0 1))) :=
      (measurable_fst.aemeasurable.prodMk h1).prodMk
        ((hJ.measurable.comp measurable_fst).prodMk
          ((measurable_deriv η).comp measurable_snd)).aemeasurable
    exact (measurable_gauss.comp_aemeasurable h2).aestronglyMeasurable
  refine ⟨hm, ?_⟩
  let D := tsupport J
  have hD : MeasurableSet D := (isClosed_tsupport J).measurableSet
  have hb : ∀ t, ‖deriv η t‖ ≤ B → ∫⁻ x, ‖gauss x (η t) (J x) (deriv η t)‖ₑ ≤
      ENNReal.ofReal (6 * (C * B)) * (1 + volume D) := fun t ht => by
    calc ∫⁻ x, ‖gauss x (η t) (J x) (deriv η t)‖ₑ
        ≤ ∫⁻ x, D.indicator (fun x => ENNReal.ofReal (6 * (C * B)) *
          ENNReal.ofReal (ker (x - η t))) x := lintegral_mono fun x => by
          by_cases hx : x ∈ D
          · rw [indicator_of_mem hx, ← ENNReal.ofReal_mul (by positivity), Real.enorm_eq_ofReal_abs]
            refine ENNReal.ofReal_le_ofReal ((abs_gauss_le _ _ _ _).trans ?_)
            have h1 := ker_nonneg (x - η t)
            have h2 := mul_le_mul (hC x) ht (norm_nonneg _) hC0
            nlinarith
          · rw [indicator_of_notMem hx, image_eq_zero_of_notMem_tsupport hx]
            simp [gauss]
      _ = ENNReal.ofReal (6 * (C * B)) * ∫⁻ x in D, ENNReal.ofReal (ker (x - η t)) := by
          rw [lintegral_indicator hD, lintegral_const_mul]
          exact (measurable_ker.comp (measurable_id.sub_const _)).ennreal_ofReal
      _ ≤ _ := mul_le_mul_left' (lintegral_ker_le _ _) _
  rw [HasFiniteIntegral, lintegral_prod_symm _ hm.enorm]
  refine lt_of_le_of_lt (lintegral_mono_ae (hB.mono fun t ht => hb t ht)) ?_
  rw [lintegral_const, Measure.restrict_apply_univ, Real.volume_Ioc]
  have : volume D ≠ ⊤ := hs.isCompact.measure_lt_top.ne
  finiteness

/-- **The Biot–Savart law for Gauss's field.** -/
lemma integral_gfield (hη : ClosedCurve 1 η) {J : R3 → R3} (hJ : Continuous J)
    (hs : HasCompactSupport J) : Integrable (fun x => gfield η x (J x)) ∧
      ∫ x, gfield η x (J x) = ∫ t in Ioc (0 : ℝ) 1, bs J (η t) ⬝ᵥ deriv η t := by
  have h := integrable_gauss_prod hη hJ hs
  refine ⟨h.integral_prod_left, ?_⟩
  simp_rw [dot_bs' hJ hs]
  exact integral_integral_swap h

/-- A continuous field along a closed curve is integrable. -/
lemma integrable_line (hη : ClosedCurve 1 η) {B : R3 → R3} (hB : Continuous B) :
    IntervalIntegrable (fun t => B (η t) ⬝ᵥ deriv η t) volume 0 1 := by
  obtain ⟨b, hb0, hb⟩ := hη.ae_deriv
  rw [intervalIntegrable_iff_integrableOn_Ioc_of_le zero_le_one]
  obtain ⟨K, hK⟩ := isCompact_Icc.exists_bound_of_continuousOn
    (hB.comp_continuousOn hη.cont)
  haveI : IsFiniteMeasure (volume.restrict (Ioc (0 : ℝ) 1)) :=
    ⟨by rw [Measure.restrict_apply_univ]; exact measure_Ioc_lt_top⟩
  refine Integrable.of_bound ?_ (‖dotL‖ * K * b) ?_
  · exact dotL.continuous₂.comp_aestronglyMeasurable
      ((hB.comp_aestronglyMeasurable hη.aesm).prodMk
        (stronglyMeasurable_deriv _).aestronglyMeasurable)
  · filter_upwards [hb, ae_restrict_mem measurableSet_Ioc] with t ht hti
    have h1 := hK t (Ioc_subset_Icc_self hti)
    refine ((dotL (B (η t))).le_opNorm (deriv η t)).trans
      (mul_le_mul ((dotL.le_opNorm _).trans ?_) ht (norm_nonneg _) ?_)
    · exact mul_le_mul_of_nonneg_left h1 (norm_nonneg _)
    · exact mul_nonneg (norm_nonneg dotL) ((norm_nonneg _).trans h1)

/-- The line integral of a curl-free field along a closed curve vanishes. -/
lemma line_integral_eq_zero (hη : ClosedCurve 1 η) {B : R3 → R3} (hB : ContDiff ℝ 1 B)
    (hc : ∀ y, curl B y = 0) : ∫ t in Ioc (0 : ℝ) 1, B (η t) ⬝ᵥ deriv η t = 0 := by
  have hBd : Differentiable ℝ B := hB.differentiable le_rfl
  have hD : ∀ x u v, fderiv ℝ (fun y => dotL (B y)) x u v = fderiv ℝ B x u ⬝ᵥ v := fun x u v => by
    rw [show (fun y => dotL (B y)) = dotL ∘ B from rfl,
      (dotL.hasFDerivAt.comp x (hBd x).hasFDerivAt).fderiv]; rfl
  obtain ⟨f, hf⟩ := MathlibExt.exists_hasFDerivAt_of_closed (dotL.contDiff.comp hB) fun x u v => by
    change fderiv ℝ (fun y => dotL (B y)) x u v = fderiv ℝ (fun y => dotL (B y)) x v u
    have h1 := dForm_eq_curl_dot_cross (hBd x) u v
    rw [hc x, zero_dotProduct, dForm_of_differentiableAt (hBd x)] at h1
    rw [hD, hD]; linarith
  obtain ⟨C, hC, b, hb⟩ := hη.ex
  have hfc : Continuous f := continuous_iff_continuousAt.2 fun x => (hf x).continuousAt
  have hi := integrable_line hη hB.continuous
  have h2 := integral_eq_of_hasDerivAt_off_countable_of_le (fun t => f (η t))
    (fun t => B (η t) ⬝ᵥ deriv η t) zero_le_one hC (hfc.comp_continuousOn hη.cont)
    (fun t ht => (hf (η t)).comp_hasDerivAt t (hb t ht).1.hasDerivAt) hi
  rw [← intervalIntegral.integral_of_le zero_le_one, h2]
  beta_reduce
  rw [hη.closed, sub_self]

lemma ae_off_curve (hη : ClosedCurve 1 η) (i : Fin 3) :
    ∀ᵐ x : R3, ∀ s : ℝ, x + s • ax i ∉ η '' Icc 0 1 := by
  obtain ⟨C, hC, b, hb⟩ := hη.ex
  have h := cylinder_null (γ := η) (S := Icc 0 1) (C := C ∪ {0, 1}) (hC.union (by simp))
    (fun s hs => (hb s ⟨⟨lt_of_le_of_ne hs.1.1 fun e => hs.2 (Or.inr (Or.inl e.symm)),
      lt_of_le_of_ne hs.1.2 fun e => hs.2 (Or.inr (Or.inr e))⟩, fun h => hs.2 (Or.inl h)⟩).1) (ax i)
  filter_upwards [measure_eq_zero_iff_ae_notMem.1 h] with x hx s ⟨t, ht, e⟩
  exact hx ⟨t, ht, -s, by rw [e, add_assoc, ← add_smul, add_neg_cancel, zero_smul, add_zero]⟩

lemma aesm_phase (hη : ClosedCurve 1 η) : AEStronglyMeasurable (phase 1 η)
    (volume : Measure R3) := by
  have ho : IsOpen {x | ∀ t ∈ Icc (0 : ℝ) 1, x ≠ η t} := by
    have h1 : {x | ∀ t ∈ Icc (0 : ℝ) 1, x ≠ η t} = (η '' Icc 0 1)ᶜ := by
      ext x
      exact ⟨fun h ⟨t, ht, e⟩ => h t ht e.symm, fun h t ht e => h ⟨t, ht, e.symm⟩⟩
    rw [h1]
    exact (isCompact_Icc.image_of_continuousOn hη.cont).isClosed.isOpen_compl
  have h2 := (continuousOn_phase_single hη).aestronglyMeasurable (μ := volume) ho.measurableSet
  rwa [Measure.restrict_eq_self_of_ae_mem] at h2
  filter_upwards [ae_off_curve hη 0] with x hx t ht e
  exact hx 0 ⟨t, ht, by rw [zero_smul, add_zero, e]⟩

lemma gfield_smul (x v : R3) (c : ℝ) : gfield η x (c • v) = c * gfield η x v := by
  rw [gfield, gfield, ← integral_const_mul]
  congr 1; funext t
  exact gauss_smul_left _ _ _ _ _

/-- **The flux of a curl against the flat angle.** -/
theorem integral_flat_curl (hη : ClosedCurve 1 η) {A : R3 → R3} (hA : ContDiff ℝ 1 A)
    (hJ : ContDiff ℝ 1 (curl A)) (hs : HasCompactSupport (curl A)) :
    Integrable (fun x => cdens (phase 1 η x) * gfield η x (curl A x)) ∧
      ∫ x, cdens (phase 1 η x) * gfield η x (curl A x) =
        ∫ t in Ioc (0 : ℝ) 1, A (η t) ⬝ᵥ deriv η t := by
  set J := curl A
  have hφ := aesm_phase hη
  have hc : AEStronglyMeasurable (fun x => cdens (phase 1 η x) - 1) (volume : Measure R3) :=
    (continuous_cdens.comp_aestronglyMeasurable hφ).sub aestronglyMeasurable_const
  have hcb : ∃ C, ∀ x : R3, ‖cdens (phase 1 η x) - 1‖ ≤ C := ⟨4, fun x => by
    have := cdens_mem (phase 1 η x)
    rw [Real.norm_eq_abs, abs_le]; constructor <;> linarith⟩
  have hF : AEStronglyMeasurable (defect η) (volume : Measure R3) := by
    have h1 : Measurable fun z : ℂ => (flat (Complex.arg z) - Complex.arg z) / (2 * Real.pi) := by
      have h3 : Continuous flat := continuous_iff_continuousAt.2 fun x =>
        (hasDerivAt_flat x).continuousAt
      exact ((h3.measurable.comp Complex.measurable_arg).sub Complex.measurable_arg).div_const _
    exact (h1.comp_aemeasurable
      ((by fun_prop : Continuous fun z : Circle => (z : ℂ)).comp_aestronglyMeasurable
          hφ).aemeasurable).aestronglyMeasurable
  have hFb : ∃ C, ∀ x : R3, ‖defect η x‖ ≤ C := ⟨5, fun x => abs_cper_le _⟩
  have hJi : ∀ i, ContDiff ℝ 1 fun x => J x i := contDiff_pi.1 hJ
  have hsi : ∀ i, HasCompactSupport fun x => J x i := comp_supp hs
  have hgi : ∀ i, Integrable fun x => gfield η x (ax i) * J x i := fun i => by
    have h := (integral_gfield hη (J := fun x => J x i • ax i)
      ((hJi i).continuous.smul continuous_const) (hsi i).smul_right).1
    simp only [gfield_smul] at h
    exact h.congr (Eventually.of_forall fun x => mul_comm _ _)
  have i1 : ∀ i, Integrable fun x => (cdens (phase 1 η x) - 1) * gfield η x (ax i) * J x i :=
    fun i => ((hgi i).bdd_mul hc hcb).congr (Eventually.of_forall fun x => (mul_assoc _ _ _).symm)
  have i2 : ∀ i, Integrable fun x => defect η x * fderiv ℝ (fun x => J x i) x (ax i) := fun i =>
    (((((hJi i).continuous_fderiv le_rfl).clm_apply
      continuous_const).integrable_of_hasCompactSupport ((hsi i).fderiv_apply (𝕜 := ℝ) _))).bdd_mul
        hF hFb
  have i3 : ∀ i, Integrable fun x => defect η x * J x i := fun i =>
    ((hJi i).continuous.integrable_of_hasCompactSupport (hsi i)).bdd_mul hF hFb
  have parts : ∀ i, ∫ x, (cdens (phase 1 η x) - 1) * gfield η x (ax i) * J x i =
      - ∫ x, defect η x * fderiv ℝ (fun x => J x i) x (ax i) := fun i => by
    refine integral_line_parts i (ae_off_curve hη i) (fun x hx => ?_) (hJi i) (i1 i) (i2 i) (i3 i)
    obtain ⟨L, h1, h2⟩ := hasFDerivAt_defect hη (x := x) fun t ht e => hx ⟨t, ht, e.symm⟩
    have h0 : HasDerivAt (fun s : ℝ => x + s • ax i) (ax i) 0 := by
      simpa using ((hasDerivAt_id (0 : ℝ)).smul_const (ax i)).const_add x
    have h3 := HasFDerivAt.comp_hasDerivAt (l := defect η) (0 : ℝ) (by simpa using h1) h0
    rw [← h2]; exact h3
  have hlin : ∀ᵐ x : R3, (cdens (phase 1 η x) - 1) * gfield η x (J x) =
      ∑ i, (cdens (phase 1 η x) - 1) * gfield η x (ax i) * J x i := by
    filter_upwards [ae_off_curve hη 0] with x hx
    obtain ⟨-, L, -, -, hL⟩ := exists_local_angle hη (x := x) fun t ht e =>
      hx 0 ⟨t, ht, by rw [zero_smul, add_zero, e]⟩
    have h1 : L (J x) = ∑ i, J x i * L (ax i) := by
      conv_lhs => rw [eq_sum_e (J x)]
      simp only [map_sum, map_smul, smul_eq_mul]
      rfl
    simp only [hL, mul_comm (J x _) _] at h1
    have h2 : gfield η x (J x) = ∑ i, gfield η x (ax i) * J x i := by
      have hp : 2 * Real.pi ≠ 0 := by positivity
      refine mul_left_cancel₀ hp (h1.trans ?_)
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl fun i _ => mul_assoc _ _ _
    rw [h2, Finset.mul_sum]
    exact Finset.sum_congr rfl fun i _ => (mul_assoc _ _ _).symm
  have hdiv : ∀ x, ∑ i, fderiv ℝ (fun x => J x i) x (ax i) = 0 := fun x => by
    rw [← div_curl_zero hA hJ x, div]
    refine Finset.sum_congr rfl fun i _ => ?_
    exact congrArg (fun T => T (ax i))
      (hasFDerivAt_pi'.1 (hJ.differentiable le_rfl x).hasFDerivAt i).fderiv
  have z1 : Integrable (fun x => (cdens (phase 1 η x) - 1) * gfield η x (J x)) :=
    (integrable_finset_sum _ fun i _ => i1 i).congr (hlin.mono fun x hx => hx.symm)
  have z2 : ∫ x, (cdens (phase 1 η x) - 1) * gfield η x (J x) = 0 := by
    rw [integral_congr_ae hlin, integral_finset_sum _ fun i _ => i1 i, Finset.sum_congr rfl fun i _
        => parts i,
      Finset.sum_neg_distrib, ← integral_finset_sum _ fun i _ => i2 i]
    simp only [← Finset.mul_sum, hdiv, mul_zero, integral_zero, neg_zero]
  obtain ⟨g1, g2⟩ := integral_gfield hη hJ.continuous hs
  have e1 : (fun x => cdens (phase 1 η x) * gfield η x (J x)) = fun x =>
      (cdens (phase 1 η x) - 1) * gfield η x (J x) + gfield η x (J x) := funext fun x => by ring
  rw [e1]
  refine ⟨z1.add g1, ?_⟩
  rw [integral_add z1 g1, z2, zero_add, g2]
  have hbs := contDiff_bs hJ hs
  have h5 := line_integral_eq_zero hη (B := fun y => bs J y - A y) (hbs.sub hA) fun y => by
    have h6 := curl_bs hJ hs (div_curl_zero hA hJ) y
    have d1 := hbs.differentiable le_rfl y
    have d2 := hA.differentiable le_rfl y
    have h7 : curl (fun y => bs J y - A y) y = curl (bs J) y - curl A y := by
      have d3 : DifferentiableAt ℝ (fun y => bs J y - A y) y := d1.sub d2
      rw [curl_eq_classical d3, curl_eq_classical d1, curl_eq_classical d2,
        show fderiv ℝ (fun y => bs J y - A y) y = _ from fderiv_sub d1 d2]
      ext i
      fin_cases i <;> simp <;> ring
    rw [h7, h6, sub_self]
  have h8 : ∀ B : R3 → R3, Continuous B →
      IntegrableOn (fun t => B (η t) ⬝ᵥ deriv η t) (Ioc 0 1) := fun B hB =>
    (intervalIntegrable_iff_integrableOn_Ioc_of_le zero_le_one).1 (integrable_line hη hB)
  simp only [sub_dotProduct] at h5
  rw [integral_sub (h8 _ hbs.continuous) (h8 _ hA.continuous)] at h5
  exact sub_eq_zero.1 h5

end

end MathlibExt.KhesinClosed
