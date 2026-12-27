import QOU.Transcendental.MathlibExt.KhesinClosed.FlatFlux.IntegrableGaussProd

/-!
# The flux of a curl against the flat angle is a line integral: `integral_gfield`

One step towards `integral_flat_curl`; see `FlatFlux.lean`.

Archimedean step: T2 integral_gfield
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ENNReal
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

variable {η : ℝ → R3}

/-- **The Biot–Savart law for Gauss's field.** -/
lemma integral_gfield (hη : ClosedCurve 1 η) {J : R3 → R3} (hJ : Continuous J)
    (hs : HasCompactSupport J) : Integrable (fun x => gfield η x (J x)) ∧
      ∫ x, gfield η x (J x) = ∫ t in Ioc (0 : ℝ) 1, bs J (η t) ⬝ᵥ deriv η t := by
  have h := integrable_gauss_prod hη hJ hs
  refine ⟨h.integral_prod_left, ?_⟩
  simp_rw [dot_bs' hJ hs]
  exact integral_integral_swap h

end

end MathlibExt.KhesinClosed
