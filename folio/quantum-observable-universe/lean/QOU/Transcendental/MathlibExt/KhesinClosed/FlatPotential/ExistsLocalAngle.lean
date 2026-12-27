import QOU.Transcendental.MathlibExt.KhesinClosed.FlatPotential.AbsCperLe

/-!
# The flat angle has the weak derivative of a potential: `exists_local_angle`

One step towards `Fubini's`; see `FlatPotential.lean`.

Archimedean step: T2 exists_local_angle
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Matrix
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- The defect of the curve `η`. -/
def defect (η : ℝ → R3) (x : R3) : ℝ := cper (phase 1 η x)

variable {η : ℝ → R3}

/-- **The angle near a point off the curve**, and its derivative. -/
lemma exists_local_angle (hη : ClosedCurve 1 η) {x : R3} (hx : ∀ t ∈ Icc (0 : ℝ) 1, x ≠ η t) :
    ∃ (θ : R3 → ℝ) (L : R3 →L[ℝ] ℝ), (∀ᶠ y in 𝓝 x, phase 1 η y = Circle.exp (θ y)) ∧
      HasFDerivAt θ L x ∧ ∀ v, L v = 2 * Real.pi * gfield η x v := by
  obtain ⟨N, hN, hV⟩ := hη.exists_dir' hx
  have h1 := (hη.hasFDerivAt_cpot hV).2.differentiableAt.hasFDerivAt
  refine ⟨fun y => cpot N 1 η y * 2⁻¹, (2⁻¹ : ℝ) • fderiv ℝ (cpot N 1 η) x, ?_,
    h1.mul_const _, fun v => ?_⟩
  · filter_upwards [(hη.isOpen_V N).mem_nhds hV] with y hy
    rw [phase_eq hη hN hy, div_eq_mul_inv]
  · rw [ContinuousLinearMap.smul_apply, hη.cpot_fderiv_apply hN hV, gfield, smul_eq_mul]
    ring

end

end MathlibExt.KhesinClosed
