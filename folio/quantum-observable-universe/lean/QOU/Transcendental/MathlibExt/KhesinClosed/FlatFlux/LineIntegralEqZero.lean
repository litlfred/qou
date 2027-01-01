import QOU.Transcendental.MathlibExt.KhesinClosed.FlatFlux.IntegrableLine

/-!
# The flux of a curl against the flat angle is a line integral: `line_integral_eq_zero`

One step towards `integral_flat_curl`; see `FlatFlux.lean`.

Archimedean step: T2 line_integral_eq_zero
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ENNReal
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

variable {η : ℝ → R3}

/-- The line integral of a curl-free field along a closed curve vanishes. -/
lemma line_integral_eq_zero (hη : ClosedCurve 1 η) {B : R3 → R3} (hB : ContDiff ℝ 1 B)
    (hc : ∀ y, curl B y = 0) : ∫ t in Ioc (0 : ℝ) 1, B (η t) ⬝ᵥ deriv η t = 0 := by
  have hBd : Differentiable ℝ B := hB.differentiable one_ne_zero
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

end

end MathlibExt.KhesinClosed
