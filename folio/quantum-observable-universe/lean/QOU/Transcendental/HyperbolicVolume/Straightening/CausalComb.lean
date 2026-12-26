import QOU.Transcendental.HyperbolicVolume.Straightening.ContinuousPushB

set_option autoImplicit false

/-!
# Straightening of singular simplices: `causal_comb`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `causal_comb`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

section Straight
variable {ι : Type*} [Fintype ι]

/-- The barycentric combination `Σ fᵢ · hypVec vᵢ`. -/
noncomputable def comb (v : ι → H3) (f : Bary ι) : ℝ × ℂ × ℝ :=
  ∑ i, ((f i : ℝ≥0) : ℝ) • hypVec (v i)

theorem causal_comb (v : ι → H3) (f : Bary ι) : Causal (comb v f) :=
  causal_fsum _ _ fun i _ => (causal_hyp (v i)).smul (f i).2

end Straight
end QOU.HyperbolicVolume
