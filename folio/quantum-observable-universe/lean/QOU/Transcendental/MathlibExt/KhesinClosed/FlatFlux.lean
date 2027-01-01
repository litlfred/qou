import QOU.Transcendental.MathlibExt.KhesinClosed.FlatFlux.GfieldSmul

/-!
# The flux of a curl against the flat angle is a line integral

Let `A` be a field of class `C¹` on `ℝ³` with compact support, and let its curl be of class `C¹`.
The integral of `curl A` against the derivative of the flat angle of a closed curve `η` is the
integral of `A` along `η` (`integral_flat_curl`). This is the Biot–Savart law: the part with
Gauss's field gives the line integral of a potential of `curl A`, and the defect gives zero,
because a curl has no divergence.

Archimedean step: T2 integral_flat_curl kernel `1/r²` is integrable
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ENNReal
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

variable {η : ℝ → R3}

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
  obtain ⟨c₁, hcb⟩ := hcb
  obtain ⟨c₂, hFb⟩ := hFb
  have hJi : ∀ i, ContDiff ℝ 1 fun x => J x i := contDiff_pi.1 hJ
  have hsi : ∀ i, HasCompactSupport fun x => J x i := comp_supp hs
  have hgi : ∀ i, Integrable fun x => gfield η x (ax i) * J x i := fun i => by
    have h := (integral_gfield hη (J := fun x => J x i • ax i)
      ((hJi i).continuous.smul continuous_const) (hsi i).smul_right).1
    simp only [gfield_smul] at h
    exact h.congr (Eventually.of_forall fun x => mul_comm _ _)
  have i1 : ∀ i, Integrable fun x => (cdens (phase 1 η x) - 1) * gfield η x (ax i) * J x i :=
    fun i => ((hgi i).bdd_mul hc (Eventually.of_forall hcb)).congr (Eventually.of_forall fun x => (mul_assoc _ _ _).symm)
  have i2 : ∀ i, Integrable fun x => defect η x * fderiv ℝ (fun x => J x i) x (ax i) := fun i =>
    (((((hJi i).continuous_fderiv one_ne_zero).clm_apply
      continuous_const).integrable_of_hasCompactSupport ((hsi i).fderiv_apply (𝕜 := ℝ) _))).bdd_mul
        hF (Eventually.of_forall hFb)
  have i3 : ∀ i, Integrable fun x => defect η x * J x i := fun i =>
    ((hJi i).continuous.integrable_of_hasCompactSupport (hsi i)).bdd_mul hF (Eventually.of_forall hFb)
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
      (hasFDerivAt_pi'.1 (hJ.differentiable one_ne_zero x).hasFDerivAt i).fderiv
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
    have d1 := hbs.differentiable one_ne_zero y
    have d2 := hA.differentiable one_ne_zero y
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
