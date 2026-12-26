import QOU.Transcendental.FluidDynamics.TripleLinking.TubeLoops.Defs

/-!
# Small loops around a curve: `polarPt_mem`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TubeLoops`.

Archimedean step: T2 `polarPt_mem`

-- Ref: [dgkmsv2009] §5; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

namespace Tube

variable {K : Set E3} {x₀ : E3} (t : Tube K x₀)

lemma polarPt_mem (q : t.Q) : t.polarPt q ∈ Kᶜ := by
  obtain ⟨⟨σ, ρ, θ⟩, h1, h2, -⟩ := q
  have h := t.off σ h1 (ρ * Complex.exp (θ * Complex.I)) (mul_ne_zero (by exact_mod_cast h2.1.ne') (Complex.exp_ne_zero _))
    (by rw [norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one, Complex.norm_real, Real.norm_of_nonneg h2.1.le]; exact h2.2)
  have e : Complex.exp (θ * Complex.I) = ⟨cos θ, sin θ⟩ := Complex.ext (Complex.exp_ofReal_mul_I_re θ) (Complex.exp_ofReal_mul_I_im θ)
  rw [e] at h
  simpa [polarPt] using h

end Tube

end QOU.TripleLinking
