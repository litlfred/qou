import QOU.Transcendental.FluidDynamics.Sphere3.Measurable
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.HelicityBound

/-!
# DeTurck–Gluck, Theorem 7, on the 3-sphere: the bound for the helicity

`|H(V)| ≤ N(R) |V|²` on a compact set of the volume of a ball of radius `R ≤ π`, with
`N(R) = (2 (1 - cos R) + (π - R) sin R)/π`.

-- Ref: [0406276v1] D. DeTurck, H. Gluck, §13, Thm 7.

Archimedean step: T3 `abs_helicity_le_S3`
-/

set_option autoImplicit false

open MeasureTheory Real

namespace QOU.FluidDynamics.DeTurckGluck

/-- **DeTurck–Gluck, Theorem 7, the helicity bound on `S³`.** On a compact `Ω` with the volume of a
ball of radius `R ≤ π`, `BS(V)` is square integrable and `|H(V)| ≤ N(R) |V|²`.

Cited result: 0406276v1#theorem:7 -/
theorem abs_helicity_le_S3 {Ω : Set S3} (hΩ : IsCompact Ω) {R : ℝ} (hR : 0 < R) (hRπ : R ≤ π)
    (hvol : S3.vol Ω = ENNReal.ofReal (2 * π * (R - sin R * cos R))) {V : S3 → E3}
    (hV : ContinuousOn V Ω) :
    MemLp (biotSavartM sphereSpace Ω V) 2 (S3.vol.restrict Ω) ∧
      |helicity S3.vol Ω (biotSavartM sphereSpace Ω V) V|
        ≤ 1 / π * (2 * (1 - cos R) + (π - R) * sin R) * l2sq S3.vol Ω V :=
  haveI : SecondCountableTopology sphereSpace.M := inferInstanceAs (SecondCountableTopology S3)
  abs_helicityM_le (X := sphereSpace) sphereSpace_isMeasurable hΩ hR (fun _ => hRπ) hvol hV

end QOU.FluidDynamics.DeTurckGluck
