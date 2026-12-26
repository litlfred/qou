import QOU.Transcendental.MathlibExt.HomogeneousRepresentation.SetIntegralCLMApply

/-!
# The representation of a group on `Lᵖ` of a homogeneous space, step 8 of 19: `integral_smul_rep_ae_eq`

The overview is in `QOU.Transcendental.MathlibExt.HomogeneousRepresentation`.

Archimedean step: T3 `HomogeneousRepresentation.integral_smul_rep_ae_eq`
-/

set_option autoImplicit false

namespace MathlibExt.HomogeneousRepresentation

open MeasureTheory Set
open scoped ENNReal

variable {Y E : Type*} [MeasurableSpace Y] {ν : Measure Y} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {p : ℝ≥0∞} [Fact (1 ≤ p)]

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
variable [MeasurableSpace G] [BorelSpace G] [SecondCountableTopology G]
variable [TopologicalSpace Y] [BorelSpace Y] [SecondCountableTopology Y]
variable [MulAction G Y] [ContinuousSMul G Y] [SMulInvariantMeasure G Y ν]
variable {T : Type*} [MeasurableSpace T] {l : Measure T} {c : T → G}

omit [SecondCountableTopology G] in
/-- **A mean of translates in `Lᵖ(Y)` is computed pointwise.** The translates `π(c(w)) F` are taken
along any measurable map `c` to the group. -/
theorem integral_smul_rep_ae_eq [CompleteSpace E] [IsFiniteMeasure ν] [SFinite l]
    (hc : Measurable c) {φ : T → ℝ} (hφ : Integrable φ l) (F : Lp E p ν)
    (hi : Integrable (fun w => φ w • rep G E ν p (c w) F) l) :
    ∀ᵐ y ∂ν, Integrable (fun w => φ w • F ((c w)⁻¹ • y)) l ∧
      (∫ w, φ w • rep G E ν p (c w) F ∂l : Lp E p ν) y = ∫ w, φ w • F ((c w)⁻¹ • y) ∂l := by
  have hFi : Integrable F ν := (Lp.memLp F).integrable Fact.out
  have hF := Lp.stronglyMeasurable F
  have hprod : Integrable (fun z : T × Y => φ z.1 • F ((c z.1)⁻¹ • z.2)) (l.prod ν) := by
    have hm : AEStronglyMeasurable (fun z : T × Y => φ z.1 • F ((c z.1)⁻¹ • z.2)) (l.prod ν) :=
      have hm₁ : Measurable fun z : T × Y => (c z.1)⁻¹ • z.2 :=
        (continuous_fst.inv.smul continuous_snd : Continuous fun z : G × Y => z.1⁻¹ • z.2).measurable.comp
          (hc.prodMap measurable_id)
      hφ.1.comp_fst.smul (hF.comp_measurable hm₁).aestronglyMeasurable
    have hp (w : T) := measurePreserving_smul (c w)⁻¹ ν
    refine (integrable_prod_iff hm).mpr ⟨Filter.Eventually.of_forall fun w =>
      ((hp w).integrable_comp_of_integrable hFi).smul (φ w), ?_⟩
    have h (w : T) : ∫ y, ‖φ w • F ((c w)⁻¹ • y)‖ ∂ν = ‖φ w‖ * ∫ y, ‖F y‖ ∂ν := by
      simp only [norm_smul]
      rw [integral_const_mul, ← (hp w).integral_comp' (f := MeasurableEquiv.smul (c w)⁻¹) fun y => ‖F y‖]
      rfl
    simp only [h]
    exact hφ.norm.mul_const _
  refine hprod.prod_left_ae.and ?_
  refine Integrable.ae_eq_of_forall_setIntegral_eq _ _ ((Lp.memLp _).integrable Fact.out)
    hprod.integral_prod_right fun s hs _ => ?_
  rw [← setIntegralCLM_apply, ← ContinuousLinearMap.integral_comp_comm _ hi]
  have hs' : l.prod (ν.restrict s) = (l.prod ν).restrict (univ ×ˢ s) := by
    rw [← Measure.prod_restrict, Measure.restrict_univ]
  rw [← integral_integral_swap (f := fun w y => φ w • F ((c w)⁻¹ • y)) (hs' ▸ hprod.restrict)]
  refine integral_congr_ae (Filter.Eventually.of_forall fun w => ?_)
  change setIntegralCLM E ν p s (φ w • rep G E ν p (c w) F) = _
  rw [map_smul, setIntegralCLM_apply]
  refine Eq.trans ?_ (integral_smul (φ w) _).symm
  have h : rep G E ν p (c w) F =ᵐ[ν] fun y => F ((c w)⁻¹ • y) :=
    DomMulAct.smul_Lp_ae_eq _ _
  exact congrArg _ (integral_congr_ae (ae_restrict_of_ae h))

end MathlibExt.HomogeneousRepresentation
