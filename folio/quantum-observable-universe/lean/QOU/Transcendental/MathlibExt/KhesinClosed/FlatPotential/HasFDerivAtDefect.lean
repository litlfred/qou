import QOU.Transcendental.MathlibExt.KhesinClosed.FlatPotential.ExistsLocalAngle

/-!
# The flat angle has the weak derivative of a potential: `hasFDerivAt_defect`

One step towards `Fubini's`; see `FlatPotential.lean`.

Archimedean step: T2 hasFDerivAt_defect
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Matrix
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {η : ℝ → R3}

/-- **The derivative of the defect.** -/
lemma hasFDerivAt_defect (hη : ClosedCurve 1 η) {x : R3} (hx : ∀ t ∈ Icc (0 : ℝ) 1, x ≠ η t) :
    ∃ L : R3 →L[ℝ] ℝ, HasFDerivAt (defect η) L x ∧
      ∀ v, L v = (cdens (phase 1 η x) - 1) * gfield η x v := by
  obtain ⟨θ, L, h1, h2, h3⟩ := exists_local_angle hη hx
  have h4 : HasFDerivAt (fun y => (flat (θ y) - θ y) * (2 * Real.pi)⁻¹)
      ((2 * Real.pi)⁻¹ • (flatDens (θ x) • L - L)) x :=
    (((hasDerivAt_flat (θ x)).comp_hasFDerivAt x h2).sub h2).mul_const _
  refine ⟨_, h4.congr_of_eventuallyEq ?_, fun v => ?_⟩
  · filter_upwards [h1] with y hy
    rw [defect, hy, cper_exp, div_eq_mul_inv]
  · have hp := Real.pi_pos.ne'
    rw [h1.self_of_nhds, cdens_exp]
    simp only [ContinuousLinearMap.smul_apply, ContinuousLinearMap.sub_apply, h3, smul_eq_mul]
    field_simp

end

end MathlibExt.KhesinClosed
