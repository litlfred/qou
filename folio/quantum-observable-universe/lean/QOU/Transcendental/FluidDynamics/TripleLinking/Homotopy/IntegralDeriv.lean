import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.Defs

/-!
# The degree integral of a map of a torus is a homotopy invariant: `integral_deriv`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy`.

Archimedean step: T2 `integral_deriv`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics.S3

namespace QOU.TripleLinking

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup E'] [NormedSpace ℝ E']

namespace TorusLoop

variable {a : ℝ} {x : ℝ → E} (h : TorusLoop a x)

include h

/-- The integral of a derivative along a closed curve vanishes. -/
lemma integral_deriv {F : ℝ → ℝ} {F' : ℝ → ℝ} (hF : ContinuousOn F (Icc 0 a)) (h0 : F a = F 0)
    (hd : ∀ s ∈ Ioo 0 a, HasDerivAt x (deriv x s) s → HasDerivAt F (F' s) s) (hi : Integrable F' (volume.restrict (Ioc 0 a))) :
    ∫ s in Ioc 0 a, F' s = 0 := by
  obtain ⟨C, hC, B, hB⟩ := h.ex
  rw [← intervalIntegral.integral_of_le h.nonneg, integral_eq_of_hasDerivAt_off_countable_of_le F F' h.nonneg hC hF
    (fun s hs => hd s hs.1 (hB s hs).1.hasDerivAt) ((intervalIntegrable_iff_integrableOn_Ioc_of_le h.nonneg).2 hi), h0, sub_self]

end TorusLoop

end QOU.TripleLinking
