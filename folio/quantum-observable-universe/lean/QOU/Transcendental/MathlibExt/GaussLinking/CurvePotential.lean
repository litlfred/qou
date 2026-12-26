import QOU.Transcendental.MathlibExt.GaussLinking.MonopolePotential
import Mathlib.MeasureTheory.Integral.DivergenceTheorem
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral

/-!
# Closed curves and their magnetic potential

`ClosedCurve a η` : `η` is continuous on `[0, a]`, closed, and differentiable outside a countable
set with bounded derivative. This covers piecewise `C¹` curves, and it is all the regularity used.

For a unit vector `N` and a point `x` such that no `x - η t` lies on the ray `-ℝ≥0 N` (`V N a η`),
`pot N a η x = ∫ W_N(x - η t) · η'(t) dt`. Its derivative in the direction `v` is `4π` times the
inner integral of Gauss's linking integral (`hasFDerivAt_pot`, `pot_deriv_apply`): the difference
of the two is a total derivative along the closed curve `η`.

Archimedean step: T2 differentiation under the integral along a closed curve
-/

open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.GaussLinking

local infixl:74 " ⨯₃ " => crossProduct

/-- A closed curve, differentiable outside a countable set, with bounded derivative. -/
structure ClosedCurve (a : ℝ) (η : ℝ → E3) : Prop where
  nonneg : 0 ≤ a
  cont : ContinuousOn η (Icc 0 a)
  closed : η a = η 0
  ex : ∃ C : Set ℝ, C.Countable ∧ ∃ B : ℝ, ∀ t ∈ Ioo 0 a \ C,
    DifferentiableAt ℝ η t ∧ ‖deriv η t‖ ≤ B

/-- The points `x` with `x - η t` off the ray `-ℝ≥0 N` for all `t`. -/
def V (N : E3) (a : ℝ) (η : ℝ → E3) : Set E3 := {x | ∀ t ∈ Icc 0 a, x - η t ∈ U N}

/-- The potential of the curve. -/
noncomputable def cpot (N : E3) (a : ℝ) (η : ℝ → E3) (x : E3) : ℝ :=
  ∫ t in Ioc 0 a, monoField N (x - η t) ⬝ᵥ deriv η t

/-- Pairing with a vector, as a continuous linear map in both arguments. -/
noncomputable def dotL : E3 →L[ℝ] E3 →L[ℝ] ℝ :=
  LinearMap.toContinuousLinearMap (LinearMap.toContinuousLinearMap.toLinearMap ∘ₗ
    (dotProductBilin ℝ ℝ : E3 →ₗ[ℝ] E3 →ₗ[ℝ] ℝ))

namespace ClosedCurve

variable {a : ℝ} {η : ℝ → E3} (h : ClosedCurve a η)

include h

lemma ae_deriv : ∃ B : ℝ, 0 ≤ B ∧ ∀ᵐ t ∂volume.restrict (Ioc 0 a), ‖deriv η t‖ ≤ B := by
  obtain ⟨C, hC, B, hB⟩ := h.ex
  refine ⟨max B 0, le_max_right _ _, ?_⟩
  rw [ae_restrict_iff' measurableSet_Ioc]
  have h1 : ∀ᵐ t : ℝ, t ∉ C ∪ {a} :=
    (measure_eq_zero_iff_ae_notMem.1 ((hC.union (countable_singleton a)).measure_zero volume))
  filter_upwards [h1] with t ht hta
  refine ((hB t ⟨⟨hta.1, hta.2.lt_of_ne fun e => ht (Or.inr e)⟩, fun hc => ht (Or.inl hc)⟩).2).trans
    (le_max_left _ _)

lemma isCompact_range : IsCompact (η '' Icc 0 a) := isCompact_Icc.image_of_continuousOn h.cont

/-- `V N a η` is open; in fact a ball around `x` stays at a compact subset of `U N`. -/
lemma exists_ball {N x : E3} (hx : x ∈ V N a η) : ∃ ε > 0, ∃ Q : Set E3, IsCompact Q ∧ Q ⊆ U N ∧
    ∀ y ∈ Metric.closedBall x ε, ∀ t ∈ Icc 0 a, y - η t ∈ Q := by
  let S : Set E3 := (fun z => x - z) '' (η '' Icc 0 a)
  have hS : IsCompact S := h.isCompact_range.image (by fun_prop)
  have hSU : S ⊆ U N := by rintro _ ⟨_, ⟨t, ht, rfl⟩, rfl⟩; exact hx t ht
  obtain ⟨ε, hε, hεU⟩ := hS.exists_cthickening_subset_open (isOpen_U N) hSU
  refine ⟨ε, hε, Metric.cthickening ε S, hS.cthickening, hεU, fun y hy t ht => ?_⟩
  refine Metric.mem_cthickening_of_dist_le _ (x - η t) ε S ⟨_, ⟨t, ht, rfl⟩, rfl⟩ ?_
  rw [dist_sub_right]; exact hy

lemma isOpen_V (N : E3) : IsOpen (V N a η) := by
  refine Metric.isOpen_iff.2 fun x hx => ?_
  obtain ⟨ε, hε, Q, _, hQU, hQ⟩ := h.exists_ball hx
  exact ⟨ε, hε, fun y hy t ht => hQU (hQ y (Metric.ball_subset_closedBall hy) t ht)⟩

lemma aesm : AEStronglyMeasurable η (volume.restrict (Ioc 0 a)) :=
  (h.cont.mono Ioc_subset_Icc_self).aestronglyMeasurable measurableSet_Ioc

omit h in
lemma sm_deriv : StronglyMeasurable (deriv η) := stronglyMeasurable_deriv η

/-- A field continuous on `U N`, along `x - η`, is measurable. -/
lemma aesm_comp {F : Type*} [TopologicalSpace F] [TopologicalSpace.PseudoMetrizableSpace F]
    {N x : E3} (hx : x ∈ V N a η) {f : E3 → F} [SecondCountableTopologyEither ℝ F]
    (hf : ContinuousOn f (U N)) :
    AEStronglyMeasurable (fun t => f (x - η t)) (volume.restrict (Ioc 0 a)) := by
  refine ContinuousOn.aestronglyMeasurable ?_ measurableSet_Ioc
  exact hf.comp (continuousOn_const.sub (h.cont.mono Ioc_subset_Icc_self))
    fun t ht => hx t (Ioc_subset_Icc_self ht)

/-- The derivative of the potential, as an integral. -/
lemma hasFDerivAt_cpot {N x : E3} (hx : x ∈ V N a η) :
    Integrable (fun t => (dotL (deriv η t)).comp (fderiv ℝ (monoField N) (x - η t)))
      (volume.restrict (Ioc 0 a)) ∧
    HasFDerivAt (cpot N a η)
      (∫ t in Ioc 0 a, (dotL (deriv η t)).comp (fderiv ℝ (monoField N) (x - η t))) x := by
  obtain ⟨ε, hε, Q, hQc, hQU, hQ⟩ := h.exists_ball hx
  obtain ⟨B, hB0, hB⟩ := h.ae_deriv
  have hW : ContinuousOn (monoField N) (U N) := fun r hr =>
    (contDiffAt_monoField hr).continuousAt.continuousWithinAt
  have hdW : ContinuousOn (fderiv ℝ (monoField N)) (U N) :=
    (ContDiffOn.continuousOn_fderiv_of_isOpen
      (fun r hr => (contDiffAt_monoField hr).contDiffWithinAt) (isOpen_U N) le_rfl)
  obtain ⟨A, hA⟩ := hQc.exists_bound_of_continuousOn (hdW.mono hQU)
  obtain ⟨A', hA'⟩ := hQc.exists_bound_of_continuousOn (hW.mono hQU)
  have hmem : ∀ y ∈ Metric.ball x ε, y ∈ V N a η := fun y hy t ht =>
    hQU (hQ y (Metric.ball_subset_closedBall hy) t ht)
  have hbound : ∀ᵐ t ∂volume.restrict (Ioc 0 a), ∀ y ∈ Metric.ball x ε,
      ‖(dotL (deriv η t)).comp (fderiv ℝ (monoField N) (y - η t))‖ ≤ ‖dotL‖ * B * A := by
    filter_upwards [hB, ae_restrict_mem measurableSet_Ioc] with t ht hta y hy
    have h1 := hA _ (hQ y (Metric.ball_subset_closedBall hy) t (Ioc_subset_Icc_self hta))
    refine (ContinuousLinearMap.opNorm_comp_le _ _).trans ?_
    refine mul_le_mul ((dotL.le_opNorm _).trans ?_) h1 (norm_nonneg _) (by positivity)
    exact mul_le_mul_of_nonneg_left ht (norm_nonneg _)
  have hmeasF : ∀ y ∈ V N a η, AEStronglyMeasurable
      (fun t => monoField N (y - η t) ⬝ᵥ deriv η t) (volume.restrict (Ioc 0 a)) := fun y hy => by
    have h1 := h.aesm_comp hy hW
    have h2 := (dotL.continuous₂.comp_aestronglyMeasurable
      (h1.prodMk (sm_deriv (η := η)).aestronglyMeasurable))
    exact h2
  have hmeasF' : AEStronglyMeasurable
      (fun t => (dotL (deriv η t)).comp (fderiv ℝ (monoField N) (x - η t)))
      (volume.restrict (Ioc 0 a)) := by
    have h1 := h.aesm_comp hx hdW
    have h2 : AEStronglyMeasurable (fun t => dotL (deriv η t)) (volume.restrict (Ioc 0 a)) :=
      (dotL.continuous.comp_stronglyMeasurable sm_deriv).aestronglyMeasurable
    exact (ContinuousLinearMap.compL ℝ E3 E3 ℝ).continuous₂.comp_aestronglyMeasurable
      (h2.prodMk h1)
  haveI : IsFiniteMeasure (volume.restrict (Ioc 0 a)) := inferInstance
  have hx0 : x ∈ Metric.ball x ε := Metric.mem_ball_self hε
  refine ⟨Integrable.of_bound hmeasF' (‖dotL‖ * B * A) (hbound.mono fun t ht => ht x hx0), ?_⟩
  refine hasFDerivAt_integral_of_dominated_of_fderiv_le (bound := fun _ => ‖dotL‖ * B * A) (Metric.ball_mem_nhds x hε)
    ?_ ?_ hmeasF' hbound (integrable_const _) ?_
  · filter_upwards [Metric.ball_mem_nhds x hε] with y hy using hmeasF y (hmem y hy)
  · refine Integrable.of_bound (hmeasF x hx) (‖dotL‖ * A' * B) ?_
    filter_upwards [hB, ae_restrict_mem measurableSet_Ioc] with t ht hta
    have h1 := hA' _ (hQ x (Metric.mem_closedBall_self hε.le) t (Ioc_subset_Icc_self hta))
    have h2 := (dotL (monoField N (x - η t))).le_opNorm (deriv η t)
    refine h2.trans (mul_le_mul ((dotL.le_opNorm _).trans ?_) ht (norm_nonneg _) ?_)
    · exact mul_le_mul_of_nonneg_left h1 (norm_nonneg _)
    · exact mul_nonneg (norm_nonneg dotL) ((norm_nonneg _).trans h1)
  · filter_upwards [ae_restrict_mem measurableSet_Ioc] with t hta y hy
    have h1 := ((contDiffAt_monoField (hmem y hy t (Ioc_subset_Icc_self hta))).differentiableAt
      one_ne_zero).hasFDerivAt
    have h2 : HasFDerivAt (fun y => monoField N (y - η t)) (fderiv ℝ (monoField N) (y - η t)) y :=
      HasFDerivAt.comp (g := monoField N) (f := fun y => y - η t) y h1
        ((hasFDerivAt_id y).sub_const (η t))
    have h3 := (dotL (deriv η t)).hasFDerivAt.comp y h2
    refine h3.congr_of_eventuallyEq (Eventually.of_forall fun z => ?_)
    exact dotProduct_comm _ _

/-- A total derivative along the closed curve integrates to zero. -/
lemma integral_dmono_eq_zero {N x : E3} (hx : x ∈ V N a η) (v : E3) :
    IntegrableOn (fun t => dmono N (x - η t) (deriv η t) v) (Ioc 0 a) ∧
    ∫ t in Ioc 0 a, dmono N (x - η t) (deriv η t) v = 0 := by
  obtain ⟨ε, hε, Q, hQc, hQU, hQ⟩ := h.exists_ball hx
  obtain ⟨B, hB0, hB⟩ := h.ae_deriv
  obtain ⟨C, hC, B', hB'⟩ := h.ex
  have hW : ContinuousOn (monoField N) (U N) := fun r hr =>
    (contDiffAt_monoField hr).continuousAt.continuousWithinAt
  have hdW : ContinuousOn (fderiv ℝ (monoField N)) (U N) :=
    (ContDiffOn.continuousOn_fderiv_of_isOpen
      (fun r hr => (contDiffAt_monoField hr).contDiffWithinAt) (isOpen_U N) le_rfl)
  obtain ⟨A, hA⟩ := hQc.exists_bound_of_continuousOn (hdW.mono hQU)
  have hmem : ∀ t ∈ Icc 0 a, x - η t ∈ Q := fun t ht => hQ x (Metric.mem_closedBall_self hε.le) t ht
  have e : ∀ t ∈ Ioc 0 a, dmono N (x - η t) (deriv η t) v =
      dotL v (fderiv ℝ (monoField N) (x - η t) (deriv η t)) := fun t ht => by
    rw [← fderiv_monoField (hx t (Ioc_subset_Icc_self ht))]
    exact dotProduct_comm _ _
  have hint : IntegrableOn (fun t => dmono N (x - η t) (deriv η t) v) (Ioc 0 a) := by
    refine Integrable.congr (f := fun t => dotL v (fderiv ℝ (monoField N) (x - η t) (deriv η t)))
      ?_ ((ae_restrict_iff' measurableSet_Ioc).2 (Eventually.of_forall fun t ht => (e t ht).symm))
    refine Integrable.of_bound ?_ (‖dotL v‖ * (A * B)) ?_
    · have h1 := (h.aesm_comp hx hdW).prodMk (sm_deriv (η := η)).aestronglyMeasurable
      exact (dotL v).continuous.comp_aestronglyMeasurable
        ((isBoundedBilinearMap_apply (𝕜 := ℝ) (E := E3) (F := E3)).continuous.comp_aestronglyMeasurable
          h1)
    · filter_upwards [hB, ae_restrict_mem measurableSet_Ioc] with t ht hta
      have h1 := hA _ (hmem t (Ioc_subset_Icc_self hta))
      refine ((dotL v).le_opNorm _).trans (mul_le_mul_of_nonneg_left ?_ (norm_nonneg _))
      exact ((fderiv ℝ (monoField N) (x - η t)).le_opNorm _).trans
        (mul_le_mul h1 ht (norm_nonneg _) ((norm_nonneg _).trans h1))
  refine ⟨hint, ?_⟩
  have hc : ContinuousOn (fun t => -(monoField N (x - η t) ⬝ᵥ v)) (Icc 0 a) := by
    have h1 : ContinuousOn (fun t => monoField N (x - η t)) (Icc 0 a) :=
      hW.comp (continuousOn_const.sub h.cont) fun t ht => hx t ht
    have h2 : Continuous fun z : E3 => -(z ⬝ᵥ v) :=
      (continuous_id.dotProduct continuous_const).neg
    exact h2.comp_continuousOn h1
  have hft := integral_eq_of_hasDerivAt_off_countable_of_le
    (fun t => -(monoField N (x - η t) ⬝ᵥ v)) (fun t => dmono N (x - η t) (deriv η t) v)
    h.nonneg hC hc (fun t ht => ?_)
    ((intervalIntegrable_iff_integrableOn_Ioc_of_le h.nonneg).2 hint)
  · rw [intervalIntegral.integral_of_le h.nonneg] at hft
    beta_reduce at hft
    rw [h.closed, sub_self] at hft
    exact hft
  · have h1 : HasDerivAt (fun t => x - η t) (-deriv η t) t :=
      ((hB' t ht).1.hasDerivAt).const_sub x
    have h2 := (hasDerivAt_monoField_dot (N := N) v h1 (hx t (Ioo_subset_Icc_self ht.1))).neg
    refine h2.congr_deriv ?_
    have hU := hx t (Ioo_subset_Icc_self ht.1)
    rw [← fderiv_monoField hU]
    beta_reduce
    rw [← fderiv_monoField hU, map_neg, neg_dotProduct, neg_neg]

/-- **The derivative of the potential is `4π` times the inner Gauss integral.** -/
theorem cpot_fderiv_apply {N x : E3} (hN : N ⬝ᵥ N = 1) (hx : x ∈ V N a η) (v : E3) :
    fderiv ℝ (cpot N a η) x v = 4 * π * ∫ t in Ioc 0 a, gauss x (η t) v (deriv η t) := by
  obtain ⟨hi, hd⟩ := h.hasFDerivAt_cpot hx
  obtain ⟨hi0, h0⟩ := h.integral_dmono_eq_zero hx v
  rw [hd.fderiv, ContinuousLinearMap.integral_apply hi, ← integral_const_mul]
  refine (sub_zero _).symm.trans ((congrArg _ h0.symm).trans ?_)
  rw [← integral_sub (hi.apply_continuousLinearMap v) hi0]
  refine setIntegral_congr_fun measurableSet_Ioc fun t ht => ?_
  have hU := hx t (Ioc_subset_Icc_self ht)
  have e : ((dotL (deriv η t)).comp (fderiv ℝ (monoField N) (x - η t))) v =
      dmono N (x - η t) v (deriv η t) := by
    rw [← fderiv_monoField hU]; exact dotProduct_comm (deriv η t) _
  rw [e, curl_monoField hN hU, gauss, bsK, smul_dotProduct, smul_eq_mul]
  have := Real.pi_pos
  field_simp

end ClosedCurve

end MathlibExt.GaussLinking
