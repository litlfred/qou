import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Measurable
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.HelicityBound

/-!
# DeTurck–Gluck, Theorem 7, on hyperbolic 3-space: the bound for the helicity

`|H(V)| ≤ sinh R · |V|²` on a compact set of the volume of a ball of radius `R`.

-- Ref: [0406276v1] D. DeTurck, H. Gluck, §13, Thm 7.

Archimedean step: T3 `abs_helicity_le_H3`
-/

set_option autoImplicit false

open MeasureTheory Real

namespace QOU.FluidDynamics.DeTurckGluck

/-- **DeTurck–Gluck, Theorem 7, the helicity bound on `H³`.** On a compact `Ω` with the volume of a
ball of radius `R`, `BS(V)` is square integrable and `|H(V)| ≤ sinh R · |V|²`.

Cited result: 0406276v1#theorem:7 -/
theorem abs_helicity_le_H3 {Ω : Set H3} (hΩ : IsCompact Ω) {R : ℝ} (hR : 0 < R)
    (hvol : H3.vol Ω = ENNReal.ofReal (2 * π * (sinh R * cosh R - R))) {V : H3 → E3}
    (hV : ContinuousOn V Ω) :
    MemLp (biotSavartM hyperbolicSpace Ω V) 2 (H3.vol.restrict Ω) ∧
      |helicity H3.vol Ω (biotSavartM hyperbolicSpace Ω V) V| ≤ sinh R * l2sq H3.vol Ω V :=
  haveI : SecondCountableTopology hyperbolicSpace.M := inferInstanceAs (SecondCountableTopology H3)
  abs_helicityM_le (X := hyperbolicSpace) hyperbolicSpace_isMeasurable hΩ hR (fun h => by cases h)
    hvol hV

end QOU.FluidDynamics.DeTurckGluck
