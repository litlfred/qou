import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve.Defs

/-!
# The circle around a regular curve has the linking number one: `ring_off`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve`.

Archimedean step: T2 `ring_off`

-- Ref: C. F. Gauss, linking integral; [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

lemma Tube.ring_off {K : Set E3} {x₀ : E3} (t : Tube K x₀) {ρ : ℝ} (h1 : 0 < ρ) (h2 : ρ < t.r₀) (u : ℝ) : ring3 x₀ t.N t.M ρ u ∉ K := by
  have h5 := t.off 0 ⟨by linarith [t.κ_pos], t.κ_pos⟩ (ρ * Complex.exp ((π + 2 * π * u : ℝ) * Complex.I))
    (mul_ne_zero (by exact_mod_cast h1.ne') (Complex.exp_ne_zero _))
    (by rw [norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one, Complex.norm_real, Real.norm_of_nonneg h1.le]; exact h2)
  have e1 : Complex.exp ((π + 2 * π * u : ℝ) * Complex.I) = ⟨cos (π + 2 * π * u), sin (π + 2 * π * u)⟩ :=
    Complex.ext (Complex.exp_ofReal_mul_I_re _) (Complex.exp_ofReal_mul_I_im _)
  rw [e1, t.g_zero] at h5
  simpa [ring3] using h5

end QOU.TripleLinking
